import 'package:flutter/material.dart';
import 'package:watch_me/ai/service.dart';

class ChatDialog extends StatefulWidget {
  final OpenAIService openAIService;
  const ChatDialog({super.key, required this.openAIService});

  @override
  State<ChatDialog> createState() => _ChatDialogState();
}

class _ChatDialogState extends State<ChatDialog> {
  final TextEditingController _controller = TextEditingController();
  String _response = "";
  bool _isLoading = false;

  void _sendMessage() async {
    final message = _controller.text;
    if (message.isEmpty) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final reply = await widget.openAIService.sendMessage(message);
      setState(() {
        _response = reply;
      });
    } catch (e) {
      setState(() {
        _response = "Error: $e";
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("ChatGPT Assistant"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _controller,
            decoration: InputDecoration(labelText: "Enter your message"),
          ),
          const SizedBox(height: 10),
          _isLoading ? CircularProgressIndicator() : Text(_response),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _sendMessage,
          child: Text("Send"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Close"),
        ),
      ],
    );
  }
}
