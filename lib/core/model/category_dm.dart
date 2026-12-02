import 'package:evently_app/core/utils/app_images.dart';
import 'package:material_ui/material_ui.dart';

class CategoryDM {
  final int id;
  final String nameEn;
  final String nameAr;
  final String imageLight;
  final String imageDark;
  final IconData icon;

  const CategoryDM({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.imageLight,
    required this.imageDark,
    required this.icon,
  });

  static final List<CategoryDM> allCategories = [
    CategoryDM(
      id: 0,
      nameEn: 'All',
      nameAr: 'الكل',
      imageLight: '',
      imageDark: '',
      icon: Icons.grid_view_rounded,
    ),
    CategoryDM(
      id: 1,
      nameEn: 'Sport',
      nameAr: 'رياضة',
      imageLight: Assets.imagesSportLight,
      imageDark: Assets.imagesSportDark,
      icon: Icons.sports_soccer,
    ),
    CategoryDM(
      id: 2,
      nameEn: 'Book Club',
      nameAr: 'نادي الكتاب',
      imageLight: Assets.imagesBookclubLight,
      imageDark: Assets.imagesBookclubDark,
      icon: Icons.menu_book,
    ),
    CategoryDM(
      id: 3,
      nameEn: 'Birthday',
      nameAr: 'عيد ميلاد',
      imageLight: Assets.imagesBirthdayLight,
      imageDark: Assets.imagesBirthdayDark,
      icon: Icons.cake,
    ),
    CategoryDM(
      id: 4,
      nameEn: 'Meeting',
      nameAr: 'اجتماع',
      imageLight: Assets.imagesMeetingLight,
      imageDark: Assets.imagesMeetingDark,
      icon: Icons.meeting_room,
    ),
    CategoryDM(
      id: 5,
      nameEn: 'Exhibition',
      nameAr: 'معرض',
      imageLight: Assets.imagesExhibitionLight,
      imageDark: Assets.imagesExhibitionDark,
      icon: Icons.museum,
    ),
  ];

  static final List<CategoryDM> categories = [
    CategoryDM(
      id: 1,
      nameEn: 'Sport',
      nameAr: 'رياضة',
      imageLight: Assets.imagesSportLight,
      imageDark: Assets.imagesSportDark,
      icon: Icons.sports_soccer,
    ),
    CategoryDM(
      id: 2,
      nameEn: 'Book Club',
      nameAr: 'نادي الكتاب',
      imageLight: Assets.imagesBookclubLight,
      imageDark: Assets.imagesBookclubDark,
      icon: Icons.menu_book,
    ),
    CategoryDM(
      id: 3,
      nameEn: 'Birthday',
      nameAr: 'عيد ميلاد',
      imageLight: Assets.imagesBirthdayLight,
      imageDark: Assets.imagesBirthdayDark,
      icon: Icons.cake,
    ),
    CategoryDM(
      id: 4,
      nameEn: 'Meeting',
      nameAr: 'اجتماع',
      imageLight: Assets.imagesMeetingLight,
      imageDark: Assets.imagesMeetingDark,
      icon: Icons.meeting_room,
    ),
    CategoryDM(
      id: 5,
      nameEn: 'Exhibition',
      nameAr: 'معرض',
      imageLight: Assets.imagesExhibitionLight,
      imageDark: Assets.imagesExhibitionDark,
      icon: Icons.museum,
    ),
  ];

  static CategoryDM getCategoryById(int id) =>
      categories.firstWhere((category) => category.id == id);
}
