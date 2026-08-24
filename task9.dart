abstract class Shape {
  double area();
}

class Circle extends Shape {
  double radius = 5;

  @override
  double area() {
    return 3.14 * radius * radius;
  }
}

class Rectangle extends Shape {
  double width = 10;
  double height = 5;

  @override
  double area() {
    return width * height;
  }
}

class Triangle extends Shape {
  double base = 8;
  double height = 4;

  @override
  double area() {
    return 0.5 * base * height;
  }
}

void main() {
  List<Shape> shapes = [
    Circle(),
    Rectangle(),
    Triangle(),
  ];

  for (Shape shape in shapes) {
    print(shape.area());
  }
}