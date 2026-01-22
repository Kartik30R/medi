
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';
import 'package:medi/features/reminder/domain/entities/reminder.dart';

class ReminderCard extends StatelessWidget {
  final Reminder reminder;
  final VoidCallback onTap;

  const ReminderCard({required this.reminder, required this.onTap});

  bool get _isPdf => reminder.fileUrl.toLowerCase().contains('.pdf');
  bool get _isImage => 
      reminder.fileUrl.toLowerCase().contains('.jpg') || 
      reminder.fileUrl.toLowerCase().contains('.png') ||
      reminder.fileUrl.toLowerCase().contains('.jpeg');

  String _formatDate(String timestampId) {
    try {
      final date = DateTime.fromMillisecondsSinceEpoch(int.parse(timestampId));
      return DateFormat('dd MMM yyyy, hh:mm a').format(date);
    } catch (e) {
      return "Date Unknown";
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderGrey),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          children: [
             Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: _isPdf 
                    ? Colors.red.shade50 
                    : (_isImage ? Colors.blue.shade50 : Colors.grey.shade50),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                _isPdf 
                    ? Icons.picture_as_pdf 
                    : (_isImage ? Icons.image : Icons.link),
                color: _isPdf 
                    ? Colors.red 
                    : (_isImage ? AppColors.primaryBlue : Colors.grey),
                size: 28,
              ),
            ),
            
            const SizedBox(width: 16),
            
             Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reminder.title,
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.access_time, size: 12, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text(
                        _formatDate(reminder.id),
                        style: AppTextStyles.label.copyWith(fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),

             Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.background,
              ),
              child: const Icon(
                Icons.open_in_new, 
                size: 18, 
                color: AppColors.primaryBlue
              ),
            ),
          ],
        ),
      ),
    );
  }
}
