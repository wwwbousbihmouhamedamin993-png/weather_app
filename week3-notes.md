# 📱 Flutter Bootcamp — Week 3

> *Dio · Models · Freezed · SharedPreferences*

---

## 🗺️ What We Covered

| Day | Topic | TL;DR |
|:---:|-------|-------|
| 1 | 🌐 **Dio** | Fetch data from the internet |
| 2 | 🧱 **Models + fromJson** | Turn raw JSON into clean Dart objects |
| 3 | ❄️ **Freezed + build_runner** | Auto-generate all the boring model code |
| 4 | 💾 **SharedPreferences** | Save small data that survives app restarts |

---

## Day 1 — API Calls with Dio

### The Big Idea
Your app needs to talk to the internet. Dio is the package that does it cleanly.

```dart
final dio = Dio();
final response = await dio.get(url, queryParameters: {'q': 'London'});
response.data  // ← already decoded JSON, ready to use
```

### Why Dio?
- ✅ **Auto-decodes JSON** — no manual parsing needed
- ✅ **Auto-throws on errors** — bad status codes become exceptions
- ✅ **`queryParameters`** — builds `?q=London&appid=xxx` for you

### The Two Magic Words

| Keyword | What it means |
|---------|---------------|
| `async` | "This takes time — don't freeze the app" |
| `await` | "Wait here until the data comes back" |

> 💡 Think of `await` like ordering coffee — you wait at the counter until it's ready, you don't block the entire cafe.

---

## Day 2 — Models + fromJson

### The Problem

```dart
// ❌ Raw JSON — messy, fragile, easy to typo
json['weather'][0]['description']

// ✅ Model — clean, autocomplete works, readable
weather.description
```

### The Pattern

```dart
factory Weather.fromJson(Map<String, dynamic> json) {
  return Weather(
    description: json['weather'][0]['description'],
    temp: json['main']['temp'].toDouble(),  // ← int → double
  );
}
```

> ⚠️ **Why `.toDouble()`?** APIs are inconsistent — they sometimes send `20` (int) instead of `20.0` (double). `.toDouble()` handles both cases safely.

---

## Day 3 — Freezed + build_runner

### The Problem It Solves

Every model needs: constructor, `==`, `hashCode`, `toString`, `copyWith`, `fromJson`, `toJson`...

| Without Freezed | With Freezed |
|-----------------|--------------|
| ~50+ lines per model | ~10 lines per model |
| You write everything | You write **only the fields** |
| Easy to get wrong | Generated = always correct |

### The Template *(copy this every time)*

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
part 'FILENAME.freezed.dart';

@freezed
abstract class ModelName with _$ModelName {
  const factory ModelName({
    required String field1,
    required int field2,
  }) = _ModelName;
}
```

### The 4 Steps to Remember

```
1. @freezed annotation on the class
2. abstract class  (freezed 3.x requirement)
3. part 'filename.freezed.dart'
4. dart run build_runner build
```

### What You Get for Free 🎁

| | |
|---|---|
| `.copyWith()` | Copy an object, change only some fields |
| `==` | Compare two objects by their values |
| `toString()` | Prints nicely in the debug console |

### Commands

```bash
# Run once (after changing a model)
dart run build_runner build

# Keep running in background (use during dev)
dart run build_runner watch
```

### 🚦 The Red Lines Rule

```
🟡 Red squiggles BEFORE build_runner  →  totally normal, ignore
🔴 Red squiggles AFTER  build_runner  →  actual problem, fix it
```

---

## Day 4 — SharedPreferences

### The Big Idea

```
Normal Map       →  lives in memory, dies when app closes
SharedPreferences →  saves to disk, survives forever
```

### Basic Usage

```dart
// 1. Always get instance first (needs await!)
final prefs = await SharedPreferences.getInstance();

// 2. Save
await prefs.setStringList('favourites', ['London', 'Paris']);

// 3. Load
List<String> cities = prefs.getStringList('favourites') ?? [];
//                                                        ↑
//                              if null (first time), use empty list
```

### Supported Types *(only these 5)*

| Save | Load | Type |
|------|------|------|
| `setString` | `getString` | `String` |
| `setInt` | `getInt` | `int` |
| `setDouble` | `getDouble` | `double` |
| `setBool` | `getBool` | `bool` |
| `setStringList` | `getStringList` | `List<String>` |

> ❌ No objects, no Maps, no complex types — only simple stuff

### Common Mistakes

**❌ Missing `await`**
```dart
final prefs = SharedPreferences.getInstance();   // WRONG — this is a Future!
final prefs = await SharedPreferences.getInstance(); // ✅ CORRECT
```

**❌ Typo in key name**
```dart
prefs.setStringList('favourites', list);  // saving with this key
prefs.getStringList('favoutires');         // ❌ typo = reads nothing!
```

**❌ Overwriting old data**
```dart
List<String> fav = [];           // ❌ starts fresh every time
fav.add(city);

List<String> fav = prefs.getStringList('favourites') ?? []; // ✅ loads existing
fav.add(city);
```

### Useful Patterns

**Prevent duplicates:**
```dart
if (!favourite.contains(city)) {
  favourite.add(city);
  await prefs.setStringList('favourites', favourite);
}
```

**Load on app start:**
```dart
@override
void initState() {
  super.initState();
  loadFavourites();  // ← always load saved data when screen opens
}
```

---

## 🏗️ What We Built This Week

The full Weather App — end to end:

- [x] Search any city → fetch and show weather
- [x] Dio API call to OpenWeatherMap
- [x] `WeatherModel` with manual `fromJson`
- [x] Refactored to Freezed model + build_runner
- [x] Save favourite cities with SharedPreferences
- [x] Tap a favourite → load its weather
- [x] Delete a favourite
- [x] No duplicate favourites
- [x] Loading spinner while fetching

---

## 🔑 Key Rules — Cheat Sheet

| Rule | Why it matters |
|------|----------------|
| Use `final`, not `late var` | `late var` breaks on web |
| Variables go in `_State`, not `Widget` | Widget class is just a constructor |
| Always `await SharedPreferences.getInstance()` | Without it you get a `Future`, not the object |
| Use the **same key** for get and set | Typos make data disappear silently |
| Load the existing list before adding to it | Otherwise you overwrite all old data |
| Use `abstract class` with Freezed 3.x | New Dart rule for mixins |

---

*End of Week 3* 🎉