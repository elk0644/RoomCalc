# RoomCalc

CSCI410 - Mobile Application, Project 1
Student: Elias El-Khoury
Idea: Room Renovation Estimator

RoomCalc is a one-page Flutter app. You enter a room's measurements and it tells you how much paint and how many tiles to buy, and the total cost. It works offline and has no database.

## What the page does
- **Room:** length, width, height
- **Paint:** doors, windows (Dropdown), coats (Radio), price per liter
- **Tiles:** tile size (Dropdown), waste %, tiles per box, price per box
- **Calculate** button, then a **Project Summary** with paint, tiles and the total cost

Formulas (see `lib/calculator.dart`):
- Wall area = 2 x (L + W) x H - doors - windows
- Liters = wall area x coats / 10 m2 per liter
- Tiles = floor area / tile area, plus waste %
- Boxes = tiles / tiles per box, rounded up
- Total = paint cost + tile cost

Example: 5 x 4 m room, 2.8 m high, 2 coats, 60 x 60 cm tiles gives 9.1 L ($109), 62 tiles, 16 boxes ($480), total $589.

## Files
| File | Job |
|---|---|
| `lib/main.dart` | Starts the app |
| `lib/home.dart` | The page (inputs, button, results) |
| `lib/calculator.dart` | All the formulas |

## Run
```
flutter create . --project-name roomcalc
flutter pub get
flutter run
```
