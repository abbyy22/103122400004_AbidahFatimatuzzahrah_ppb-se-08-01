/* SOAL 1

void cariPosisi(int target) {
  List<List<int>> list2D = [
    List.generate(3, (i) => (i + 1) * 5),
    List.generate(4, (i) => (i + 1) * 2),
    List.generate(5, (i) => (i + 1) * (i + 1)),
    List.generate(6, (i) => i + 3),
  ];

  print("Isi List:");
  for (var baris in list2D) {
    print(baris.join(' '));
  }

  print("\nBilangan yang dicari: $target");

  bool ditemukan = false;
  for (int i = 0; i < list2D.length; i++) {
    for (int j = 0; j < list2D[i].length; j++) {
      if (list2D[i][j] == target) {
        print("$target berada di:\nbaris ${i + 1} kolom ${j + 1}");
        ditemukan = true;
      }
    }
    if (ditemukan) break;
  }

  if (!ditemukan) {
    print("$target tidak ditemukan di dalam List.");
  }
}

void main() {
  cariPosisi(2);
  print("\n");
  cariPosisi(11);
}


SOAL 2

int fpb(int a, int b) {
  while (b != 0) {
    int temp = b;
    b = a % b;
    a = temp;
  }
  return a;
}

void cariKPK(int a, int b) {
  int kpk = (a * b) ~/ fpb(a, b);
  print("Bilangan 1: $a");
  print("Bilangan 2: $b");
  print("KPK $a dan $b = $kpk");
}

void main() {
  cariKPK(12, 8);
  print("");
  cariKPK(15, 20);
}


SOAL 3
*/

void cariFPB(int a, int b) {
  int x = a;
  int y = b;

  while (y != 0) {
    int temp = y;
    y = x % y;
    x = temp;
  }

  print("Bilangan 1: $a");
  print("Bilangan 2: $b");
  print("FPB $a dan $b = $x");
}

void main() {
  cariFPB(48, 18);
  print("");
  cariFPB(27, 18);
}