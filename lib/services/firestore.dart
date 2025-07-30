import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class FireStoreServices {
  FireStoreServices._();
  static final instance = FireStoreServices._();
  final firestore = FirebaseFirestore.instance;

  Future<void> setData(
      {required String path, required Map<String, dynamic> data}) async {
    final refrence = firestore.doc(path);
    refrence.set(data);
    debugPrint('$data');
  }

  Future<void> addData(
      {required String path, required Map<String, dynamic> data}) async {
    final refrence = firestore.collection(path);
    await refrence.add(data);
  }

  Future<void> updateData(
      {required String path, required Map<String, dynamic> data}) async {
    await firestore.doc(path).update(data);
  }

  Future<void> deleteData({required String path}) async {
    final reference = firestore.doc(path);
    reference.delete();
    debugPrint(path);
  }

  Stream<T> documentStream<T>(
      {required String path,
      required T Function(Map<String, dynamic>? data, String documentId)
          builder}) {
    final refrence = firestore.doc(path);
    final snapshot = refrence.snapshots();
    return snapshot.map((snapshot) => builder(snapshot.data(), snapshot.id));
  }

  Stream<List<T>> collectionStream<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentsId) builder,
    Query Function(Query query)? queryBuilder,
    int Function(T lhs, T rhs)? sort,
  }) {
    Query query = firestore.collection(path);
    if (queryBuilder != null) {
      queryBuilder(query);
    }
    final refrence = query.snapshots(includeMetadataChanges: true);
    return refrence.map((snap) {
      final result = snap.docs
          .map((snapshot) =>
              builder(snapshot.data() as Map<String, dynamic>, snapshot.id))
          .where((snapshot) => snapshot != null)
          .toList();
      if (sort != null) {
        result.sort(sort);
      }
      return result;
    });
  }

  Future<List<T>> collectionFuture<T>({
    required String path,
    required T Function(Map<String, dynamic>? data, String documentId) builder,
    Query Function(Query query)? queryBuilder,
    int Function(T lhs, T rhs)? sort,
  })async {
    Query query = firestore.collection(path);
    if (queryBuilder != null) {
      queryBuilder(query);
    }
    final snapshots = await firestore.collection(path).get();
       final result =  snapshots.docs
          .map((snapshot) =>
              builder(snapshot.data() , snapshot.id))
          .where((snapshots) => snapshots != null)
          .toList();
      if (sort != null) {
        result.sort(sort);
      }
      return result;
   
  }
}
