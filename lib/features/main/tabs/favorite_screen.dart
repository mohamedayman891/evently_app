import 'package:evently_app/core/services/firestore_helper.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/event_dm.dart';
import 'package:evently_app/core/widgets/event_widget.dart';
import 'package:material_ui/material_ui.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  late var theme = Theme.of(context);
  late var appLocalizations = AppLocalizations.of(context)!;
  late Future<List<EventDM>> eventsFuture;
  @override
  void initState() {
    super.initState();
    eventsFuture = getFavoriteEvents();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<List<EventDM>>(
          future: eventsFuture,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text(appLocalizations.somethingWentWrong));
            } else if (snapshot.hasData) {
              var events = snapshot.requireData;
              return Column(
                children: [
                  Text(
                    appLocalizations.favorite,
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  buildEventsList(events),
                ],
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }

  Widget buildEventsList(List<EventDM> events) {
    if (events.isEmpty) {
      return Expanded(
        child: Center(
          child: Text(
            appLocalizations.noEventsFound,
            style: theme.textTheme.titleSmall?.copyWith(fontSize: 18),
          ),
        ),
      );
    }
    return Expanded(
      child: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) => EventWidget(eventDM: events[index]),
      ),
    );
  }
}
