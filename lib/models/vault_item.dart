import 'package:flutter/material.dart';

class VaultItem {
  final IconData icon;
  final String name;
  final String username;
  final String password;
  final String lastUpdated;
  final String category;
  final Color accentColor;
  final String lastUsed;
  final String devices;
  final String security;
  final String lastSync;

  const VaultItem({
    required this.icon,
    required this.name,
    required this.username,
    required this.password,
    required this.lastUpdated,
    required this.category,
    required this.accentColor,
    required this.lastUsed,
    required this.devices,
    required this.security,
    required this.lastSync,
  });
}

const List<VaultItem> vaultItems = [
  VaultItem(
    icon: Icons.g_mobiledata,
    name: 'Google',
    username: 'youssef@gmail.com',
    password: 'G00gl3#Secur3',
    lastUpdated: '5 days ago',
    category: 'Work',
    accentColor: Color(0xFF4285F4),
    lastUsed: '15 min ago',
    devices: '3 devices',
    security: 'AES-256',
    lastSync: '1 min ago',
  ),
  VaultItem(
    icon: Icons.code_rounded,
    name: 'GitHub',
    username: 'youssef.dev',
    password: 'Gh*Dev2024!',
    lastUpdated: '1 week ago',
    category: 'Work',
    accentColor: Color(0xFF6E40C9),
    lastUsed: '1 hr ago',
    devices: '1 device',
    security: 'Secured',
    lastSync: '5 min ago',
  ),
  VaultItem(
    icon: Icons.play_circle_outline,
    name: 'Netflix',
    username: 'youssef@me.com',
    password: 'N3tfl!x#Watch',
    lastUpdated: '3 days ago',
    category: 'Personal',
    accentColor: Color(0xFFE50914),
    lastUsed: '30 min ago',
    devices: '4 devices',
    security: 'AES-256',
    lastSync: '10 min ago',
  ),
  VaultItem(
    icon: Icons.music_note_rounded,
    name: 'Spotify',
    username: 'youssef.ahmed',
    password: 'Sp0tifyMu',
    lastUpdated: '2 weeks ago',
    category: 'Social',
    accentColor: Color(0xFF1DB954),
    lastUsed: '5 min ago',
    devices: '3 devices',
    security: 'Secured',
    lastSync: '2 min ago',
  ),
  VaultItem(
    icon: Icons.headset_mic_rounded,
    name: 'Discord',
    username: 'youssef#0001',
    password: 'Disc0rdG4m3',
    lastUpdated: '1 month ago',
    category: 'Social',
    accentColor: Color(0xFF5865F2),
    lastUsed: '10 min ago',
    devices: '2 devices',
    security: 'AES-256',
    lastSync: '3 min ago',
  ),
  VaultItem(
    icon: Icons.apple,
    name: 'Apple',
    username: 'youssef@icloud.com',
    password: 'Appl3P@ss2024!',
    lastUpdated: '2 days ago',
    category: 'Personal',
    accentColor: Color(0xFFA2AAAD),
    lastUsed: '2 min ago',
    devices: '2 devices',
    security: 'AES-256',
    lastSync: 'Just now',
  ),
  VaultItem(
    icon: Icons.cloud_outlined,
    name: 'Dropbox',
    username: 'youssef@me.com',
    password: 'Dr0pB0xSync',
    lastUpdated: '4 days ago',
    category: 'Work',
    accentColor: Color(0xFF0061FF),
    lastUsed: '3 hr ago',
    devices: '2 devices',
    security: 'Secured',
    lastSync: '15 min ago',
  ),
  VaultItem(
    icon: Icons.payments_outlined,
    name: 'Paypal',
    username: 'youssef@me.com',
    password: 'PaypalS3cur3',
    lastUpdated: '6 days ago',
    category: 'Finance',
    accentColor: Color(0xFF0070E0),
    lastUsed: '45 min ago',
    devices: '1 device',
    security: 'AES-256',
    lastSync: '8 min ago',
  ),
];
