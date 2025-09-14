// Value Notifier: hold the data
// ValueListenableBuilder: listen to the data(You don't need set state)

import 'package:flutter/material.dart';

ValueNotifier<int> selectedPageNotifier = ValueNotifier(0);
ValueNotifier<bool> isDarkNotifier = ValueNotifier(true);
