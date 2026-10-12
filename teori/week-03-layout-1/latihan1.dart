void main(){
  List<Map<String, dynamic>> product = [
    {
      'id product': 1,
      'name' : 'Laptop',
      'stock' : 10,
      'pic' : 'andra',
      'status' : 'available',
      'created at' : '2024-06-01',
      'updated at' : '2024-06-01'
    },
    {
      'id product': 2,
      'name' : 'Mouse',
      'stock' : 20,
      'pic' : 'dinda',
      'status' : 'available',
      'created at' : '2024-06-01',
      'updated at' : '2024-06-01'
    },
    {
      'id product': 3,
      'name' : 'Keyboard',
      'stock' : 15,
      'pic' : 'marsha',
      'status' : 'available',
      'created at' : '2024-06-01',
      'updated at' : '2024-06-01'
    },
    {
      'id product': 4,
      'name' : 'Monitor',
      'stock' : 5,
      'pic' : 'hafiz',
      'status' : 'available',
      'created at' : '2024-06-01',
      'updated at' : '2024-06-01'
    },
    {
      'id product': 5,
      'name' : 'Printer',
      'stock' : 8,
      'pic' : 'nabila',
      'status' : 'available',
      'created at' : '2024-06-01',
      'updated at' : '2024-06-01'
    },
  ];

  for (var i = 0; i < product.length; i++) {
    print('Product ID: ${product[i]['id product']}');
    print('Name: ${product[i]['name']}');
    print('Stock: ${product[i]['stock']}');
    print('PIC: ${product[i]['pic']}');
    print('Status: ${product[i]['status']}');
    print('Created At: ${product[i]['created at']}');
    print('Updated At: ${product[i]['updated at']}');
    print('-------------------------');
  }
}