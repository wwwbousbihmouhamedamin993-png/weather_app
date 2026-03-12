# 📚 Week 3 Summary — What I Learned

---

## Day 1 — API Calls with Dio

> **Fetching data from the internet**

| | |
|---|---|
| **What** | Fetching data from the internet |
| **How** | `dio.get(url, queryParameters: {...})` |
| **Why** | Your app needs data from servers |

```dart
final dio = Dio();
final response = await dio.get(url);
response.data // ← the JSON you get back
```

✅ `dio` auto-decodes JSON  
✅ `dio` auto-throws on errors  
✅ `queryParameters` builds the URL for you  

### Remember

| Keyword | Meaning |
|---|---|
| `async` | "This takes time — don't freeze the app" |
| `await` | "Wait here until data comes back" |

---

## Day 2 — Models + fromJson

> **Converting messy JSON into clean Dart objects**

| | |
|---|---|
| **What** | Converting messy JSON into clean Dart objects |
| **How** | Create a class with a `fromJson` factory |
| **Why** | `weather.temp` is cleaner than `json['main']['temp']` |

### Before vs After

```dart
// ❌ BEFORE — raw JSON
json['weather'][0]['description']   // messy, easy to typo

// ✅ AFTER — model
weather.description                 // clean, autocomplete helps
```

### The Pattern

```dart
factory Weather.fromJson(Map<String, dynamic> json) {
  return Weather(
    description: json['weather'][0]['description'],
    temp: json['main']['temp'].toDouble(), // ← int → double
  );
}
```

> 💡 `.toDouble()` — because the API sometimes sends an `int` but your field expects a `double`

---

## Day 3 — Freezed + build_runner

> **Auto-generating boring model code**

| | |
|---|---|
| **What** | Auto-generating repetitive model code |
| **How** | `@freezed` annotation + `dart run build_runner build` |
| **Why** | You write only the fields — Freezed writes the rest |

### Without vs With Freezed

| Without Freezed | With Freezed |
|---|---|
| You write: constructor, `==`, `hashCode`, `toString`, `copyWith`, `fromJson`, `toJson` | You write: **just the fields** |
| ~50+ lines per model | ~10 lines per model |

### The 4 Things to Remember

1. `@freezed` on top of the class
2. `abstract class` (freezed 3.x)
3. `part 'filename.freezed.dart'`
4. Run `dart run build_runner build`

### Template — copy this every time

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

### What You Get Free 🎁

| | |
|---|---|
| `.copyWith()` | Copy an object with some fields changed |
| `==` | Compare two objects by value |
| `toString()` | Prints nicely in the console |

### build_runner Commands

```bash
# Run once after changing a model
dart run build_runner build

# Auto-runs when you save — use this during dev
dart run build_runner watch
```

### ⚡ Key Rule

> 🟡 Red lines **BEFORE** build_runner = **normal**  
> 🔴 Red lines **AFTER** build_runner = **actual problem**  
> Always re-run after changing a freezed model.
