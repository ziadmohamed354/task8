enum Specialization { General, Pediatric, Surgery }

abstract class Person {
  String? name;
  int? age;

  static int numberOfperson = 0;

  Person(this.name, this.age) {
    numberOfperson++;
  }

  void displayInfo();
}

class Doctor extends Person {
  Specialization? esp;

  Doctor(super.name, super.age, this.esp);

  @override
  void displayInfo() {
    print("Doctor Name: $name , Age: $age  Specialization: $esp");
  }
}

abstract class Insurable {
  void applyInsurance();
}

class Patient extends Person implements Insurable {
  String? insuranceCompany;

  Patient(super.name, super.age, this.insuranceCompany);

  @override
  void applyInsurance() {
    if (insuranceCompany != null) {
      print("$name has insurance from $insuranceCompany");
    } else {
      print("$name has no insurance");
    }
  }

  @override
  void displayInfo() {
    print("Patient Name: $name , Age: $age");
  }
}

void main() {
  Doctor d1 = Doctor("Ahmed", 45, Specialization.Surgery);

  Doctor d2 = Doctor("Mona", 38, Specialization.Pediatric);

  Patient p1 = Patient("Ali", 20, "AXA");

  Patient p2 = Patient("Sara", 25, null);

  List<Person> clinicPeople = [d1, d2, p1, p2];

  for (var person in clinicPeople) {
    person.displayInfo();
  }

  p1.applyInsurance();
  p2.applyInsurance();

  print("\nTotal Persons in System: ${Person.numberOfperson}");
}
