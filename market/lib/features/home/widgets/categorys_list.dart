import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:market/core/helper/spacing.dart';
import 'package:market/core/routing/app_routs.dart';
import 'package:market/core/theme/app_colors.dart';

class CategorysList extends StatelessWidget {
  const CategorysList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: GestureDetector(
            onTap: () {
              context.pushNamed(
                extra: categories[index].name,
                AppRouts.categoryView,
              );
            },
            child: Column(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.kPrimaryColor,
                  radius: 30,
                  child: Icon(
                    categories[index].icon,
                    color: AppColors.kWhiteColor,
                    size: 30,
                  ),
                ),
                Height(height: 5),
                Text(
                  categories[index].name,
                  style: TextStyle(fontSize: 15.sp),
                ),
              ],
            ),
          ),
        ),
        itemCount: categories.length,
      ),
    );
  }
}

List<CategoryItem> categories = [
  CategoryItem(
    name: 'Smartphones',
    icon: Icons.phone_android,
  ),
  CategoryItem(
    name: 'Laptops',
    icon: Icons.laptop,
  ),
  CategoryItem(
    name: 'Headphones',
    icon: Icons.headphones,
  ),
  CategoryItem(
    name: 'Cameras',
    icon: Icons.camera_alt,
  ),
  CategoryItem(
    name: 'Smartwatches',
    icon: Icons.watch,
  ),
  CategoryItem(
    name: 'Gaming Consoles',
    icon: Icons.videogame_asset,
  ),
  CategoryItem(
    name: 'Tablets',
    icon: Icons.tablet_mac,
  ),
];

class CategoryItem {
  final String name;
  final IconData icon;

  CategoryItem({required this.name, required this.icon});
}
