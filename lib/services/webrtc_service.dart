import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../config/webrtc_config.dart';

class WebRtcService {
  RTCPeerConnection? _peerConnection;
  MediaStream? localStream;
  MediaStream? remoteStream;

  final RTCVideoRenderer localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer remoteRenderer = RTCVideoRenderer();

  Future<void> initRenderers() async {
    await localRenderer.initialize();
    await remoteRenderer.initialize();
  }

  Future<void> startLocalMedia({required bool isVideo}) async {
    localStream = await navigator.mediaDevices.getUserMedia({
      'audio': true,
      'video': isVideo ? {'facingMode': 'user'} : false,
    });
    localRenderer.srcObject = localStream;
  }

  Future<void> createCallOffer({
    required String callId,
    required bool isVideo,
  }) async {
    await startLocalMedia(isVideo: isVideo);
    _peerConnection = await createPeerConnection(WebRtcConfig.iceServers);

    localStream?.getTracks().forEach((track) {
      _peerConnection?.addTrack(track, localStream!);
    });

    final callDoc = FirebaseFirestore.instance.collection('calls').doc(callId);
    final offerCandidates = callDoc.collection('offerCandidates');

    _peerConnection?.onIceCandidate = (candidate) {
      if (candidate.candidate != null) {
        offerCandidates.add(candidate.toMap());
      }
    };

    _peerConnection?.onTrack = (event) {
      if (event.streams.isNotEmpty) {
        remoteStream = event.streams[0];
        remoteRenderer.srcObject = remoteStream;
      }
    };

    final offer = await _peerConnection!.createOffer();
    await _peerConnection!.setLocalDescription(offer);
    await callDoc.update({'offer': offer.toMap()});

    callDoc.snapshots().listen((snap) async {
      final data = snap.data();
      if (data != null && data['answer'] != null && _peerConnection != null) {
        final answer = RTCSessionDescription(
          data['answer']['sdp'],
          data['answer']['type'],
        );
        await _peerConnection!.setRemoteDescription(answer);
      }
    });

    callDoc.collection('answerCandidates').snapshots().listen((snap) {
      for (final change in snap.docChanges) {
        if (change.type == DocumentChangeType.added) {
          final d = change.doc.data();
          if (d != null) {
            _peerConnection?.addCandidate(
              RTCIceCandidate(d['candidate'], d['sdpMid'], d['sdpMLineIndex']),
            );
          }
        }
      }
    });
  }

  Future<void> answerCall({
    required String callId,
    required bool isVideo,
  }) async {
    await startLocalMedia(isVideo: isVideo);
    _peerConnection = await createPeerConnection(WebRtcConfig.iceServers);

    localStream?.getTracks().forEach((track) {
      _peerConnection?.addTrack(track, localStream!);
    });

    final callDoc = FirebaseFirestore.instance.collection('calls').doc(callId);
    final answerCandidates = callDoc.collection('answerCandidates');

    _peerConnection?.onIceCandidate = (candidate) {
      if (candidate.candidate != null) {
        answerCandidates.add(candidate.toMap());
      }
    };

    _peerConnection?.onTrack = (event) {
      if (event.streams.isNotEmpty) {
        remoteStream = event.streams[0];
        remoteRenderer.srcObject = remoteStream;
      }
    };

    final snap = await callDoc.get();
    final data = snap.data();
    if (data != null && data['offer'] != null) {
      await _peerConnection!.setRemoteDescription(
        RTCSessionDescription(data['offer']['sdp'], data['offer']['type']),
      );
      final answer = await _peerConnection!.createAnswer();
      await _peerConnection!.setLocalDescription(answer);
      await callDoc.update({'answer': answer.toMap(), 'status': 'active'});
    }

    callDoc.collection('offerCandidates').snapshots().listen((snap) {
      for (final change in snap.docChanges) {
        if (change.type == DocumentChangeType.added) {
          final d = change.doc.data();
          if (d != null) {
            _peerConnection?.addCandidate(
              RTCIceCandidate(d['candidate'], d['sdpMid'], d['sdpMLineIndex']),
            );
          }
        }
      }
    });
  }

  void toggleMute(bool muted) {
    localStream?.getAudioTracks().forEach((t) => t.enabled = !muted);
  }

  Future<void> switchCamera() async {
    final videoTracks = localStream?.getVideoTracks() ?? [];
    if (videoTracks.isNotEmpty) {
      await Helper.switchCamera(videoTracks.first);
    }
  }

  Future<void> dispose() async {
    localStream?.dispose();
    remoteStream?.dispose();
    await _peerConnection?.close();
    await localRenderer.dispose();
    await remoteRenderer.dispose();
  }
}
