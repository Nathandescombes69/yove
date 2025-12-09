class MessageFirebase {
  final int senderId;
  final String text;
  final int timestamp;

  MessageFirebase({
    required this.senderId,
    required this.text,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      "senderId": senderId,
      "text": text,
      "timestamp": timestamp,
    };
  }

  factory MessageFirebase.fromMap(Map<dynamic, dynamic> map) {
    return MessageFirebase(
      senderId: map["senderId"],
      text: map["text"],
      timestamp: map["timestamp"],
    );
  }
}
