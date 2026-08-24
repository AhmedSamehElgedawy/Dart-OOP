class Car {
  String? brand;
  String? model;
  int? speed;
  bool? isRunning;

  void start() {
    isRunning = true;
    print("Car started");
  }

  void stop() {
    isRunning = false;
    speed = 0;
    print("Car stopped");
  }

  void accelerate() {
    if (isRunning == true) {
      speed = speed! + 10;
    } else {
      print("Car is not running");
    }
  }

  void displayInfo() {
    print("Brand: $brand");
    print("Model: $model");
    print("Speed: $speed");
    print("Running: $isRunning");
  }
}

void main() {
  Car car = Car();

  car.brand = "Toyota";
  car.model = "Corolla";
  car.speed = 0;
  car.isRunning = false;

  car.start();
  
  car.accelerate();

  car.displayInfo();

  car.stop();

  car.displayInfo();
}