// import 'package:app_usage/app_usage.dart';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:iprotect/services/app_usage_local_service.dart';

class ChildModel {
  ChildModel(
      {required this.id,
      required this.name,
      required this.email,
      required this.image,
      required this.token,
      required this.position,
      required this.appsUsageModel});

  final String name;
  final String email;
  final String image;
  final String id;
  final GeoPoint position;
  List<dynamic> appsUsageModel = <AppUsageInfo>[];
  String token;

  factory ChildModel.fromMap(Map<dynamic, dynamic> data, String documentId) {
    if (data == null) {
       //return ;
    }
    final String name = data['name'];
    final String image = data['image'];
    final String email = data['email'];
    final String token = data['token'];
    final List<dynamic> apps = data['appsUsageModel'];
    final GeoPoint position = data['position'];

    return ChildModel(
        id: documentId,
        name: name,
        image: image,
        email: email,
        token: token,
        position: position,
        appsUsageModel: apps);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'image': image,
      'position': position,
      'token': token,
      'appsUsageModel': appsUsageModel,
      //'appsUsageModel': null,
    };
  }

  @override
  String toString() =>
      'id: $id , name: $name , latitude:${position.latitude} , longitude:${position.longitude} ';
}

List<Map<String, dynamic>>? appsList(List<AppUsageInfo> apps) {
  if (apps == null) {
    return null;
  }
  var appsMap = <Map<String, dynamic>>[];
  apps.forEach((value) {
    appsMap.add(value.toMap());
  });
  return appsMap;
}

