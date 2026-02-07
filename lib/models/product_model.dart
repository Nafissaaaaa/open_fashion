class ProductModel {
  final String image;
  final String name;
  final int price;
  final String description;

  ProductModel({
    required this.image,
    required this.name,
    required this.price,
    required this.description,
  });

  static List<ProductModel> products = [
    ProductModel(
      image: "assets/product/product1.png",
      name: "Product 1",
      price: 100,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: "assets/product/product2.png",
      name: "Product 2",
      price: 90,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: "assets/product/product3.png",
      name: "Product 2",
      price: 89,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: "assets/product/product4.png",
      name: "Product 2",
      price: 67,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: "assets/product/product5.png",
      name: "Product 2",
      price: 38,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: "assets/product/product6.png",
      name: "Product 2",
      price: 90,
      description: "reversible angora cardigan",
    ),
    // Add more products as needed
  ];
}
