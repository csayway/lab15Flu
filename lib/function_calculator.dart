class FunctionCalculator {
  double calculate(double x) {
    if (x == 0) {
      return 0.0;
    }
    return (90 / (x * x)) + x;
  }
}