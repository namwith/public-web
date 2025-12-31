import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  Future<QuerySnapshot> getBranches(String restaurantId) {
    return _db
        .collection('restaurants')
        .doc(restaurantId)
        .collection('branches')
        .where('isActive', isEqualTo: true)
        .get();
  }

  Future<QuerySnapshot> getMenuItems(
      String restaurantId, String branchId) {
    return _db
        .collection('restaurants')
        .doc(restaurantId)
        .collection('branches')
        .doc(branchId)
        .collection('menu_items')
        .where('isAvailable', isEqualTo: true)
        .get();
  }

  Future<QuerySnapshot> findCustomerByPhone(String phone) {
    return _db
        .collection('customers')
        .where('phone', isEqualTo: phone)
        .limit(1)
        .get();
  }

  Future<DocumentReference> createSession({
    required String restaurantId,
    required String branchId,
    required Map<String, dynamic> data,
  }) {
    return _db
        .collection('restaurants')
        .doc(restaurantId)
        .collection('branches')
        .doc(branchId)
        .collection('sessions')
        .add(data);
  }

  Future<void> addSessionItem({
    required String restaurantId,
    required String branchId,
    required String sessionId,
    required Map<String, dynamic> data,
  }) {
    return _db
        .collection('restaurants')
        .doc(restaurantId)
        .collection('branches')
        .doc(branchId)
        .collection('sessions')
        .doc(sessionId)
        .collection('items')
        .add(data);
  }
}
