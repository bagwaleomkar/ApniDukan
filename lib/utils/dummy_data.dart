/// Dummy data for UI testing
class DummyData {
  // Nearby Shops
  static final List<Map<String, dynamic>> shops = [
    {
      'id': '1',
      'name': 'Ramesh Kirana Store',
      'distance': '0.5 km',
      'rating': 4.5,
      'isOpen': true,
      'image': 'assets/images/shop1.jpg',
    },
    {
      'id': '2',
      'name': 'Sharma General Store',
      'distance': '1.2 km',
      'rating': 4.2,
      'isOpen': true,
      'image': 'assets/images/shop2.jpg',
    },
    {
      'id': '3',
      'name': 'Patel Grocery',
      'distance': '2.0 km',
      'rating': 4.7,
      'isOpen': false,
      'image': 'assets/images/shop3.jpg',
    },
  ];
  
  // Products
  static final List<Map<String, dynamic>> products = [
    {
      'id': '1',
      'name': 'Atta (Wheat Flour)',
      'price': 350.0,
      'unit': '10 kg',
      'image': 'assets/images/atta.jpg',
      'stock': 25,
    },
    {
      'id': '2',
      'name': 'Rice',
      'price': 450.0,
      'unit': '10 kg',
      'image': 'assets/images/rice.jpg',
      'stock': 30,
    },
    {
      'id': '3',
      'name': 'Toor Dal',
      'price': 150.0,
      'unit': '1 kg',
      'image': 'assets/images/dal.jpg',
      'stock': 50,
    },
    {
      'id': '4',
      'name': 'Sugar',
      'price': 45.0,
      'unit': '1 kg',
      'image': 'assets/images/sugar.jpg',
      'stock': 40,
    },
    {
      'id': '5',
      'name': 'Cooking Oil',
      'price': 180.0,
      'unit': '1 L',
      'image': 'assets/images/oil.jpg',
      'stock': 20,
    },
    {
      'id': '6',
      'name': 'Tea Powder',
      'price': 120.0,
      'unit': '250 g',
      'image': 'assets/images/tea.jpg',
      'stock': 35,
    },
  ];
  
  // Orders
  static final List<Map<String, dynamic>> orders = [
    {
      'id': 'ORD001',
      'shopName': 'Ramesh Kirana Store',
      'items': 3,
      'total': 540.0,
      'status': 'pending',
      'date': '2026-02-05',
    },
    {
      'id': 'ORD002',
      'shopName': 'Sharma General Store',
      'items': 2,
      'total': 350.0,
      'status': 'accepted',
      'date': '2026-02-04',
    },
    {
      'id': 'ORD003',
      'shopName': 'Patel Grocery',
      'items': 5,
      'total': 820.0,
      'status': 'delivered',
      'date': '2026-02-03',
    },
  ];
}
