import 'package:flutter_riverpod/flutter_riverpod.dart';

final toggleButtonProvider = StateProvider<int>((ref)=> 0);

//0 -> Not selected
//1 -> Selected FlexPLus
//2 -> Selected Mortgage


final showFlexProvider = StateProvider<bool>((ref)=> true);