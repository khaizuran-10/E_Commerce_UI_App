import 'package:flutter/foundation.dart';
import 'product_info.dart';

class Message {
  final String id;
  final String text;
  final DateTime timestamp;
  final bool isSentByMe;
  final String? senderId;
  final String? senderName;
  final String? senderAvatar;
  final ProductInfo? productInfo;
  final bool isRead;
  final MessageStatus status;
  final MessageType type;

  const Message({
    required this.id,
    required this.text,
    required this.timestamp,
    required this.isSentByMe,
    this.senderId,
    this.senderName,
    this.senderAvatar,
    this.productInfo,
    this.isRead = false,
    this.status = MessageStatus.sent,
    this.type = MessageType.text,
  });

  Message copyWith({
    String? id,
    String? text,
    DateTime? timestamp,
    bool? isSentByMe,
    String? senderId,
    String? senderName,
    String? senderAvatar,
    ProductInfo? productInfo,
    bool? isRead,
    MessageStatus? status,
    MessageType? type,
  }) {
    return Message(
      id: id ?? this.id,
      text: text ?? this.text,
      timestamp: timestamp ?? this.timestamp,
      isSentByMe: isSentByMe ?? this.isSentByMe,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      senderAvatar: senderAvatar ?? this.senderAvatar,
      productInfo: productInfo ?? this.productInfo,
      isRead: isRead ?? this.isRead,
      status: status ?? this.status,
      type: type ?? this.type,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'timestamp': timestamp.toIso8601String(),
      'isSentByMe': isSentByMe,
      'senderId': senderId,
      'senderName': senderName,
      'senderAvatar': senderAvatar,
      'productInfo': productInfo?.toJson(),
      'isRead': isRead,
      'status': status.toString(),
      'type': type.toString(),
    };
  }

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      text: json['text'],
      timestamp: DateTime.parse(json['timestamp']),
      isSentByMe: json['isSentByMe'],
      senderId: json['senderId'],
      senderName: json['senderName'],
      senderAvatar: json['senderAvatar'],
      productInfo: json['productInfo'] != null 
          ? ProductInfo.fromJson(json['productInfo']) 
          : null,
      isRead: json['isRead'] ?? false,
      status: MessageStatus.values.firstWhere(
        (e) => e.toString() == json['status'],
        orElse: () => MessageStatus.sent,
      ),
      type: MessageType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => MessageType.text,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Message &&
        other.id == id &&
        other.text == text &&
        other.timestamp == timestamp &&
        other.isSentByMe == isSentByMe &&
        other.senderId == senderId &&
        other.senderName == senderName &&
        other.senderAvatar == senderAvatar &&
        other.productInfo == productInfo &&
        other.isRead == isRead &&
        other.status == status &&
        other.type == type;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        text.hashCode ^
        timestamp.hashCode ^
        isSentByMe.hashCode ^
        senderId.hashCode ^
        senderName.hashCode ^
        senderAvatar.hashCode ^
        productInfo.hashCode ^
        isRead.hashCode ^
        status.hashCode ^
        type.hashCode;
  }

  @override
  String toString() {
    return 'Message(id: $id, text: $text, timestamp: $timestamp, isSentByMe: $isSentByMe, isRead: $isRead)';
  }
}

enum MessageStatus {
  sending,
  sent,
  delivered,
  read,
  failed,
}

enum MessageType {
  text,
  image,
  video,
  audio,
  file,
  product,
  order,
  payment,
}
