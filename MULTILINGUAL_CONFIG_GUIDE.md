<!-- # Multilingual Event Configuration Guide

## Overview

Your Evently app now supports bilingual events in English and Arabic. Events can be created and displayed in the current device language with full support for language switching.

## How It Works

### 1. Event Model (EventDM)

The `EventDM` class has been updated to support multilingual content:

```dart
- titleEn: English title
- titleAr: Arabic title
- descriptionEn: English description
- descriptionAr: Arabic description
- createdLanguage: The language used when the event was created
```

### 2. Helper Methods

Two helper methods are available in `EventDM`:

```dart
// Get title in the current locale
String getTitle(String locale) {
  return locale == 'ar' ? titleAr : titleEn;
}

// Get description in the current locale
String getDescription(String locale) {
  return locale == 'ar' ? descriptionAr : descriptionEn;
}
```

### 3. Event Creation (AddEventScreen)

When creating a new event:

- The app detects the current device language from `AppProvider.local.languageCode`
- The entered text is saved to the corresponding language field:
  - **If current language is English**: Text goes to `titleEn` and `descriptionEn`
  - **If current language is Arabic**: Text goes to `titleAr` and `descriptionAr`

### 4. Event Editing (EditEventScreen)

When editing an event:

- The app loads the event title/description in the current device language
- Only the current language fields are updated when saving
- Other language fields are preserved from the existing event

### 5. Event Display

Events are displayed in the current device language across all screens:

- **Home Screen**: Event titles show in current language
- **Event Details Screen**: Full event details (title & description) in current language
- **Favorite Screen**: Event titles show in current language

## How to Use

### Creating an Event

1. Switch your device language to English or Arabic (via `Settings > Language`)
2. Navigate to "Add Event"
3. Enter event title and description in your current language
4. The app automatically saves the text in the current language field

### Switching Languages

1. Go to the Onboarding/Settings screen
2. Select your preferred language (English or Arabic)
3. All events will automatically display in the selected language
4. If an event doesn't have content in that language, it will display empty

### Adding Translations Later

To add translations for events created in one language:

1. Switch to the target language
2. Edit the event
3. Fill in the title and description in the new language
4. Save the event

## Backward Compatibility

The system includes backward compatibility for events created with the old single-language format:

- Old events with `title` and `description` fields will automatically map to `titleEn` and `descriptionEn`
- These events can be edited to add Arabic translations

## Files Modified

1. `lib/core/model/event_dm.dart` - Updated event model with multilingual fields
2. `lib/features/add_event/add_event_screen.dart` - Updated to save multilingual data
3. `lib/features/edit_event/edit_event_screen.dart` - Updated to handle multilingual editing
4. `lib/features/event_details/event_details_screen.dart` - Updated to display current language
5. `lib/features/main/widgets/event_widget.dart` - Updated to display current language in list

## Current Status

✅ Events are created with language-specific fields
✅ Events display in the current device language
✅ Language switching automatically updates displayed event content
✅ Event editing preserves translations in other languages
✅ Backward compatible with old single-language events -->
