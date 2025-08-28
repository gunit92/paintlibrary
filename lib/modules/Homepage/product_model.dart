// For demo only

class ProductModel {
  final String image, brandName, title;
  final double price;
  final double? priceAfetDiscount;
  final int? dicountpercent;

  ProductModel({
    required this.image,
    required this.brandName,
    required this.title,
    required this.price,
    this.priceAfetDiscount,
    this.dicountpercent,
  });
}

List<ProductModel> demoPopularProducts = [
  ProductModel(
    image: 'https://images.pexels.com/photos/1585325/pexels-photo-1585325.jpeg?auto=compress&cs=tinysrgb&w=800',
    title: "Mountain Warehouse",
    brandName: "Lipsy london",
    price: 540,
  ),
  ProductModel(
    image: 'https://images.pexels.com/photos/3943937/pexels-photo-3943937.jpeg?auto=compress&cs=tinysrgb&w=800',
    title: "Mountain Beta ",
    brandName: "Lipsy london",
    price: 800,
  ),
  ProductModel(
    image: 'https://images.pexels.com/photos/354939/pexels-photo-354939.jpeg?auto=compress&cs=tinysrgb&w=800',
    title: "Acryclic",
    brandName: "Lipsy london",
    price: 650.62,
  ),
  ProductModel(
    image: 'https://images.pexels.com/photos/2320621/pexels-photo-2320621.jpeg?auto=compress&cs=tinysrgb&w=800',
    title: "Green Poplin ",
    brandName: "Lipsy london",
    price: 1264,
    
    
  ),
  ProductModel(
    image: "https://images.pexels.com/photos/462235/pexels-photo-462235.jpeg?auto=compress&cs=tinysrgb&w=800",
    title: "Green Poplin ",
    brandName: "Lipsy london",
    price: 650.62,

  ),
  ProductModel(
    image: "https://images.pexels.com/photos/462235/pexels-photo-462235.jpeg?auto=compress&cs=tinysrgb&w=800",
    title: "Watercolor",
    brandName: "Lipsy london",
    price: 1264,
    
    
  ),
];
List<ProductModel> demoFlashSaleProducts = [
  ProductModel(
    image: 'https://assets.zyrosite.com/AE04bbL87yupExLB/img-20180617-wa0039-m5Kbzk9lX2SKKgvo.jpg',
    title: "Art Mandala",
    brandName: "Lipsy london",
    price: 650.62,
  ),
  ProductModel(
    image: 'https://images.pexels.com/photos/6127440/pexels-photo-6127440.jpeg?auto=compress&cs=tinysrgb&w=800',
    title: "FS - Nike Air Max 270 Really React",
    brandName: "Lipsy london",
    price: 650.62,
  ),
  ProductModel(
    image: 'https://images.pexels.com/photos/5211559/pexels-photo-5211559.jpeg?auto=compress&cs=tinysrgb&w=800',
    title: "Green Poplin ",
    brandName: "Lipsy london",
    price: 1264,
    
  ),
  ProductModel(
    image: 'https://images.pexels.com/photos/7282687/pexels-photo-7282687.jpeg?auto=compress&cs=tinysrgb&w=800',
    title: "Mountain Beta Warehouse",
    brandName: "Lipsy london",
    price: 800,

  ),ProductModel(
    image: 'https://assets.zyrosite.com/AE04bbL87yupExLB/img-20180617-wa0004-AQEpKWkXEzHvWDea.jpg',
    title: "FS - Nike Air Max 270 Really React",
    brandName: "Lipsy london",
    price: 650.62,
  ),
  ProductModel(
    image: 'https://assets.zyrosite.com/AE04bbL87yupExLB/26-A0xVB9J4R5c19l38.jpg',
    title: "Green Poplin ",
    brandName: "Lipsy london",
    price: 1264,

  ),
  ProductModel(
    image: 'https://assets.zyrosite.com/AE04bbL87yupExLB/img-20180617-wa0018-mjE9RbaPNLTL8zKj.jpg',
    title: "Mountain Beta Warehouse",
    brandName: "Lipsy london",
    price: 800,

  ),
];
List<ProductModel> demoBestSellersProducts = [
  ProductModel(
    image: "https://images.pexels.com/photos/1670043/pexels-photo-1670043.jpeg?auto=compress&cs=tinysrgb&w=800",
    title: "Green Poplin ",
    brandName: "Lipsy london",
    price: 650.62,
  ),
  ProductModel(
    image: "https://images.pexels.com/photos/14096629/pexels-photo-14096629.jpeg?auto=compress&cs=tinysrgb&w=800",
    title: "white satin corset ",
    brandName: "Lipsy london",
    price: 1264,
  ),
  ProductModel(
    image: 'https://images.pexels.com/photos/14127941/pexels-photo-14127941.jpeg?auto=compress&cs=tinysrgb&w=800',
    title: "Mountain Beta Warehouse",
    brandName: "Lipsy london",
    price: 800,
  ),ProductModel(
    image: "https://assets.zyrosite.com/AE04bbL87yupExLB/20180708_162307-Yan9NQ8OL6TxRWB4.jpg",
    title: "white satin corset ",
    brandName: "Lipsy london",
    price: 1264,
  ),
  ProductModel(
    image: 'https://assets.zyrosite.com/AE04bbL87yupExLB/20180708_161707-YBg42wkE8qS8kkGX.jpg',
    title: "Mountain Beta Warehouse",
    brandName: "Lipsy london",
    price: 800,
  ),
  ProductModel(
    image: "https://assets.zyrosite.com/AE04bbL87yupExLB/20180708_170045-dOq4QpkX07cyQe1W.jpg",
    title: "white satin corset ",
    brandName: "Lipsy london",
    price: 1264,
  ),
  ProductModel(
    image: 'https://images.pexels.com/photos/14127941/pexels-photo-14127941.jpeg?auto=compress&cs=tinysrgb&w=800',
    title: "Mountain Beta Warehouse",
    brandName: "Lipsy london",
    price: 800,
  ),
];
List<ProductModel> kidsProducts = [
  ProductModel(
    image: "https://images.pexels.com/photos/9095879/pexels-photo-9095879.jpeg?auto=compress&cs=tinysrgb&w=800",
    title: "Green Poplin ",
    brandName: "Lipsy london",
    price: 650.62,
  ),
  ProductModel(
    image: "https://images.pexels.com/photos/2530499/pexels-photo-2530499.png?auto=compress&cs=tinysrgb&w=800",
    title: "Printed Sleeveless Tiered Swing Dress",
    brandName: "Lipsy london",
    price: 650.62,
  ),
  ProductModel(
    image: "https://images.pexels.com/photos/1418595/pexels-photo-1418595.jpeg?auto=compress&cs=tinysrgb&w=800",
    title: "Ruffle-Sleeve Ponte-Knit Sheath ",
    brandName: "Lipsy london",
    price: 400,
  ),
  ProductModel(
    image: "https://images.pexels.com/photos/1585325/pexels-photo-1585325.jpeg?auto=compress&cs=tinysrgb&w=800",
    title: "Green Mountain Beta Warehouse",
    brandName: "Lipsy london",
    price: 400,
  ),
  ProductModel(
    image: "https://images.pexels.com/photos/2860804/pexels-photo-2860804.jpeg?auto=compress&cs=tinysrgb&w=800",
    title: "Printed Sleeveless Tiered Swing Dress",
    brandName: "Lipsy london",
    price: 654,
  ),
  ProductModel(
    image: "https://images.pexels.com/photos/1690351/pexels-photo-1690351.jpeg?auto=compress&cs=tinysrgb&w=800",
    title: "Mountain Beta Warehouse",
    brandName: "Lipsy london",
    price: 250,
  ),
];
