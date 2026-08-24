class Employee {
  String? name;
  double? salary;
  String? department;

  double annualSalary() {
    return salary! * 12;
  }

  void increaseSalary(double percentage) {
    salary = salary! * (1 + percentage / 100);
  }
}

void main() {
  Employee employee = Employee();

  employee.name = "Ahmed";
  employee.salary = 5000;
  employee.department = "IT";

  print("Name: ${employee.name}");
  print("Department: ${employee.department}");
  print("Annual Salary: ${employee.annualSalary()}");

  employee.increaseSalary(10);

  print("New Salary: ${employee.salary}");
}