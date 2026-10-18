import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:flutter/material.dart';

@immutable
class AuthUser {
  const AuthUser({
    required this.id,
    required this.type,
    required this.email,
    required this.name,
  });

  final String id;
  final UserType type;
  final String email;
  final String name;
}
