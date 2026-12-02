/// 메뉴판의 옵션 하나 (예: 보통 8,000 / 곱빼기 9,000)
class MenuEntryOption {
  String name;
  int price;

  MenuEntryOption({required this.name, this.price = 0});

  Map<String, dynamic> toJson() => {'name': name, 'price': price};

  factory MenuEntryOption.fromJson(Map<String, dynamic> j) => MenuEntryOption(
        name: j['name'] as String? ?? '',
        price: (j['price'] as num?)?.toInt() ?? 0,
      );
}

/// 메뉴판의 메뉴 하나
class MenuEntry {
  String name;
  int price; // 옵션이 있으면 가장 기본 가격 (0이면 가격 모름, 예: 시가)
  List<MenuEntryOption> options;

  MenuEntry({required this.name, this.price = 0, List<MenuEntryOption>? options})
      : options = options ?? [];

  Map<String, dynamic> toJson() => {
        'name': name,
        'price': price,
        'options': options.map((o) => o.toJson()).toList(),
      };

  factory MenuEntry.fromJson(Map<String, dynamic> j) => MenuEntry(
        name: j['name'] as String? ?? '',
        price: (j['price'] as num?)?.toInt() ?? 0,
        options: (j['options'] as List? ?? [])
            .whereType<Map>()
            .map((o) => MenuEntryOption.fromJson(Map<String, dynamic>.from(o)))
            .toList(),
      );
}

/// 상호명으로 저장한 메뉴판 (동네 식당처럼 AI가 모르는 가게용)
class SavedMenu {
  String store;
  List<MenuEntry> entries;
  DateTime updatedAt;

  SavedMenu({
    required this.store,
    List<MenuEntry>? entries,
    DateTime? updatedAt,
  })  : entries = entries ?? [],
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'store': store,
        'entries': entries.map((e) => e.toJson()).toList(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory SavedMenu.fromJson(Map<String, dynamic> j) => SavedMenu(
        store: j['store'] as String? ?? '',
        entries: (j['entries'] as List? ?? [])
            .whereType<Map>()
            .map((e) => MenuEntry.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
        updatedAt: DateTime.tryParse(j['updatedAt'] as String? ?? ''),
      );
}
