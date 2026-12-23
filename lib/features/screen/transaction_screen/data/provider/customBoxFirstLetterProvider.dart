import 'package:flutter_riverpod/flutter_riverpod.dart';

final firstLetterProvider = StateProvider.family<String, int>((ref, id)=> "");