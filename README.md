# Tapak

<p align="center">
  <img src="tapak.jpeg" alt="Tapak logo" width="180">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.0+-blue.svg" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-3.0+-blue.svg" alt="Dart">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
</p>

**Tapak** is a lightweight in-app HTTP inspector for Flutter. See every API call — request, response, headers, timing — right inside your running app.

Inspired by [Alice](https://github.com/jhomlala/alice) and [Chucker](https://github.com/ChuckerTeam/chucker).

---

## 📦 Compatibility

| Tapak Version | Flutter | Dart SDK | Dio | http |
|---------------|---------|----------|-----|------|
| 0.3.x | ≥3.0.0 | ≥3.5.0 | ^5.2.0 | ^1.0.0 |
| 0.2.x | ≥3.0.0 | ≥3.5.0 | ^5.2.0 | ^1.0.0 |
| 0.1.x | ≥3.0.0 | ≥3.0.0 | ^5.0.0 | ^1.0.0 |

---

## 🔄 NEW: QA Simulation (Request Replay)

**Re-run any API request with one tap** — perfect for QA testing, debugging edge cases, and verifying fixes without navigating through your app.

<p align="center">
  <img src="assets/Screenshot_1795789133.png" width="280" alt="QA Simulation - Request Replay">
</p>
<p align="center">
  <em>Replay any request with one tap</em>
</p>

- ✅ Works with both **Dio** and **http** requests
- ✅ Preserves original method, URL, headers, and body
- ✅ New response appears in the list with a **replay** badge
- ✅ No extra setup required — just use Tapak as normal

### Quick Setup

**For Dio:**
```dart
final dio = Dio()
  ..interceptors.add(TapakInterceptor(enabled: true));
```

**For http:**
```dart
final client = TapakHttpClient(http.Client(), enabled: true);
```

**Add overlay button:**
```dart
MaterialApp(
  builder: (context, child) => TapakOverlay(child: child!),
  home: MyHomePage(),
)
```

Then tap any request → **⋮** menu → **Replay request** 🎉

---

## 🕐 QA Tool: Date Simulation

**Test date-sensitive backend logic** (expiry, scheduling, promotions) without changing your device clock.

The device clock stays at real `DateTime.now()`. Only the outgoing HTTP requests receive the simulated date via header injection.

### Quick Setup

**Enable date simulation:**
```dart
// Set a simulated date
TapakStore.instance.simulatedDate = DateTime(2026, 12, 25);

// Clear simulation
TapakStore.instance.simulatedDate = null;
```

**Customize injection (optional):**
```dart
// Use a different header name
TapakStore.instance.simulatedDateConfig = const TapakSimulatedDateConfig(
  headerName: 'X-Current-Date',
);

// Use query param instead (Dio only)
TapakStore.instance.simulatedDateConfig = const TapakSimulatedDateConfig(
  headerName: null,
  queryParamName: 'currentDate',
);

// Both header and query param
TapakStore.instance.simulatedDateConfig = const TapakSimulatedDateConfig(
  headerName: 'X-Simulated-Date',
  queryParamName: 'simulatedDate',
);
```

**Using the UI:**
1. Open the inspector → tap **⋮** menu → **QA Tools**
2. Use the date/time picker to set or clear the simulated date
3. An amber banner appears when simulation is active

| Client | Header Injection | Query Param Injection |
|--------|:----------------:|:---------------------:|
| Dio | ✅ | ✅ |
| http | ✅ | ❌ (url is immutable) |

---

## ✨ Features

| Feature | Dio | http | Description |
|---------|:---:|:----:|-------------|
| 📡 **HTTP Logging** | ✅ | ✅ | Automatically logs all requests |
| 🎨 **Beautiful UI** | ✅ | ✅ | Color-coded method badges and status indicators |
| ⏱️ **Timing** | ✅ | ✅ | Request/response duration tracking |
| 📋 **Full Inspection** | ✅ | ✅ | Headers, body, query params with copy-to-clipboard |
| 🔍 **Search & Filter** | ✅ | ✅ | Filter by URL or method; search inside any body |
| 🎯 **JSON Viewer** | ✅ | ✅ | Syntax-highlighted viewer — no lag on large responses |
| 🔴 **Error Alerts** | ✅ | ✅ | Overlay button turns red on errors |
| 🖥️ **Console Logging** | ✅ | ✅ | Formatted debug console output with box borders |
| 🌙 **Dark Mode** | ✅ | ✅ | Full dark/light theme support |
| 🪄 **iOS-style Overlay** | ✅ | ✅ | Draggable frosted-glass button with animations |
| 🎨 **Custom Button Color** | ✅ | ✅ | Set any colour for the overlay button |
| 📤 **HAR Export** | ✅ | ✅ | Export requests as HAR 1.2 |
| 🖇️ **Copy as cURL** | ✅ | ✅ | Copy any request as a ready-to-run `curl` command |
| 🔄 **Request Replay** | ✅ | ✅ | Re-run any request for QA testing |
| 🕐 **Date Simulation** | ✅ | ✅* | Inject simulated date for QA testing |
| 🔢 **Binary Decoding** | ✅ | ✅ | `List<int>` responses decoded to UTF-8 |

> *http supports header injection only; query param injection requires Dio

---

## 🚧 Coming Soon

Planned for upcoming releases:

- [ ] ✏️ **Edit & Resend** — change URL, headers, or body before replaying a request
- [ ] 🎭 **Response Mocking** — force a status code, delay, or custom body for any endpoint
- [ ] 🔒 **Sensitive Header Redaction** — mask `Authorization`, cookies, and API keys in the UI, console, and exports
- [ ] 📁 **Share / Save to File** — export HAR or JSON as a file instead of only the clipboard
- [ ] 💾 **Persistent History** (opt-in) — keep requests across app restarts and crashes
- [ ] 🔌 **More Clients** — Chopper, GraphQL, and Dart's built-in `HttpClient`
- [ ] 📊 **Stats & Status Filter** — error count, slowest requests, filter by status code

Have a feature request? [Open an issue](https://github.com/rajuwahyudii/tapak/issues).

---

## 📸 Screenshots

<p align="center">
  <img src="assets/response.png" width="250" alt="Response view">
  <img src="assets/search.png" width="250" alt="Search functionality">
</p>
<p align="center">
  <em>JSON Response Viewer</em> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <em>Search in Body</em>
</p>

<p align="center">
  <img src="assets/export and replay.png" width="250" alt="Export and replay">
  <img src="assets/rename.png" width="250" alt="Rename feature">
</p>
<p align="center">
  <em>Export HAR & Replay</em> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <em>Request List</em>
</p>

---

## 🚀 Quick Start

### 1. Add dependency

```yaml
dependencies:
  tapak: ^0.3.0
```

### 2. Add interceptor

**For Dio:**

```dart
import 'package:flutter/foundation.dart';
import 'package:tapak/tapak.dart';

final dio = Dio()
  ..interceptors.add(TapakInterceptor(
    enabled: kDebugMode,      // show in UI inspector
    logToConsole: kDebugMode, // also print to debug console
  ));
```

**For http package:**

```dart
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:tapak/tapak.dart';

final client = TapakHttpClient(
  http.Client(),
  enabled: kDebugMode,
  logToConsole: kDebugMode,
);

final response = await client.get(Uri.parse('https://api.example.com/posts'));
```

### 3. Add overlay button

Wrap your home widget inside `MaterialApp.builder`:

```dart
MaterialApp(
  builder: (context, child) => TapakOverlay(
    enabled: kDebugMode,
    child: child!,
  ),
  home: const MyHomePage(),
)
```

**That's it!** A draggable iOS-style button appears on the right side of the screen showing the live request count. Tap it to open the inspector.

---

## 📖 Usage

### Overlay Button

The floating button provides quick access to the inspector. It starts at the right-middle of the screen and can be dragged anywhere.

```dart
MaterialApp(
  builder: (context, child) => TapakOverlay(
    enabled: kDebugMode,
    child: child!,
  ),
)
```

**Button behaviour:**
- Shows live request count
- Turns **red** when any request has errored
- Fades to 40% opacity after 4 s of inactivity (wakes on touch or new request)
- Scales down on press for tactile feedback
- Fully draggable — position persists across the session
- Default position: right edge, vertically centred

**Toggle visibility at runtime:**

```dart
TapakStore.instance.showButton = false; // hide
TapakStore.instance.showButton = true;  // show
```

**Set a custom colour:**

```dart
TapakStore.instance.buttonColor = Colors.teal;    // custom
TapakStore.instance.buttonColor = null;           // back to auto (grey → blue → red)
```

> The error state (red) always overrides a custom colour so the signal is never lost.

### Navigate Manually

Open the inspector from anywhere in your app:

```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => const TapakInspectorScreen()),
);
```

### HAR Export

Tap the **download** icon in the inspector app bar to copy all recorded requests as a [HAR 1.2](https://w3c.github.io/web-performance/specs/HAR/Overview.html) JSON string to the clipboard. Paste it into [Chrome DevTools](https://developer.chrome.com/docs/devtools), [Charles](https://www.charlesproxy.com), or any HAR viewer.

You can also generate HAR programmatically:

```dart
import 'package:tapak/tapak.dart';

final har = HarExporter.toHarString(TapakStore.instance.transactions);
// or as a Map for custom serialisation:
final map = HarExporter.toHarMap(TapakStore.instance.transactions);
```

### Copy as cURL

Open any request → **⋮** menu → **Copy as cURL** (or long-press a request in the list). The clipboard gets a ready-to-run command you can paste into a terminal or send to your backend team.

You can also build it in code:

```dart
import 'package:tapak/tapak.dart';

final tx = TapakStore.instance.transactions.first;

final cmd = CurlExporter.toCurl(tx);
// curl -X POST 'https://api.example.com/login' \
//   -H 'Content-Type: application/json' \
//   --data-raw '{"user":"demo"}'

// Mask Authorization, Cookie, X-Api-Key, ... before sharing publicly
final safe = CurlExporter.toCurl(tx, redactHeaders: true);
```

Dio `FormData` is converted to `-F` fields; file parts use their filename (`-F 'file=@photo.jpg'`), so adjust the path before running.

### Request Replay (QA Simulation)

Re-run any recorded request with one tap — perfect for QA testing and debugging.

**How to use:**

1. Open any transaction detail screen
2. Tap the **⋮** menu → **Replay request**
3. The request is re-sent with the same method, URL, headers, and body
4. A new transaction appears in the list marked with a 🔄 **replay** badge

**Setup for Dio:**

```dart
import 'package:dio/dio.dart';
import 'package:tapak/tapak.dart';

final dio = Dio()
  ..interceptors.add(TapakInterceptor(
    enabled: true,
    logToConsole: true,
  ));

// Make requests as normal — replay is available automatically
await dio.get('https://api.example.com/users');
await dio.post('https://api.example.com/users', data: {'name': 'John'});
```

**Setup for http package:**

```dart
import 'package:http/http.dart' as http;
import 'package:tapak/tapak.dart';

final client = TapakHttpClient(
  http.Client(),
  enabled: true,
  logToConsole: true,
);

// Make requests as normal — replay is available automatically
await client.get(Uri.parse('https://api.example.com/users'));
await client.post(
  Uri.parse('https://api.example.com/users'),
  body: jsonEncode({'name': 'John'}),
  headers: {'Content-Type': 'application/json'},
);
```

**Programmatic replay:**

```dart
import 'package:tapak/tapak.dart';

// Get any recorded transaction
final original = TapakStore.instance.transactions.first;

// Replay it
final replayed = await TapakReplayer.replay(original);
print('Status: ${replayed.statusCode}');
print('Duration: ${replayed.durationText}');
```

> **Note:** Replayed requests use the `http` package internally, so they work regardless of whether the original was made with Dio or http.

---

## ⚙️ Configuration

### Console Logging

```dart
TapakInterceptor(
  enabled: true,       // UI inspector
  logToConsole: true,  // debug console output
)
```

Console output (truncated at 100 lines for large responses):

```
[Tapak] ╔══════════════════════════════════════════════════════════════════════╗
        ║ << RESPONSE  [200]  1.2s                                             ║
        ╠══════════════════════════════════════════════════════════════════════╣
        ║ GET  /posts/1                                                        ║
        ╠══════════════════════════════════════════════════════════════════════╣
        ║ {                                                                    ║
        ║   "userId": 1,                                                       ║
        ║   "id": 1,                                                           ║
        ║   "title": "sunt aut facere repellat..."                             ║
        ║ }                                                                    ║
        ╚══════════════════════════════════════════════════════════════════════╝
```

### Console Options

```dart
TapakPrinter.title = 'MyApp API';  // custom prefix in every log line
TapakPrinter.showHeaders = true;   // include headers in output
```

### Store Configuration

```dart
// Increase transaction cap (default: 200)
TapakStore.instance.maxTransactions = 500;

// Clear all logs
TapakStore.instance.clear();

// Show / hide the overlay button
TapakStore.instance.showButton = false;

// Set a custom button colour
TapakStore.instance.buttonColor = Colors.deepPurple;

// Listen to changes
TapakStore.instance.addListener(() {
  final count = TapakStore.instance.transactions.length;
  debugPrint('Tapak: $count requests recorded');
});
```

---

## 🔧 API Reference

### TapakInterceptor (Dio)

```dart
TapakInterceptor({
  TapakStore? store,         // custom store instance (default: TapakStore.instance)
  bool enabled = true,       // enable UI inspector
  bool logToConsole = false, // enable console logging
})
```

### TapakHttpClient (http package)

```dart
TapakHttpClient(
  Client innerClient,
  {
    TapakStore? store,
    bool enabled = true,
    bool logToConsole = false,
  }
)
```

### TapakOverlay

```dart
TapakOverlay({
  required Widget child,
  bool enabled = true,  // set to kDebugMode to hide in release builds
})
```

### TapakStore

```dart
// Singleton
TapakStore.instance

// Properties
List<HttpTransaction> transactions   // newest-first, read-only
int maxTransactions                  // cap (default: 200)
bool showButton                      // show/hide the overlay FAB
Color? buttonColor                   // null = auto colour scheme
DateTime? simulatedDate              // QA date simulation
TapakSimulatedDateConfig simulatedDateConfig  // injection config

// Methods
void add(HttpTransaction tx)
void update(HttpTransaction tx)
void clear()
HttpTransaction? findById(String id)
```

### TapakSimulatedDateConfig

```dart
TapakSimulatedDateConfig({
  String? headerName = 'X-Simulated-Date',  // header to inject (null = disabled)
  String? queryParamName,                    // query param to inject (Dio only)
  String Function(DateTime)? format,         // custom date formatter
})
```

### HarExporter

```dart
// Pretty-printed HAR 1.2 JSON string
HarExporter.toHarString(List<HttpTransaction> transactions)

// Raw Map for custom serialisation
HarExporter.toHarMap(List<HttpTransaction> transactions)
```

### CurlExporter

```dart
// Shell-safe curl command for one transaction
CurlExporter.toCurl(HttpTransaction tx)

// Replace sensitive header values with <redacted>
CurlExporter.toCurl(tx, redactHeaders: true)

// Custom list of headers to redact (lowercase names)
CurlExporter.toCurl(tx, redactHeaders: true, sensitiveHeaders: {'x-token'})
```

### TapakPrinter

```dart
TapakPrinter.title = 'MyApp';      // custom title prefix (default: null)
TapakPrinter.showHeaders = false;  // include headers in output (default: false)
```

### TapakReplayer

```dart
// Replay any recorded transaction
Future<HttpTransaction> TapakReplayer.replay(HttpTransaction original)

// The returned transaction has:
// - isReplayed = true (shows replay badge in UI)
// - Fresh requestTime and responseTime
// - New response from the server
```

---

## 📝 Example

```dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tapak/tapak.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tapak Demo',
      builder: (context, child) => TapakOverlay(
        enabled: kDebugMode,
        child: child!,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _dio = Dio()
    ..interceptors.add(TapakInterceptor(
      enabled: kDebugMode,
      logToConsole: kDebugMode,
    ));

  Future<void> _fetchPosts() async {
    await _dio.get('https://jsonplaceholder.typicode.com/posts');
  }

  Future<void> _createPost() async {
    await _dio.post(
      'https://jsonplaceholder.typicode.com/posts',
      data: {'title': 'Test', 'body': 'Hello Tapak', 'userId': 1},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tapak Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: _fetchPosts, child: const Text('GET Posts')),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _createPost, child: const Text('POST Create')),
          ],
        ),
      ),
    );
  }
}
```

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

## 📄 License

MIT — see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- [Alice](https://github.com/jhomlala/alice) — inspiration for this project
- [Chucker](https://github.com/ChuckerTeam/chucker) — Android HTTP inspector
- [pretty_dio_logger](https://pub.dev/packages/pretty_dio_logger) — console logging inspiration

---

<p align="center">
  Made with ❤️ for Flutter developers
</p>
