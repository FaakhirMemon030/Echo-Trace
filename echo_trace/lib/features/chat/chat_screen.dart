import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:echo_trace/core/theme.dart';

class ChatScreen extends StatefulWidget {
  final String peerAlias;
  const ChatScreen({super.key, required this.peerAlias});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Map<String, dynamic>> _messages = [
    {"text": "Is the network stable?", "isMe": false, "hops": 3},
    {"text": "Yes, I'm getting 14 nodes in range.", "isMe": true, "hops": 1},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Allow map to be seen behind if used as overlay
      appBar: AppBar(
        title: Text(widget.peerAlias, style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 16)),
        backgroundColor: AppColors.background.withOpacity(0.8),
        elevation: 0,
      ),
      body: Container(
        color: AppColors.background.withOpacity(0.5),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: msg['isMe'] ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: msg['isMe'] ? AppColors.electricBlue : AppColors.mutedGray, width: 0.5),
                            color: msg['isMe'] ? AppColors.electricBlue.withOpacity(0.05) : AppColors.mutedGray.withOpacity(0.1),
                          ),
                          child: Text(
                            msg['text'],
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "HOPS: ${msg['hops']}",
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 8, color: AppColors.mutedGray),
                        ),
                      ],
                    ).animate().fadeIn().slideX(begin: msg['isMe'] ? 0.1 : -0.1, end: 0),
                  );
                },
              ),
            ),
            _buildInputArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.mutedGray.withOpacity(0.2))),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "SECURE MESSAGE...",
                hintStyle: TextStyle(color: AppColors.mutedGray, fontSize: 12),
                border: InputBorder.none,
              ),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send_rounded, color: AppColors.electricBlue),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
