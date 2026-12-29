import 'package:flutter/material.dart';

class ChatMessage {
  const ChatMessage({
    required this.text,
    required this.time,
    this.isMine = false,
  });

  final String text;
  final String time;
  final bool isMine;
}

class DemoConversation {
  const DemoConversation({
    required this.id,
    required this.name,
    required this.initials,
    required this.preview,
    required this.time,
    required this.color,
    required this.messages,
    this.unreadCount = 0,
    this.isOnline = false,
    this.isGroup = false,
  });

  final String id;
  final String name;
  final String initials;
  final String preview;
  final String time;
  final Color color;
  final int unreadCount;
  final bool isOnline;
  final bool isGroup;
  final List<ChatMessage> messages;
}

const demoConversations = <DemoConversation>[
  DemoConversation(
    id: 'sarah',
    name: 'Sarah Martin',
    initials: 'SM',
    preview: 'On se retrouve à 19 h ?',
    time: '14:32',
    color: Color(0xFFB36AE2),
    unreadCount: 2,
    isOnline: true,
    messages: [
      ChatMessage(text: 'Tu as vu le nouveau café près du parc ?', time: '14:27'),
      ChatMessage(text: 'Pas encore, il a l’air sympa !', time: '14:29', isMine: true),
      ChatMessage(text: 'On se retrouve à 19 h ?', time: '14:32'),
    ],
  ),
  DemoConversation(
    id: 'alex',
    name: 'Alexandre Bernard',
    initials: 'AB',
    preview: 'Merci pour les photos 📸',
    time: '13:08',
    color: Color(0xFF3F91A7),
    isOnline: true,
    messages: [
      ChatMessage(text: 'Le week-end était génial !', time: '13:02'),
      ChatMessage(text: 'Merci pour les photos 📸', time: '13:08'),
    ],
  ),
  DemoConversation(
    id: 'design',
    name: 'Équipe design',
    initials: 'ED',
    preview: 'Camille : Je partage la maquette',
    time: '12:45',
    color: Color(0xFFF19A5B),
    unreadCount: 4,
    isGroup: true,
    messages: [
      ChatMessage(text: 'La revue commence dans 15 minutes.', time: '12:39'),
      ChatMessage(text: 'Je partage la maquette', time: '12:45'),
    ],
  ),
  DemoConversation(
    id: 'lina',
    name: 'Lina Moreau',
    initials: 'LM',
    preview: 'À bientôt !',
    time: 'Hier',
    color: Color(0xFF6488E8),
    messages: [
      ChatMessage(text: 'Merci pour ton aide !', time: 'Hier'),
      ChatMessage(text: 'Avec plaisir, à bientôt !', time: 'Hier', isMine: true),
      ChatMessage(text: 'À bientôt !', time: 'Hier'),
    ],
  ),
  DemoConversation(
    id: 'weekend',
    name: 'Voyage du week-end',
    initials: 'VW',
    preview: 'Nicolas : Je réserve le train',
    time: 'Hier',
    color: Color(0xFF49A993),
    isGroup: true,
    messages: [
      ChatMessage(text: 'On part samedi matin ?', time: 'Hier'),
      ChatMessage(text: 'Je réserve le train', time: 'Hier'),
    ],
  ),
];

DemoConversation? conversationForId(String id) {
  for (final conversation in demoConversations) {
    if (conversation.id == id) return conversation;
  }
  return null;
}
