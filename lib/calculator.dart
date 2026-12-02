class Calculator {
  static const double doorArea = 1.9, windowArea = 1.5;
  static double liters(double l, double w, double h, int doors, int windows, int coats) {
    double wall = 2 * (l + w) * h - doors * doorArea - windows * windowArea;
    if (wall < 0) wall = 0;
    return wall * coats / 10;
  }
  static int tiles(double l, double w, int tileCm, double waste) {
    double tileArea = tileCm / 100 * tileCm / 100;
    return (l * w / tileArea * (1 + waste / 100) - 0.0001).ceil();
  }
  static int boxes(int tiles, double perBox) {
    if (perBox <= 0) return 0;
    return (tiles / perBox).ceil();
  }
}
