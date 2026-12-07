
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'list_item_controller.dart';
import '../../routes/app_routes.dart';

class ListItemView extends GetView<ListItemController> {
  const ListItemView({super.key});

  static const Color primaryColor = Color(0xFF1565C0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FC),
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Daftar Item',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Obx(
            () => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Koleksi Item',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Pilih salah satu item untuk melihat detailnya.',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 22),

            ...controller.items.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFFE4EAF2),
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.DETAIL_ITEM,
                      arguments: {
                        'id': item.id,
                        'name': item.name,
                        'description': item.description,
                        'category': item.category,
                        'imagePath': item.imagePath,
                      },
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                    ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      item.imagePath,
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          width: 70,
                          height: 70,
                          child: Icon(Icons.image_not_supported),
                        );
                      },
                    ),
                  ),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF263238),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.category,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                item.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  IconData _getItemIcon(String name) {
    switch (name) {
      case 'Laptop':
        return Icons.laptop_mac;
      case 'Smartphone':
        return Icons.smartphone;
      case 'Headphone':
        return Icons.headphones;
      case 'Keyboard':
        return Icons.keyboard;
      case 'Smartwatch':
        return Icons.watch;
      default:
        return Icons.inventory_2;
    }
  }
}
