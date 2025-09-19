import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Import untuk format waktu

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // Data pesan chat, Anda bisa memindahkannya ke sini jika tidak ingin global
  final List<Map<String, dynamic>> _messages = [
    {'text': 'Hallo', 'isMe': true, 'time': '12:55'},
    {'text': 'Ada yang bisa dibantu?', 'isMe': false, 'time': '13:00'}
  ];

  // Controller untuk input teks
  final TextEditingController _textController = TextEditingController();

  // Fungsi untuk memformat waktu saat ini
  String _formatCurrentTime() {
    return DateFormat('HH:mm').format(DateTime.now());
  }

  // Fungsi untuk mengirim pesan
  void _sendMessage() {
    if (_textController.text.isNotEmpty) {
      setState(() {
        _messages.add({
          'text': _textController.text,
          'isMe': true,
          'time': _formatCurrentTime(),
        });
      });
      _textController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat IT Pinter Ngaji'),
        backgroundColor: Colors.teal, // Warna AppBar yang cocok
      ),
      body: Column(
        children: [
          // --- Area Pesan Chat ---
          Expanded(
            child: ListView.builder(
              reverse: true, // Agar pesan baru muncul di bawah
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                // Membalikkan urutan agar pesan pertama ditampilkan paling bawah
                final message = _messages[_messages.length - index - 1];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
                  child: Align(
                    // Menyelaraskan pesan berdasarkan apakah itu dari saya atau bukan
                    alignment: message['isMe']
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      margin: const EdgeInsets.symmetric(horizontal: 10.0),
                      decoration: BoxDecoration(
                        color: message['isMe'] ? Colors.teal.shade100 : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            message['text'],
                            style: const TextStyle(fontSize: 16.0),
                          ),
                          const SizedBox(height: 4.0),
                          Text(
                            message['time'],
                            style: TextStyle(
                              fontSize: 12.0,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // --- Area Input dan Tombol Kirim ---
          const Divider(height: 1.0), // Garis pemisah
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: InputDecoration(
                      hintText: 'Ketik pesan...',
                      filled: true,
                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide.none, // Menghilangkan border
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 16.0,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8.0), // Jarak antara input dan tombol kirim
                Container(
                  decoration: BoxDecoration(
                    color: Colors.teal, // Warna tombol kirim
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send),
                    color: Colors.white,
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // Membersihkan controller saat widget di-dispose
    _textController.dispose();
    super.dispose();
  }
}