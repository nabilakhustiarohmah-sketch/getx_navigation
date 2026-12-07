
import 'package:get/get.dart';
import '../../data/models/item_model.dart';

class ListItemController extends GetxController {
  final items = <ItemModel>[
    ItemModel(
      id: 1,
      name: 'Laptop',
      description: 'Laptop untuk kebutuhan belajar dan pekerjaan.',
      category: 'Elektronik',
      imagePath: 'aset/images/laptop.webp',
    ),
    ItemModel(
      id: 2,
      name: 'Smartphone',
      description: 'Smartphone untuk komunikasi sehari-hari.',
      category: 'Elektronik',
      imagePath: 'aset/images/hp.jpg',
    ),
    ItemModel(
      id: 3,
      name: 'Headphone',
      description: 'Headphone untuk mendengarkan musik.',
      category: 'Aksesoris',
      imagePath: 'aset/images/haadphone.jpg',
    ),
    ItemModel(
      id: 4,
      name: 'Keyboard',
      description: 'Keyboard untuk mengetik dan bekerja.',
      category: 'Aksesoris',
      imagePath: 'aset/images/keyboard.webp',
    ),
    ItemModel(
      id: 5,
      name: 'Smartwatch',
      description: 'Jam tangan pintar dengan fitur modern.',
      category: 'Gadget',
      imagePath: 'aset/images/smartwatch.jpg',
    ),
  ].obs;
}
