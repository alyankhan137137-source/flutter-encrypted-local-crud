import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/hive_service.dart';
import '../widgets/note_card.dart';
import 'note_editor_screen.dart';

class NoteSearchDelegate extends SearchDelegate<Note?> {
  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: theme.colorScheme.onSurface),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
        ),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {
    final allNotes = HiveService.getAllNotes();
    
    if (query.isEmpty) {
      return Center(
        child: Text(
          'Start typing to search...',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      );
    }

    final results = allNotes.where((note) {
      final titleMatch = note.title.toLowerCase().contains(query.toLowerCase());
      final descMatch = note.description.toLowerCase().contains(query.toLowerCase());
      final catMatch = note.category.toLowerCase().contains(query.toLowerCase());
      return titleMatch || descMatch || catMatch;
    }).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    if (results.isEmpty) {
      return Center(
        child: Text(
          'No notes found for "$query"',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final note = results[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: NoteCard(
            note: note,
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NoteEditorScreen(note: note),
                ),
              );
              if (context.mounted) {
                close(context, null);
              }
            },
          ),
        );
      },
    );
  }
}