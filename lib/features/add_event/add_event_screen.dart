import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/services/firestore_helper.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/category_dm.dart';
import 'package:evently_app/core/model/event_dm.dart';
import 'package:evently_app/core/model/user_dm.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/widgets/show_toast_msg.dart';
import 'package:evently_app/core/widgets/appbar_icon.dart';
import 'package:evently_app/core/widgets/categories_tab_bar.dart';
import 'package:evently_app/core/widgets/custom_button.dart';
import 'package:evently_app/core/widgets/custom_text_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  late var theme = Theme.of(context);
  late var provider = Provider.of<AppProvider>(context);
  late var appLocalizations = AppLocalizations.of(context)!;
  late var height = MediaQuery.sizeOf(context).height;
  CategoryDM selectedCategory = CategoryDM.categories[0];
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: AppBarIcon(
          onTap: () {
            GoRouter.of(context).pop();
          },
        ),
        centerTitle: true,
        backgroundColor: AppColors.transparent,
        title: Text(
          appLocalizations.addEvent,
          style: theme.textTheme.titleMedium,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(12),
                height: height * 0.23,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  image: DecorationImage(
                    image: AssetImage(
                      provider.isLightMode
                          ? selectedCategory.imageLight
                          : selectedCategory.imageDark,
                    ),
                    fit: BoxFit.contain,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.secondaryFixed,
                    width: 1,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              CategoriesTabBar(
                categories: CategoryDM.categories,
                onTap: (category) {
                  selectedCategory = category;
                  setState(() {});
                },
              ),
              const SizedBox(height: 12),
              Text(appLocalizations.title, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 6),
              CustomTextField(
                hintText: appLocalizations.eventTitle,
                controller: titleController,
              ),
              const SizedBox(height: 12),
              Text(
                appLocalizations.description,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 6),
              CustomTextField(
                hintText: appLocalizations.eventDescription,
                lines: 6,
                controller: descriptionController,
              ),
              const SizedBox(height: 12),
              buildDateRow(),
              buildTimeRow(),
              const SizedBox(height: 16),
              buildAddEventButton(),
            ],
          ),
        ),
      ),
    );
  }

  Row buildDateRow() {
    return Row(
      children: [
        Image.asset(Assets.imagesCalendarAdd, color: theme.primaryColor),
        SizedBox(width: 6),
        Text(
          "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
          style: theme.textTheme.bodyLarge,
        ),
        Spacer(),
        TextButton(
          onPressed: () async {
            selectedDate =
                (await showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(Duration(days: 365)),
                  initialDate: selectedDate,
                )) ??
                selectedDate;
            setState(() {});
          },
          child: Text(
            appLocalizations.chooseDate,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.primaryColor,
              decoration: TextDecoration.underline,
              decorationColor: theme.primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  Row buildTimeRow() {
    return Row(
      children: [
        Image.asset(Assets.imagesClock, color: theme.primaryColor),
        SizedBox(width: 6),
        Text(selectedTime.format(context), style: theme.textTheme.bodyLarge),
        Spacer(),
        TextButton(
          onPressed: () async {
            selectedTime =
                (await showTimePicker(
                  context: context,
                  initialTime: selectedTime,
                )) ??
                selectedTime;
            setState(() {});
          },
          child: Text(
            appLocalizations.chooseTime,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.primaryColor,
              decoration: TextDecoration.underline,
              decorationColor: theme.primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildAddEventButton() => CustomButton(
    isLoading: isLoading,
    text: appLocalizations.addEvent,
    onTap: () async {
      isLoading = true;
      setState(() {});
      var event = EventDM(
        id: '',
        ownerId: UserDM.currentUser.id,
        title: titleController.text,
        description: descriptionController.text,
        categoryId: selectedCategory.id,
        date: DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          selectedTime.hour,
          selectedTime.minute,
        ),
      );
      await createEventInFirestore(event);
      showToastMsg(
        msg: appLocalizations.eventAddedSuccessfully,
        backgroundColor: AppColors.green,
      );
      if (mounted) {
        GoRouter.of(context).pop();
      }
      isLoading = false;
      setState(() {});
    },
  );
}
