
import 'package:e_commerce/controllers/provider_functions.dart';
import 'package:e_commerce/controllers/user_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> appProviders = [
  ChangeNotifierProvider(create: (_) => BottomNavProvider()),
   ChangeNotifierProvider(create: (_) => UserProvider()),
  
];
