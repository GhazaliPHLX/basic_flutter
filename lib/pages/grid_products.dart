import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final List<Product> listProduct = [
    Product(
      id: '01',
      name: 'Redmi Watch 5',
      description:
          'Smartwatch modern dengan layar AMOLED 2,07 inci dan fitur pemantauan kesehatan lengkap.',
      price: 'Rp1.200.000',
      urlImage: 'https://picsum.photos/100',
    ),
    Product(
      id: '02',
      name: 'Logitech G304',
      description:
          'Mouse gaming wireless ringan dengan sensor HERO dan baterai tahan lama.',
      price: 'Rp450.000',
      urlImage: 'https://picsum.photos/200',
    ),
    Product(
      id: '03',
      name: 'Mechanical Keyboard K617',
      description:
          'Keyboard mekanikal compact 60% dengan RGB dan switch responsif.',
      price: 'Rp650.000',
      urlImage: 'https://picsum.photos/300',
    ),
    Product(
      id: '04',
      name: 'Sony WH-CH520',
      description:
          'Headphone Bluetooth dengan kualitas suara jernih dan baterai hingga 50 jam.',
      price: 'Rp799.000',
      urlImage: 'https://picsum.photos/400',
    ),
    Product(
      id: '05',
      name: 'Kindle Paperwhite',
      description:
          'E-reader dengan layar anti-silau yang nyaman digunakan untuk membaca.',
      price: 'Rp2.100.000',
      urlImage: 'https://picsum.photos/500',
    ),
    Product(
      id: '06',
      name: 'Tumbler Stainless 1L',
      description:
          'Botol minum insulated yang menjaga suhu minuman panas maupun dingin.',
      price: 'Rp180.000',
      urlImage: 'https://picsum.photos/600',
    ),
    Product(
      id: '07',
      name: 'Nike Revolution 7',
      description:
          'Sepatu lari ringan dengan bantalan empuk untuk aktivitas sehari-hari.',
      price: 'Rp899.000',
      urlImage: 'https://picsum.photos/700pg',
    ),
    Product(
      id: '08',
      name: 'Xiaomi Smart Lamp',
      description:
          'Lampu pintar dengan pengaturan warna dan kecerahan melalui aplikasi.',
      price: 'Rp299.000',
      urlImage: 'https://picsum.photos/800',
    ),
    Product(
      id: '09',
      name: 'Moka Pot 3 Cups',
      description:
          'Alat seduh kopi klasik untuk menghasilkan kopi bergaya espresso di rumah.',
      price: 'Rp220.000',
      urlImage: 'https://picsum.photos/900',
    ),
    Product(
      id: '10',
      name: 'Anker PowerCore 10000',
      description:
          'Power bank ringkas berkapasitas 10.000 mAh dengan pengisian cepat.',
      price: 'Rp350.000',
      urlImage: 'https://picsum.photos/110',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: const Text(
          'Product List',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.7,
        ),
        itemCount: listProduct.length,
        itemBuilder: (context, index) {
          final product = listProduct[index];
          return GestureDetector(
            onTap: () {},
            child: Card(
              elevation: 4,
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      color: Colors.grey,
                      child: Image.network(
                        product.urlImage,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.broken_image, size: 50);
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        //desc
                        Text(
                          product.description,
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        const SizedBox(height: 14),

                        //price
                        Text(
                          product.price,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blue[700],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
