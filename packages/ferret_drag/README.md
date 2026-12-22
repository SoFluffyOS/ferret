# ferret_drag

Drag and drop between a Flutter app and other apps on Windows (OLE) and Linux (GTK 3, on X11 and Wayland), usable on its own.

- **Drops in, for each window:** files, text, links, pictures dragged as data, and on Windows files another app only makes once they are dropped (from Outlook, or a picture in a browser). Those are written to a temporary folder first (`ferret-drops` on Windows, `ferret-drops-…` on Linux): delete them once you're done. If one of them can't be read, the drop is refused. Every event names its Flutter view.
- **An honest cursor:** the app says whether a drop where the pointer is now would be taken, and the system shows it.
- **Drags out:** files on this computer, files still to fetch, and text or links. A file still to fetch is only asked for once another app wants it.

```dart
final drag = FerretDrag();

await drag.watch(View.of(context).viewId);
drag.events.listen((event) {
  switch (event) {
    case DragEntered(:final position, :final count, :final content):
    case DragMoved(:final position):
    case DragExited():
    case FilesDropped(:final paths, :final position):
    case TextDropped(:final text, :final isLink, :final position):
  }
});
await drag.setDropAllowed(viewId, allowed: true);

// From onPanStart, while the mouse button is down:
await drag.startFiles(viewId, ['/home/me/photo.jpg']);
```

Nothing dragged is ever logged.
