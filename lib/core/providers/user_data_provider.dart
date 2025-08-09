import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:glowscan_app/core/models/user.dart';

// This provider will hold the User object. It starts as null.
final userProvider = StateProvider<User?>((ref) => null);
