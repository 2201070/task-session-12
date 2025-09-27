void main() {
  List<Vehicle> vehicleFleet = [
    Car(brand: "Kia", tireCount: 4, maxFuelCapacity: 750),
    Bus(brand: "Toyota", tireCount: 6, maxFuelCapacity: 500),
  ];

  List<int> plannedTrips = [100, 200];

  for (var vehicle in vehicleFleet) {
    var totalFuelRequired = 0;
    for (var tripDistance in plannedTrips) {
      totalFuelRequired += vehicle.calculateFuel(tripDistance);
    }
    if (vehicle.maxFuelCapacity < totalFuelRequired) {
      print(
        "${vehicle.brand} cannot complete all trips with its current fuel.",
      );
    }
  }
}

abstract class Vehicle {
  String _vehicleBrand = "Undefined";
  int _tireCount = 4;
  int maxFuelCapacity;

  Vehicle({
    required String brand,
    required int tireCount,
    required this.maxFuelCapacity,
  }) {
    if (tireCount >= 2) {
      _tireCount = tireCount;
    } else {
      print("Invalid tire count: must be at least 2.");
    }

    if (brand.isNotEmpty) {
      _vehicleBrand = brand;
    } else {
      print("Invalid brand name: cannot be empty.");
    }
  }

  set brand(String brand) {
    if (brand.isNotEmpty) {
      _vehicleBrand = brand;
    } else {
      print("Invalid brand name: cannot be empty.");
    }
  }

  set tireCount(int tireCount) {
    if (tireCount >= 2) {
      _tireCount = tireCount;
    } else {
      print("Invalid tire count: must be at least 2.");
    }
  }

  String get brand => _vehicleBrand;
  int get tireCount => _tireCount;

  int calculateFuel(int distance);
}

class Car extends Vehicle {
  final int _fuelRatePerKm = 10;

  Car({
    required super.brand,
    required super.tireCount,
    required super.maxFuelCapacity,
  });

  @override
  int calculateFuel(int distance) {
    return _fuelRatePerKm * (distance ~/ tireCount);
  }
}

class Bus extends Vehicle {
  final int _fuelRatePerKm = 20;

  Bus({
    required super.brand,
    required super.tireCount,
    required super.maxFuelCapacity,
  });

  @override
  int calculateFuel(int distance) {
    return _fuelRatePerKm * (distance ~/ tireCount);
  }
}
