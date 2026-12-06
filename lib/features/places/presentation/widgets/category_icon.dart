import 'package:flutter/material.dart';

/// Maps backend category icon keys to local icons. Unknown keys fall back to
/// a generic pin, so admins can add categories without an app release.
IconData categoryIcon(String key) => switch (key) {
  'restaurant' => Icons.restaurant,
  'cafe' => Icons.local_cafe_outlined,
  'street_food' => Icons.ramen_dining_outlined,
  'bar' => Icons.local_bar_outlined,
  'hotel' => Icons.hotel_outlined,
  'attraction' => Icons.account_balance_outlined,
  'entertainment' => Icons.attractions_outlined,
  'nature' => Icons.park_outlined,
  'shopping' => Icons.shopping_bag_outlined,
  'market' => Icons.storefront_outlined,
  _ => Icons.place_outlined,
};
