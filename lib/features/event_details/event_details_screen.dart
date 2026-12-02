import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/services/firestore_helper.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/category_dm.dart';
import 'package:evently_app/core/model/event_dm.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/widgets/show_toast_msg.dart';
import 'package:evently_app/core/widgets/appbar_icon.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key, required this.eventDM});
  final EventDM eventDM;

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late var theme = Theme.of(context);
  late var provider = Provider.of<AppProvider>(context);
  late var appLocalizations = AppLocalizations.of(context)!;
  late var height = MediaQuery.sizeOf(context).height;
  late CategoryDM category = CategoryDM.getCategoryById(
    widget.eventDM.categoryId,
  );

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
        elevation: 0,
        title: Text(
          appLocalizations.eventDetails,
          style: theme.textTheme.titleMedium,
        ),
        actions: [
          AppBarIcon(
            icon: Icons.edit_outlined,
            color: theme.colorScheme.primary,
            onTap: () {
              GoRouter.of(
                context,
              ).push(AppRouter.kEditEventScreen, extra: widget.eventDM);
            },
          ),
          AppBarIcon(
            icon: Icons.delete,
            color: theme.colorScheme.scrim,
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(
                    appLocalizations.deleteEvent,
                    style: theme.textTheme.titleSmall?.copyWith(fontSize: 20),
                  ),
                  content: Text(appLocalizations.areYouSureDelete),
                  actions: [
                    TextButton(
                      onPressed: () => GoRouter.of(context).pop(),
                      child: Text(appLocalizations.cancel),
                    ),
                    TextButton(
                      onPressed: () {
                        deleteEventFromFirestore(widget.eventDM);
                        setState(() {});
                        GoRouter.of(context).push(AppRouter.kMainScreen);
                        showToastMsg(
                          msg: appLocalizations.eventDeletedSuccessfully,
                          backgroundColor: AppColors.green,
                        );
                      },
                      child: Text(
                        appLocalizations.delete,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.scrim,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: height * 0.23,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  image: DecorationImage(
                    image: AssetImage(
                      provider.isLightMode
                          ? category.imageLight
                          : category.imageDark,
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
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  widget.eventDM.title,
                  style: theme.textTheme.titleMedium?.copyWith(fontSize: 24),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 16),
              buildDateTimeSection(),
              const SizedBox(height: 16),
              Text(
                appLocalizations.description,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.secondaryFixed,
                    width: 1,
                  ),
                ),
                child: Text(
                  widget.eventDM.description,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDateTimeSection() {
    String formattedDate = DateFormat("d MMMM").format(widget.eventDM.date);
    String formattedTime = DateFormat("h:mm a").format(widget.eventDM.date);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.secondaryFixed, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.secondaryFixed,
                    width: 1,
                  ),
                ),
                child: Image.asset(
                  Assets.imagesCalendarAdd,
                  color: theme.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(formattedDate, style: theme.textTheme.bodyLarge),
                  Text(formattedTime, style: theme.textTheme.labelLarge),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
