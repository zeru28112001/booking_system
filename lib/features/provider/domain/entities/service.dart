/// Domain entity — a bookable sub-service, grouped for the detail tabs.
/// No JSON logic here. No HTTP imports.
class Service {
  const Service({
    required this.id,
    required this.name,
    this.nameMm,
    required this.group,
    required this.price,
    required this.durationMinutes,
  });

  final String id;
  final String name;
  final String? nameMm;

  /// Sub-service tab key, e.g. 'Hair' or 'Repair'.
  final String group;

  /// Price in MMK.
  final int price;
  final int durationMinutes;

  String getLocalizedName(String langCode) {
    if ((langCode == 'my' || langCode == 'mm' || langCode.toLowerCase().contains('myanmar')) &&
        nameMm != null &&
        nameMm!.isNotEmpty) {
      return nameMm!;
    }
    return name;
  }

  @override
  String toString() => 'Service(id: $id, name: $name, group: $group)';
}
