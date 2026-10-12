double sum (double a, double b) {
  return a + b.toDouble();
}
// tipe data harus samaan semuanya

String hello(double C) {
  return "Hello, the value is $C";
}
// kalo return string biar ga eror pake $var aja. kalo pake toString() gausah pake $var.

dynamic multiply (int a, [int b = 0]) {
  return a * b;
}

dynamic minus ({required int a, required int b}) {
  return a - b;
}

void main() {
  // print(sum(10.0, 20.0));

  // print(hello(10.0));
  print(minus(a: 10, b: 5));

  // print(multiply(5, 3)); // kalo ngisi b nanti manualnya ga kepake
  // print(multiply(5)); // Uses default value for b
}