void main(){
  // ======================= tipe data primitif > int, float, bool, char
  int umur = 20;
  double tinggi = 1.70;
  bool isStudent = true;



  // ======================= tipe data non primitif > string, array, list, map
  // string disebut non primitif karena string adalah kumpulan dari char
  // depannya kapital, jadi dia tuh masuknya class 

  String name = "abidah fatimatuzzahrah";
  
  print("nama saya ${name.toUpperCase()}"); //interpolasi, jadi bisa pake method
  print("tinggi saya " + tinggi.toString() + " meter"); //non-interpolasi, jadi pake pendekatan to string
  print("Nama saya adalah $name, umur saya $umur tahun, tinggi saya $tinggi meter, dan saya seorang mahasiswa: $isStudent");

  // collection > array, list, map
  // list > array yang bisa menampung data yang berbeda tipe (0,1,2,3 ...)

  List <String> names = ["ayu", "budi", "caca"];
  print(names);



  // ======================= tipe data dynamic, var
  // tujuan dari dynamic dan var adalah untuk menampung data yang tidak diketahui tipenya
  var a = 8;
  print("$a tipe datanya adalah ${a.runtimeType}"); // si var ini mana bisa

  // dynamic bisa menampung data yang berbeda tipe, sedangkan var tidak bisa
  dynamic b = 8;
  print("$b tipe datanya adalah ${b.runtimeType}");
  b = "biduan";
  print("$b tipe datanya adalah ${b.runtimeType}"); // diginikan ga eror
  b = "biduan";
  print("$b tipe datanya adalah ${b.runtimeType}");
  b = 3.8;
  print("$b tipe datanya adalah ${b.runtimeType}");


  List <dynamic> random = [1, 2, -3, 4, 5.2]; 
  // kalo pake double ga eror sih, tapi angkanya jadi double. kalo pake int, kalo ada angka desimalnya, dia bakal error. jadi pake num aja biar aman
  // kalo bingung langsung pake dynamic aja
  print(random);

  print(random[4]);
  random.add(100);
  print(random);

  // collection map > key-value pair, key harus unik, value bisa sama
  Map <String, dynamic> user = {
    "username": "abidah",
    "email": "abidah@example.com",
  };

  print(user);

  if(user["username"] == "abidah"){
    print("username benar");
  } else {
    print("username salah");
  }


  List <Map<String, dynamic>> users = [
    {
      "nama": "abidah",
      "email": "abidah@example.com",
      "kelas": "SE 08-01",
      "umur": 20,
    },
    {
      "nama": "agus",
      "email": "agus@example.com",
      "kelas": "SE 08-01",
      "umur": 21,
    } ];

    print(users[1]);
  
  for(var item in users){
    print(item["nama"]);
  }


}