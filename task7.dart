class Animal {
  String? name;
  int? age;
}

class Dog extends Animal {
  void makeSound() {
    print("Dog: Woof Woof");
  }
}

class Cat extends Animal {
  void makeSound() {
    print("Cat: Meow");
  }
}

class Bird extends Animal {
  void makeSound() {
    print("Bird: Tweet Tweet");
  }
}

void main() {
  Dog dog = Dog();
  dog.name = "Max";
  dog.age = 3;

  Cat cat = Cat();
  cat.name = "Luna";
  cat.age = 2;

  Bird bird = Bird();
  bird.name = "Sky";
  bird.age = 1;

  print(dog.name);
  print(dog.age);
  dog.makeSound();

  print(cat.name);
  print(cat.age);
  cat.makeSound();

  print(bird.name);
  print(bird.age);
  bird.makeSound();
}