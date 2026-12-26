import 'package:flutter/material.dart';

import '../../models/message_model.dart';
import '../../services/mock_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';

/// A simple local chat UI. Messages are stored only in memory
/// (no real-time backend), which matches the MVP requirements.
class ChatScreen extends StatefulWidget {
  final String threadId;

  const ChatScreen({super.key, required this.threadId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  late List<MessageModel> _messages;

  @override
  void initState() {
    super.initState();
    _messages = MockRepository.instance.getMessages(widget.threadId);
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    MockRepository.instance.sendMessage(widget.threadId, text);
    setState(() {
      _messages = MockRepository.instance.getMessages(widget.threadId);
    });
    _controller.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final thread = repo.getChatThreads().firstWhere(
      (t) => t.id == widget.threadId,
    );
    final technician = repo.getTechnicianById(thread.technicianId);

    return Scaffold(
      appBar: AppBar(title: Text(technician?.name ?? 'محادثة')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final m = _messages[index];
                  return Align(
                    alignment: m.isFromCustomer
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.72,
                      ),
                      decoration: BoxDecoration(
                        color: m.isFromCustomer
                            ? AppColors.primary
                            : context.palette.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: m.isFromCustomer
                            ? null
                            : Border.all(color: context.palette.border),
                      ),
                      child: Text(
                        m.text,
                        style: AppTextStyles.body.copyWith(
                          color: m.isFromCustomer
                              ? Colors.white
                              : context.palette.textPrimary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: _send,
                      icon: Icon(
                        Icons.send,
                        color: context.palette.brandForeground,
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        textAlign: TextAlign.right,
                        decoration: const InputDecoration(
                          hintText: 'اكتب رسالتك...',
                        ),
                        onSubmitted: (_) => _send(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
