// arrow function adalah fungsi yang hanya memiliki satu ekspresi dan secara implisit mengembalikan nilai dari ekspresi tersebut. Sintaksnya menggunakan tanda panah `=>` untuk menunjukkan bahwa fungsi tersebut mengembalikan hasil dari ekspresi yang mengikuti tanda panah.
// intinya sih fungsi 1 baris
// tujuannnya kaya fungsi yang sama. tapi dia gapake nama func

class Animal {
  String name;
  int age;

  Animal(this.name, this.age);
  // ini buat constructor, jadi pas bikin object langsung bisa masukin parameter name sama age

  void info() {
    print('Name: $name, Age: $age');
  }

  // Method dengan arrow function
  void displayInfo() => print('Name: $name, Age: $age');
}

void main() {
  Animal animal = Animal('Dog', 5);
  animal.info(); // Output: Name: Dog, Age: 5
  animal.displayInfo(); // Output: Name: Dog, Age: 5
}

// string gaboleh null, null safety
//kalo mau null harus pake tanda tanya di belakang tipe data. 
//misal String? name;

// misal String?? name
// itu artinya bisa null, tapi kalo null bakal diganti sama default value.