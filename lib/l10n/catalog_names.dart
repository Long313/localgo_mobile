import 'l10n.dart';

/// Names of the curated categories and experience tags, by slug. Server names
/// (Vietnamese) are used for slugs added later.
String? categoryName(String slug) => switch (slug) {
  'attraction' => l10n.catAttraction,
  'bar' => l10n.catBar,
  'cafe' => l10n.catCafe,
  'entertainment' => l10n.catEntertainment,
  'hotel' => l10n.catHotel,
  'nature' => l10n.catNature,
  'restaurant' => l10n.catRestaurant,
  'shopping' => l10n.catShopping,
  'street-food' => l10n.catStreetFood,
  _ => null,
};

String? tagName(String slug) => switch (slug) {
  'beautiful-space' => l10n.tagBeautifulSpace,
  'budget' => l10n.tagBudget,
  'cheap' => l10n.tagCheap,
  'check-in' => l10n.tagCheckIn,
  'date' => l10n.tagDate,
  'food' => l10n.tagFood,
  'great-view' => l10n.tagGreatView,
  'hidden-gem' => l10n.tagHiddenGem,
  'local-culture' => l10n.tagLocalCulture,
  'quiet' => l10n.tagQuiet,
  'solo' => l10n.tagSolo,
  'tasty' => l10n.tagTasty,
  'with-family' => l10n.tagWithFamily,
  'with-friends' => l10n.tagWithFriends,
  'work-friendly' => l10n.tagWorkFriendly,
  _ => null,
};
