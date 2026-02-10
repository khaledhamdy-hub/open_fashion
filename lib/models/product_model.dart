class ProductModel {
  final String? image;
  final String? title;
  final double? price;
  final String? subTitle;
ProductModel({required this.image,required this.title,required this.price,required this.subTitle});


static List<ProductModel> productList = [
  ProductModel(image: "assets/cover/Frame 18.png", title: "October Collection", price: 120, subTitle: "reversible angora cardigan"),
  ProductModel(image: "assets/cover/Rectangle 344.png", title: "October Collection", price: 90, subTitle: "reversible angora cardigan"),
  ProductModel(image: "assets/cover/Rectangle 344 (1).png", title: "October Collection", price: 79, subTitle: "reversible angora cardigan"),
  ProductModel(image: "assets/cover/Rectangle 344 (2).png", title: "October Collection", price: 52, subTitle: "reversible angora cardigan"),
  ProductModel(image: "assets/cover/Rectangle 344 (3).png", title: "October Collection", price: 110, subTitle: "reversible angora cardigan"),
  ProductModel(image: "assets/cover/Rectangle 344 (4).png", title: "October Collection", price: 100, subTitle: "reversible angora cardigan"),

];
}