import 'package:flutter/material.dart';

class SyncStatusBanner extends StatelessWidget {
  const SyncStatusBanner({
    super.key,
    required this.pendingSyncCount,
    required this.isSyncing,
    this.onRetry,
  });

  final int pendingSyncCount;
  final bool isSyncing;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final bool hasQueued = pendingSyncCount > 0;

    final Color backgroundColor = isSyncing
        ? Colors.blue.shade50
        : hasQueued
        ? Colors.amber.shade50
        : Colors.green.shade50;

    final Color contentColor = isSyncing
        ? Colors.blue.shade900
        : hasQueued
        ? Colors.amber.shade900
        : Colors.green.shade900;

    final IconData icon = isSyncing
        ? Icons.sync
        : hasQueued
        ? Icons.cloud_upload_outlined
        : Icons.cloud_done_outlined;

    final String label = isSyncing
        ? 'Syncing Contacts...'
        : hasQueued
        ? '$pendingSyncCount change${pendingSyncCount == 1 ? '' : 's'}'
        : 'All Contacts synced';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: double.infinity,
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: contentColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: contentColor,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          if (hasQueued && !isSyncing && onRetry != null)
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(
                foregroundColor: contentColor,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(0, 32),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text('Retry'),
            ),
        ],
      ),
    );
  }
}
