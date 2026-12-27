# Blue Premium UI Refactoring & Hero Fix

The current build is crashing because of a layout issue involving the `Hero` animation wrappers (specifically, "A Hero widget cannot be the descendant of another Hero widget" on the SnackBar/Scaffold level).

Furthermore, the user wants to shift the core theme away from the stark monochrome aesthetic into a highly professional **Deep Blue** aesthetic, elevating the overall feel of the app.

## Goal
Fix the Hero animation crash, and redesign the entire app with a highly professional, smooth Blue premium theme.

## Proposed Changes

### 1. Fix the Crash (`lib/screens/note_editor_screen.dart` & `lib/widgets/note_card.dart`)
- **[MODIFY]**: The crash is happening because I wrapped the entire `Scaffold` in the editor with a `Hero`, while simultaneously wrapping inner elements (like the Title) with `Hero`s. Flutter forbids nested `Hero` widgets.
- **Fix**: Remove the outer `Hero` wrapper from the `NoteEditorScreen`'s `Scaffold`. Only apply the `Hero` animation directly to the note elements (the container of the card, and the title).

### 2. Premium Blue Redesign (`lib/main.dart`)
- **[MODIFY] `lib/main.dart`**: Switch the `seedColor` from Slate/Black to a stunning Deep Blue (e.g., `#0F172A` Slate-Blue or `#1E3A8A` Royal Blue).
- This will completely colorize the AppBars, Floating Action Buttons, ChoiceChips, and text accents in a professional, trustworthy blue palette.

### 3. Polish the New Screens
- **[MODIFY] `lib/widgets/vault_stats_card.dart`**: Update the stat pills to use subtle blue tints for their backgrounds instead of standard grey.
- **[MODIFY] `lib/screens/settings_screen.dart`**: Make sure the icons and headers reflect the new primary blue color cleanly.

## User Review Required

> [!IMPORTANT]
> The crash was caused by nested `Hero` animations. I will fix the nesting issue right now.
>
> I will also shift the color palette to a highly professional, trustworthy **Blue**. Does this sound good?