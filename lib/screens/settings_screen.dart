import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/hive_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _confirmDeleteAll(BuildContext context) {
    HapticFeedback.heavyImpact();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        title: const Text('Delete All Notes?'),
        content: const Text(
          'This action is irreversible. All your encrypted notes will be permanently erased from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () {
              HiveService.getNotesBox().clear(); // Wipe database
              HapticFeedback.lightImpact();
              Navigator.pop(ctx); // Close dialog
              Navigator.pop(context); // Close settings screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All notes have been securely erased.')),
              );
            },
            child: const Text('Delete Everything'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Text(
              'SECURITY',
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            leading: Icon(Icons.lock_rounded, color: theme.colorScheme.primary),
            title: const Text('Local Encryption'),
            subtitle: const Text('Your notes are secured with AES-256 encryption. The key is safely stored in your device keychain.'),
          ),
          const Divider(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Text(
              'DATA MANAGEMENT',
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            leading: Icon(Icons.delete_forever_rounded, color: theme.colorScheme.error),
            title: Text(
              'Erase Vault',
              style: TextStyle(color: theme.colorScheme.error, fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Permanently delete all saved notes.'),
            onTap: () => _confirmDeleteAll(context),
          ),
          const SizedBox(height: 40),
          Center(
            child: Text(
              'Vault Notes v1.0.0\nBuilt with Flutter',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}