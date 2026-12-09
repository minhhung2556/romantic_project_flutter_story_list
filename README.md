# Romantic Project - Flutter Story List

A Flutter package to create a Facebook-style story list, with a "Create Story" item that collapses into a compact button while the list scrolls.

![Demo](./demo.gif)

## Features

- A horizontal list of stories built with an `itemBuilder`.
- A "Create Story" item with an image, a text and a circle add button.
- The create item shrinks into a compact round button as the list scrolls, and expands again when scrolled back.
- Customizable colors, sizes, margins and border radius.

## Usage samples

```dart
import 'package:flutter_story_list/flutter_story_list.dart';
import 'package:material_ui/material_ui.dart';

StoryList(
  onPressedIcon: () {
    // Create a new story.
  },
  image: Image.network(createStoryImageUrl, fit: BoxFit.cover),
  text: const Text('Create Story', maxLines: 1),
  itemCount: storyUrls.length,
  itemBuilder: (context, index) => Image.network(
    storyUrls[index],
    fit: BoxFit.cover,
  ),
)
```

## Customization

`StoryList`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `itemBuilder` | `IndexedWidgetBuilder` | required | Builds each story item. |
| `itemCount` | `int` | required | Number of story items. |
| `image` | `Widget?` | `null` | The image of the create item. |
| `text` | `Widget?` | `null` | The text of the create item. It fades out while the list scrolls. |
| `height` | `double` | `200` | Height of the list. |
| `addItemWidth` | `double` | `100` | Width of the create item when it is expanded. |
| `itemMargin` | `double` | `8` | Space between items. |
| `backgroundColor` | `Color` | `Colors.white` | Background color of the list. |
| `borderColor` | `Color` | `Colors.black12` | Color of the rounded border of each item. |
| `iconBackgroundColor` | `Color` | `Colors.blue` | Background of the circle button in the create item. |
| `addItemBackgroundColor` | `Color` | `Color(0xffefefef)` | Background of the create item. |
| `borderRadius` | `double` | `16` | Radius of the rounded border of each item. |
| `iconSize` | `double` | `24` | Size of the circle button in the create item. |
| `onPressedIcon` | `Function?` | `null` | Called when the circle button is pressed. |

`StoryListAddIcon`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `onPressed` | `Function?` | `null` | Called when the button is pressed. |
| `size` | `double` | `24` | Size of the icon inside. |
| `iconColor` | `Color` | `Colors.white` | Color of the icon inside. |

## Development environment

```
Flutter 3.50.1 (channel stable), Dart 3.14.0
```

Requires Flutter >= 3.47.0. This package uses [`material_ui`](https://pub.dev/packages/material_ui) instead of `package:flutter/material.dart`. If your app still imports `package:flutter/material.dart`, see the [migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
