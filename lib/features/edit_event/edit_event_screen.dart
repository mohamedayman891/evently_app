import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/services/firestore_helper.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/category_dm.dart';
import 'package:evently_app/core/model/event_dm.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/widgets/appbar_icon.dart';
import 'package:evently_app/core/widgets/categories_tab_bar.dart';
import 'package:evently_app/core/widgets/custom_button.dart';
import 'package:evently_app/core/widgets/custom_text_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class EditEventScreen extends StatefulWidget {
  const EditEventScreen({super.key, required this.eventDM});
  final EventDM eventDM;

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late var theme = Theme.of(context);
  late var provider = Provider.of<AppProvider>(context);
  late var appLocalizations = AppLocalizations.of(context)!;
  late var height = MediaQuery.sizeOf(context).height;
  late CategoryDM selectedCategory;
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late DateTime selectedDate;
  late TimeOfDay selectedTime;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    selectedCategory = CategoryDM.getCategoryById(widget.eventDM.categoryId);
    titleController = TextEditingController(text: widget.eventDM.title);
    descriptionController = TextEditingController(
      text: widget.eventDM.description,
    );
    selectedDate = widget.eventDM.date;
    selectedTime = TimeOfDay(
      hour: widget.eventDM.date.hour,
      minute: widget.eventDM.date.minute,
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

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
          appLocalizations.editEvent,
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
                selectedCategory: selectedCategory,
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
              const SizedBox(height: 20),
              buildUpdateEventButton(),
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
        const SizedBox(width: 6),
        Text(appLocalizations.eventDate, style: theme.textTheme.bodyLarge),
        const Spacer(),
        TextButton(
          onPressed: () async {
            var today = DateTime.now();
            var initialDate = selectedDate.isBefore(today)
                ? today
                : selectedDate;
            selectedDate =
                (await showDatePicker(
                  context: context,
                  firstDate: today,
                  lastDate: today.add(const Duration(days: 365)),
                  initialDate: initialDate,
                )) ??
                selectedDate;
            setState(() {});
          },
          child: Text(
            "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
            style: theme.textTheme.bodyLarge?.copyWith(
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
        const SizedBox(width: 6),
        Text(appLocalizations.eventTime, style: theme.textTheme.bodyLarge),
        const Spacer(),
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
            selectedTime.format(context),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.primaryColor,
              decoration: TextDecoration.underline,
              decorationColor: theme.primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  CustomButton buildUpdateEventButton() => CustomButton(
    isLoading: isLoading,
    text: appLocalizations.updateEvent,
    onTap: () async {
      if (titleController.text.trim().isEmpty) return;
      isLoading = true;
      setState(() {});
      final updatedEvent = EventDM(
        id: widget.eventDM.id,
        ownerId: widget.eventDM.ownerId,
        categoryId: selectedCategory.id,
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        date: DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          selectedTime.hour,
          selectedTime.minute,
        ),
      );
      await updateEventInFirestore(updatedEvent);
      if (mounted) {
        GoRouter.of(context).push(AppRouter.kMainScreen);
      }
      isLoading = false;
      setState(() {});
    },
  );
}
