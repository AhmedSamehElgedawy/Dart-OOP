class Student {
    String? name;
    int? age;
    int? grade;

    void displayInfo() {
        print("name: $name");
        print("age: $age");
        print("grade: $grade");
    }
    void checkPassed() {
        if (grade! >= 50){
            print("passed");
        }else{
            print("falied");
        }
    }

}

void main() {
    Student student = Student();
    student.name = "Ahmed";
    student.age = 21;
    student.grade = 85;

    student.displayInfo();
    student.checkPassed();
}