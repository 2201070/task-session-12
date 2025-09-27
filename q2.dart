void main() {
  List<Shape> shapeCollection = [
    Rectangle(height: 15, width: 20),
    Square(sideLength: 10),
    Triangle(height: 10, baseLength: 15),
  ];

  double totalArea = 0.0;
  double totalCost = 0.0;

  for (var shape in shapeCollection) {
    totalArea += shape.area();
  }

  print("Total Area: $totalArea");

  if (totalArea <= 50) {
    totalCost = totalArea * 1.5;
  } else if (totalArea <= 150) {
    totalCost = (50 * 1.5) + (totalArea - 50) * 1.25;
  } else {
    totalCost = (50 * 1.5) + (100 * 1.25) + (totalArea - 150) * 1.0;
  }

  print("Total Cost: $totalCost");
}

class Shape {
  double area() {
    return 0.0;
  }
}

class Rectangle extends Shape {
  double _height = 0;
  double _width = 0;

  Rectangle({required double height, required double width}) {
    if (height > 0 && width > 0) {
      _height = height;
      _width = width;
    } else {
      print("Invalid rectangle dimensions: must be positive.");
    }
  }

  @override
  double area() {
    return _height * _width;
  }
}

class Square extends Shape {
  double _sideLength = 0;

  Square({required double sideLength}) {
    if (sideLength > 0) {
      _sideLength = sideLength;
    } else {
      print("Invalid square side: must be positive.");
    }
  }

  @override
  double area() {
    return _sideLength * _sideLength;
  }
}

class Triangle extends Shape {
  double _height = 0;
  double _baseLength = 0;

  Triangle({required double height, required double baseLength}) {
    if (height > 0 && baseLength > 0) {
      _height = height;
      _baseLength = baseLength;
    } else {
      print("Invalid triangle dimensions: must be positive.");
    }
  }

  @override
  double area() {
    return 0.5 * _height * _baseLength;
  }
}
