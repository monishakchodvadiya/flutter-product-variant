#  Flutter Product Variant Selector

A Flutter implementation of a product detail screen with dynamic variant selection (Color & Size), real-time UI updates, and intelligent handling of invalid combinations.

---

##  Features

* ✅ Select product variants (Color & Size)
* ✅ Dynamic price, image, and stock updates
* ✅ Handles out-of-stock scenarios
* ✅ Prevents invalid variant combinations
* ✅ Smart fallback logic (preserves user intent)
* ✅ Sticky footer synced with selected variant

---

##  Architecture

This project follows a **layered architecture**:

```
lib/
 ├── data/          → Repository (mock data)
 ├── domain/        → Models (Product, Variant)
 ├── provider/      → State management (business logic)
 ├── presentation/  → UI (screens)
 └── main.dart
```

###  State Management: Provider

* Uses `ChangeNotifier`
* Keeps UI reactive and clean
* Simple and scalable approach

---

## 🔍 Variant Resolution Logic

The selected variant is determined based on:

* Selected **Color**
* Selected **Size**



---

## ⚠️ Handling Invalid Combinations

Example:
User selects **Blue + M** (not available)

### ✔ Solution:

* App detects invalid combination
* Automatically adjusts selection to valid variant
* Preserves user intent

👉 Example:

* User selects **Blue**
* If **Blue + M** not available
* Falls back to **Blue + S**

---

##  UX Behavior

*  Disabled unavailable options
*  Auto-correct invalid selections
*  Always shows valid variant
*  Sticky footer always matches selected variant

---

##  Mock Data Source

Currently uses a fake repository:

```dart
ProductRepository
```

* Simulates API using `Future.delayed`
* No backend dependency

---

##  API Integration (Future Scope)

To integrate real API:

1. Replace repository method with API call
2. Parse JSON → Product model
3. No UI changes required

---

## ▶ Getting Started

```bash
flutter pub get
flutter run
```

---

##  Demo Scenarios Covered

* ✅ Valid selection (Red + S)
* ⚠️ Out of stock (Red + M)
* ❌ Invalid combo (Blue + M)
* 🔁 Smart fallback (Blue → S)
* 🔻 Footer consistency

---

##  Key Highlights

* Clean architecture
* Real-world product logic
* Edge-case handling
* Scalable code structure

---

##  Author

Monisha Chodvadiya
Flutter Developer
