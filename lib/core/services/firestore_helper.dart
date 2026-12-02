import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/model/event_dm.dart';
import 'package:evently_app/core/model/user_dm.dart';

///     User methods      //
Future<void> createUserInFirestore(UserDM user) async {
  CollectionReference userCollection = FirebaseFirestore.instance.collection(
    UserDM.collectionName,
  );
  await userCollection.doc(user.id).set(user.toJson());
}

Future<UserDM?> getUserFromFirestore(String id) async {
  CollectionReference userCollection = FirebaseFirestore.instance.collection(
    UserDM.collectionName,
  );

  DocumentReference reference = userCollection.doc(id); // Reference => location
  DocumentSnapshot userSnapshot = await reference.get(); // snapshot   => data
  if (!userSnapshot.exists || userSnapshot.data() == null) {
    return null;
  }
  var json = userSnapshot.data() as Map<String, dynamic>;
  return UserDM.fromJson(json);
}

Future<void> addEventToUserFavorites(String eventId) async {
  var favoriteEvents = UserDM.currentUser.favorites;
  if (!favoriteEvents.contains(eventId)) {
    favoriteEvents.add(eventId);
  }
  await FirebaseFirestore.instance
      .collection(UserDM.collectionName)
      .doc(UserDM.currentUser.id)
      .update({"favorites": favoriteEvents});
}

Future<void> removeEventFromUserFavorites(String eventId) async{
  var favoriteEvents = UserDM.currentUser.favorites;
  favoriteEvents.remove(eventId);
 await FirebaseFirestore.instance
      .collection(UserDM.collectionName)
      .doc(UserDM.currentUser.id)
      .update({"favorites": favoriteEvents});
}

//////      Events methods    ////////

 Future<void> createEventInFirestore(EventDM event) async {
  CollectionReference eventsCollection = FirebaseFirestore.instance.collection(
    EventDM.collectionName,
  );
  // eventsCollection.add(event.toJson());
  ///Create a doc with auto generated id
  var emptyDoc = eventsCollection.doc();
  event.id = emptyDoc.id;
  await emptyDoc.set(event.toJson());
}

Future<void> deleteEventFromFirestore(EventDM event) async {
  await FirebaseFirestore.instance
      .collection(EventDM.collectionName)
      .doc(event.id)
      .delete();
}

Future<void> updateEventInFirestore(EventDM event) async {
  await FirebaseFirestore.instance
      .collection(EventDM.collectionName)
      .doc(event.id)
      .update(event.toJson());
}

Stream<List<EventDM>> getAllEvents() {
  Stream<QuerySnapshot> streamQuerySnapshot = FirebaseFirestore.instance
      .collection(EventDM.collectionName)
      .snapshots();
  return streamQuerySnapshot.map((querySnapshot) {
    var documents = querySnapshot.docs;
    return documents
        .map(
          (snapshot) =>
              EventDM.fromJson(snapshot.data() as Map<String, dynamic>),
        )
        .toList();
  });
}

Future<List<EventDM>> getFavoriteEvents() async {
  if (UserDM.currentUser.favorites.isEmpty) {
    return [];
  }
  var eventsCollection = FirebaseFirestore.instance.collection(
    EventDM.collectionName,
  );
  var querySnapshot = await eventsCollection
      .where("id", whereIn: UserDM.currentUser.favorites) // filter by firestore
      .get();
  var documents = querySnapshot.docs;
  var events = documents.map((doc) {
    var json = doc.data();
    return EventDM.fromJson(json);
  }).toList();
   // events =    filter by you
  //     events.where((event) =>
 //  UserDM.currentUser.favorites.contains(event.id)).toList();
  return events;
}


// Future<void> updateUser(UserDM user) async{
//     await FirebaseFirestore.instance
//       .collection(UserDM.collectionName)
//       .doc(user.id)
//       .update(user.toJson());
// }

// Future<void> deleteUser(UserDM user) async{
//     await FirebaseFirestore.instance
//       .collection(UserDM.collectionName)
//       .doc(user.id)
//       .delete();
// }
