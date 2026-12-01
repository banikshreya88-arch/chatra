import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../services/webrtc_service.dart';

class ActiveCallScreen extends StatefulWidget {
  final String callId;
  final bool isVideo;

  const ActiveCallScreen({super.key, required this.callId, required this.isVideo});

  @override
  State<ActiveCallScreen> createState() => _ActiveCallScreenState();
}

class _ActiveCallScreenState extends State<ActiveCallScreen> {
  final _rtc = WebRtcService();
  bool _muted = false;

  @override
  void initState() {
    super.initState();
    _initCall();
  }

  Future<void> _initCall() async {
    await _rtc.initRenderers();
    await _rtc.createCallOffer(callId: widget.callId, isVideo: widget.isVideo);
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _rtc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ChatraColors.darkCanvas,
      body: Stack(
        children: [
          if (widget.isVideo)
            RTCVideoView(_rtc.remoteRenderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover)
          else
            const Center(
              child: CircleAvatar(
                radius: 56,
                backgroundColor: ChatraColors.neonPurple,
                child: Icon(Icons.person_rounded, size: 60, color: Colors.white),
              ),
            ),
          if (widget.isVideo)
            Positioned(
              right: 16,
              top: 48,
              width: 110,
              height: 160,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: RTCVideoView(_rtc.localRenderer, mirror: true),
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 40,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  heroTag: 'mute',
                  backgroundColor: ChatraColors.darkSurfaceElevated,
                  onPressed: () {
                    setState(() => _muted = !_muted);
                    _rtc.toggleMute(_muted);
                  },
                  child: Icon(_muted ? Icons.mic_off_rounded : Icons.mic_rounded),
                ),
                FloatingActionButton(
                  heroTag: 'end',
                  backgroundColor: ChatraColors.dangerRed,
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Icon(Icons.call_end_rounded, color: Colors.white),
                ),
                if (widget.isVideo)
                  FloatingActionButton(
                    heroTag: 'cam',
                    backgroundColor: ChatraColors.darkSurfaceElevated,
                    onPressed: _rtc.switchCamera,
                    child: const Icon(Icons.cameraswitch_rounded),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
