enum Breakpoint {
  sm(width: 0),
  md(width: 500),
  lg(width: 900),
  xl(width: 1200),
  xxl(width: 1600),
  xxxl(width: 1900);

  final double width;

  const Breakpoint({required this.width});

  static Breakpoint fromWidth(double width) {
    return values.reversed.firstWhere(
      (breakpoint) => breakpoint.width <= width,
      orElse: () => sm,
    );
  }
}
