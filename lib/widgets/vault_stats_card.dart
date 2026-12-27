import 'package:flutter/material.dart';
import '../models/note.dart';

class VaultStatsCard extends StatelessWidget {
  final List<Note> notes;

  const VaultStatsCard({super.key, required this.notes});

  @override
  Widget build(BuildContext context) {
    if (notes.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Calculate Category stats
    final Map<String, int> stats = {};
    for (var note in notes) {
      stats[note.category] = (stats[note.category] ?? 0) + 1;
    }

    return Container(
      height: 100,
      margin: const EdgeInsets.only(bottom: 24.0),
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildStatPill(
            context: context,
            title: 'Total Notes',
            count: notes.length.toString(),
            icon: Icons.auto_awesome_motion_rounded,
            color: theme.colorScheme.primary,
            bgColor: theme.colorScheme.primary.withValues(alpha: 0.1),
            isDark: isDark,
          ),
          ...stats.entries.map((entry) {
            return _buildStatPill(
              context: context,
              title: entry.key,
              count: entry.value.toString(),
              icon: Icons.folder_outlined,
              color: theme.colorScheme.onSurface,
              bgColor: isDark ? theme.colorScheme.surfaceContainerHighest : Colors.white,
              isDark: isDark,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildStatPill({
    required BuildContext context,
    required String title,
    required String count,
    required IconData icon,
    required Color color,
    required Color bgColor,
    required bool isDark,
  }) {
    final theme = Theme.of(context);
    
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, size: 20, color: color),
              Text(
                count,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          Text(
            title,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}