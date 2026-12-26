import 'package:flutter/material.dart';

import '../../services/mock_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../widgets/app_bottom_nav.dart';

class MessagesListScreen extends StatelessWidget {
  const MessagesListScreen({super.key});

  String _timeLabel(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    return 'منذ ${diff.inDays} يوم';
  }

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final threads = repo.getChatThreads();

    return Scaffold(
      appBar: AppBar(title: const Text('الرسائل')),
      bottomNavigationBar: const AppBottomNav(currentIndex: 2),
      body: SafeArea(
        child: threads.isEmpty
            ? const Center(
                child: Text(
                  'لا توجد محادثات بعد',
                  style: AppTextStyles.bodySecondary,
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                itemCount: threads.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppConstants.spacingSm),
                itemBuilder: (context, index) {
                  final thread = threads[index];
                  final technician = repo.getTechnicianById(
                    thread.technicianId,
                  );

                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.chat,
                      arguments: thread.id,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: context.palette.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: context.palette.border),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: AppColors.primary.withValues(
                              alpha: 0.1,
                            ),
                            child: Text(
                              technician?.avatarLabel ?? '؟',
                              style: TextStyle(
                                color: context.palette.brandForeground,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  technician?.name ?? 'فني',
                                  style: AppTextStyles.heading3,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  thread.lastMessage.isEmpty
                                      ? 'ابدأ المحادثة الآن'
                                      : thread.lastMessage,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.bodySecondary,
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                _timeLabel(thread.lastMessageTime),
                                style: AppTextStyles.caption,
                              ),
                              if (thread.unreadCount > 0) ...[
                                const SizedBox(height: 6),
                                CircleAvatar(
                                  radius: 9,
                                  backgroundColor: AppColors.sos,
                                  child: Text(
                                    '${thread.unreadCount}',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
