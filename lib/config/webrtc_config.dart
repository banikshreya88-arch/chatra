class WebRtcConfig {
  WebRtcConfig._();

  static const Map<String, dynamic> iceServers = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'},
      {'urls': 'stun:stun1.l.google.com:19302'},
      // Add your TURN server credentials for strict NAT networks:
      // {
      //   'urls': 'turn:your.turn.server:3478',
      //   'username': 'your_username',
      //   'credential': 'your_password',
      // },
    ],
  };
}
