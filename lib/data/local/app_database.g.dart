// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UniversesTable extends Universes
    with TableInfo<$UniversesTable, UniverseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UniversesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _accentColorHexMeta = const VerificationMeta(
    'accentColorHex',
  );
  @override
  late final GeneratedColumn<String> accentColorHex = GeneratedColumn<String>(
    'accent_color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('#6200EE'),
  );
  static const VerificationMeta _coverUrlMeta = const VerificationMeta(
    'coverUrl',
  );
  @override
  late final GeneratedColumn<String> coverUrl = GeneratedColumn<String>(
    'cover_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    accentColorHex,
    coverUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'universes';
  @override
  VerificationContext validateIntegrity(
    Insertable<UniverseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('accent_color_hex')) {
      context.handle(
        _accentColorHexMeta,
        accentColorHex.isAcceptableOrUnknown(
          data['accent_color_hex']!,
          _accentColorHexMeta,
        ),
      );
    }
    if (data.containsKey('cover_url')) {
      context.handle(
        _coverUrlMeta,
        coverUrl.isAcceptableOrUnknown(data['cover_url']!, _coverUrlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UniverseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UniverseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      accentColorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accent_color_hex'],
      )!,
      coverUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_url'],
      ),
    );
  }

  @override
  $UniversesTable createAlias(String alias) {
    return $UniversesTable(attachedDatabase, alias);
  }
}

class UniverseRow extends DataClass implements Insertable<UniverseRow> {
  final String id;
  final String name;
  final String description;
  final String accentColorHex;
  final String? coverUrl;
  const UniverseRow({
    required this.id,
    required this.name,
    required this.description,
    required this.accentColorHex,
    this.coverUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['accent_color_hex'] = Variable<String>(accentColorHex);
    if (!nullToAbsent || coverUrl != null) {
      map['cover_url'] = Variable<String>(coverUrl);
    }
    return map;
  }

  UniversesCompanion toCompanion(bool nullToAbsent) {
    return UniversesCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      accentColorHex: Value(accentColorHex),
      coverUrl: coverUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(coverUrl),
    );
  }

  factory UniverseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UniverseRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      accentColorHex: serializer.fromJson<String>(json['accentColorHex']),
      coverUrl: serializer.fromJson<String?>(json['coverUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'accentColorHex': serializer.toJson<String>(accentColorHex),
      'coverUrl': serializer.toJson<String?>(coverUrl),
    };
  }

  UniverseRow copyWith({
    String? id,
    String? name,
    String? description,
    String? accentColorHex,
    Value<String?> coverUrl = const Value.absent(),
  }) => UniverseRow(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    accentColorHex: accentColorHex ?? this.accentColorHex,
    coverUrl: coverUrl.present ? coverUrl.value : this.coverUrl,
  );
  UniverseRow copyWithCompanion(UniversesCompanion data) {
    return UniverseRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      accentColorHex: data.accentColorHex.present
          ? data.accentColorHex.value
          : this.accentColorHex,
      coverUrl: data.coverUrl.present ? data.coverUrl.value : this.coverUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UniverseRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('accentColorHex: $accentColorHex, ')
          ..write('coverUrl: $coverUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, description, accentColorHex, coverUrl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UniverseRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.accentColorHex == this.accentColorHex &&
          other.coverUrl == this.coverUrl);
}

class UniversesCompanion extends UpdateCompanion<UniverseRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> accentColorHex;
  final Value<String?> coverUrl;
  final Value<int> rowid;
  const UniversesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.accentColorHex = const Value.absent(),
    this.coverUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UniversesCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    this.accentColorHex = const Value.absent(),
    this.coverUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<UniverseRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? accentColorHex,
    Expression<String>? coverUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (accentColorHex != null) 'accent_color_hex': accentColorHex,
      if (coverUrl != null) 'cover_url': coverUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UniversesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? description,
    Value<String>? accentColorHex,
    Value<String?>? coverUrl,
    Value<int>? rowid,
  }) {
    return UniversesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      accentColorHex: accentColorHex ?? this.accentColorHex,
      coverUrl: coverUrl ?? this.coverUrl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (accentColorHex.present) {
      map['accent_color_hex'] = Variable<String>(accentColorHex.value);
    }
    if (coverUrl.present) {
      map['cover_url'] = Variable<String>(coverUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UniversesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('accentColorHex: $accentColorHex, ')
          ..write('coverUrl: $coverUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MediaItemsTable extends MediaItems
    with TableInfo<$MediaItemsTable, MediaItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _universeIdMeta = const VerificationMeta(
    'universeId',
  );
  @override
  late final GeneratedColumn<String> universeId = GeneratedColumn<String>(
    'universe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES universes (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _releaseDateMeta = const VerificationMeta(
    'releaseDate',
  );
  @override
  late final GeneratedColumn<DateTime> releaseDate = GeneratedColumn<DateTime>(
    'release_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storyOrderMeta = const VerificationMeta(
    'storyOrder',
  );
  @override
  late final GeneratedColumn<int> storyOrder = GeneratedColumn<int>(
    'story_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _synopsisMeta = const VerificationMeta(
    'synopsis',
  );
  @override
  late final GeneratedColumn<String> synopsis = GeneratedColumn<String>(
    'synopsis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _runtimeMinutesMeta = const VerificationMeta(
    'runtimeMinutes',
  );
  @override
  late final GeneratedColumn<int> runtimeMinutes = GeneratedColumn<int>(
    'runtime_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seasonsMeta = const VerificationMeta(
    'seasons',
  );
  @override
  late final GeneratedColumn<int> seasons = GeneratedColumn<int>(
    'seasons',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _posterUrlMeta = const VerificationMeta(
    'posterUrl',
  );
  @override
  late final GeneratedColumn<String> posterUrl = GeneratedColumn<String>(
    'poster_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    universeId,
    title,
    type,
    releaseDate,
    storyOrder,
    synopsis,
    runtimeMinutes,
    seasons,
    posterUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('universe_id')) {
      context.handle(
        _universeIdMeta,
        universeId.isAcceptableOrUnknown(data['universe_id']!, _universeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_universeIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('release_date')) {
      context.handle(
        _releaseDateMeta,
        releaseDate.isAcceptableOrUnknown(
          data['release_date']!,
          _releaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_releaseDateMeta);
    }
    if (data.containsKey('story_order')) {
      context.handle(
        _storyOrderMeta,
        storyOrder.isAcceptableOrUnknown(data['story_order']!, _storyOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_storyOrderMeta);
    }
    if (data.containsKey('synopsis')) {
      context.handle(
        _synopsisMeta,
        synopsis.isAcceptableOrUnknown(data['synopsis']!, _synopsisMeta),
      );
    }
    if (data.containsKey('runtime_minutes')) {
      context.handle(
        _runtimeMinutesMeta,
        runtimeMinutes.isAcceptableOrUnknown(
          data['runtime_minutes']!,
          _runtimeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('seasons')) {
      context.handle(
        _seasonsMeta,
        seasons.isAcceptableOrUnknown(data['seasons']!, _seasonsMeta),
      );
    }
    if (data.containsKey('poster_url')) {
      context.handle(
        _posterUrlMeta,
        posterUrl.isAcceptableOrUnknown(data['poster_url']!, _posterUrlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      universeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}universe_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      releaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}release_date'],
      )!,
      storyOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}story_order'],
      )!,
      synopsis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}synopsis'],
      )!,
      runtimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}runtime_minutes'],
      ),
      seasons: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seasons'],
      ),
      posterUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poster_url'],
      ),
    );
  }

  @override
  $MediaItemsTable createAlias(String alias) {
    return $MediaItemsTable(attachedDatabase, alias);
  }
}

class MediaItemRow extends DataClass implements Insertable<MediaItemRow> {
  final String id;
  final String universeId;
  final String title;
  final String type;
  final DateTime releaseDate;
  final int storyOrder;
  final String synopsis;
  final int? runtimeMinutes;
  final int? seasons;
  final String? posterUrl;
  const MediaItemRow({
    required this.id,
    required this.universeId,
    required this.title,
    required this.type,
    required this.releaseDate,
    required this.storyOrder,
    required this.synopsis,
    this.runtimeMinutes,
    this.seasons,
    this.posterUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['universe_id'] = Variable<String>(universeId);
    map['title'] = Variable<String>(title);
    map['type'] = Variable<String>(type);
    map['release_date'] = Variable<DateTime>(releaseDate);
    map['story_order'] = Variable<int>(storyOrder);
    map['synopsis'] = Variable<String>(synopsis);
    if (!nullToAbsent || runtimeMinutes != null) {
      map['runtime_minutes'] = Variable<int>(runtimeMinutes);
    }
    if (!nullToAbsent || seasons != null) {
      map['seasons'] = Variable<int>(seasons);
    }
    if (!nullToAbsent || posterUrl != null) {
      map['poster_url'] = Variable<String>(posterUrl);
    }
    return map;
  }

  MediaItemsCompanion toCompanion(bool nullToAbsent) {
    return MediaItemsCompanion(
      id: Value(id),
      universeId: Value(universeId),
      title: Value(title),
      type: Value(type),
      releaseDate: Value(releaseDate),
      storyOrder: Value(storyOrder),
      synopsis: Value(synopsis),
      runtimeMinutes: runtimeMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(runtimeMinutes),
      seasons: seasons == null && nullToAbsent
          ? const Value.absent()
          : Value(seasons),
      posterUrl: posterUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(posterUrl),
    );
  }

  factory MediaItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaItemRow(
      id: serializer.fromJson<String>(json['id']),
      universeId: serializer.fromJson<String>(json['universeId']),
      title: serializer.fromJson<String>(json['title']),
      type: serializer.fromJson<String>(json['type']),
      releaseDate: serializer.fromJson<DateTime>(json['releaseDate']),
      storyOrder: serializer.fromJson<int>(json['storyOrder']),
      synopsis: serializer.fromJson<String>(json['synopsis']),
      runtimeMinutes: serializer.fromJson<int?>(json['runtimeMinutes']),
      seasons: serializer.fromJson<int?>(json['seasons']),
      posterUrl: serializer.fromJson<String?>(json['posterUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'universeId': serializer.toJson<String>(universeId),
      'title': serializer.toJson<String>(title),
      'type': serializer.toJson<String>(type),
      'releaseDate': serializer.toJson<DateTime>(releaseDate),
      'storyOrder': serializer.toJson<int>(storyOrder),
      'synopsis': serializer.toJson<String>(synopsis),
      'runtimeMinutes': serializer.toJson<int?>(runtimeMinutes),
      'seasons': serializer.toJson<int?>(seasons),
      'posterUrl': serializer.toJson<String?>(posterUrl),
    };
  }

  MediaItemRow copyWith({
    String? id,
    String? universeId,
    String? title,
    String? type,
    DateTime? releaseDate,
    int? storyOrder,
    String? synopsis,
    Value<int?> runtimeMinutes = const Value.absent(),
    Value<int?> seasons = const Value.absent(),
    Value<String?> posterUrl = const Value.absent(),
  }) => MediaItemRow(
    id: id ?? this.id,
    universeId: universeId ?? this.universeId,
    title: title ?? this.title,
    type: type ?? this.type,
    releaseDate: releaseDate ?? this.releaseDate,
    storyOrder: storyOrder ?? this.storyOrder,
    synopsis: synopsis ?? this.synopsis,
    runtimeMinutes: runtimeMinutes.present
        ? runtimeMinutes.value
        : this.runtimeMinutes,
    seasons: seasons.present ? seasons.value : this.seasons,
    posterUrl: posterUrl.present ? posterUrl.value : this.posterUrl,
  );
  MediaItemRow copyWithCompanion(MediaItemsCompanion data) {
    return MediaItemRow(
      id: data.id.present ? data.id.value : this.id,
      universeId: data.universeId.present
          ? data.universeId.value
          : this.universeId,
      title: data.title.present ? data.title.value : this.title,
      type: data.type.present ? data.type.value : this.type,
      releaseDate: data.releaseDate.present
          ? data.releaseDate.value
          : this.releaseDate,
      storyOrder: data.storyOrder.present
          ? data.storyOrder.value
          : this.storyOrder,
      synopsis: data.synopsis.present ? data.synopsis.value : this.synopsis,
      runtimeMinutes: data.runtimeMinutes.present
          ? data.runtimeMinutes.value
          : this.runtimeMinutes,
      seasons: data.seasons.present ? data.seasons.value : this.seasons,
      posterUrl: data.posterUrl.present ? data.posterUrl.value : this.posterUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaItemRow(')
          ..write('id: $id, ')
          ..write('universeId: $universeId, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('storyOrder: $storyOrder, ')
          ..write('synopsis: $synopsis, ')
          ..write('runtimeMinutes: $runtimeMinutes, ')
          ..write('seasons: $seasons, ')
          ..write('posterUrl: $posterUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    universeId,
    title,
    type,
    releaseDate,
    storyOrder,
    synopsis,
    runtimeMinutes,
    seasons,
    posterUrl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaItemRow &&
          other.id == this.id &&
          other.universeId == this.universeId &&
          other.title == this.title &&
          other.type == this.type &&
          other.releaseDate == this.releaseDate &&
          other.storyOrder == this.storyOrder &&
          other.synopsis == this.synopsis &&
          other.runtimeMinutes == this.runtimeMinutes &&
          other.seasons == this.seasons &&
          other.posterUrl == this.posterUrl);
}

class MediaItemsCompanion extends UpdateCompanion<MediaItemRow> {
  final Value<String> id;
  final Value<String> universeId;
  final Value<String> title;
  final Value<String> type;
  final Value<DateTime> releaseDate;
  final Value<int> storyOrder;
  final Value<String> synopsis;
  final Value<int?> runtimeMinutes;
  final Value<int?> seasons;
  final Value<String?> posterUrl;
  final Value<int> rowid;
  const MediaItemsCompanion({
    this.id = const Value.absent(),
    this.universeId = const Value.absent(),
    this.title = const Value.absent(),
    this.type = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.storyOrder = const Value.absent(),
    this.synopsis = const Value.absent(),
    this.runtimeMinutes = const Value.absent(),
    this.seasons = const Value.absent(),
    this.posterUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaItemsCompanion.insert({
    required String id,
    required String universeId,
    required String title,
    required String type,
    required DateTime releaseDate,
    required int storyOrder,
    this.synopsis = const Value.absent(),
    this.runtimeMinutes = const Value.absent(),
    this.seasons = const Value.absent(),
    this.posterUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       universeId = Value(universeId),
       title = Value(title),
       type = Value(type),
       releaseDate = Value(releaseDate),
       storyOrder = Value(storyOrder);
  static Insertable<MediaItemRow> custom({
    Expression<String>? id,
    Expression<String>? universeId,
    Expression<String>? title,
    Expression<String>? type,
    Expression<DateTime>? releaseDate,
    Expression<int>? storyOrder,
    Expression<String>? synopsis,
    Expression<int>? runtimeMinutes,
    Expression<int>? seasons,
    Expression<String>? posterUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (universeId != null) 'universe_id': universeId,
      if (title != null) 'title': title,
      if (type != null) 'type': type,
      if (releaseDate != null) 'release_date': releaseDate,
      if (storyOrder != null) 'story_order': storyOrder,
      if (synopsis != null) 'synopsis': synopsis,
      if (runtimeMinutes != null) 'runtime_minutes': runtimeMinutes,
      if (seasons != null) 'seasons': seasons,
      if (posterUrl != null) 'poster_url': posterUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? universeId,
    Value<String>? title,
    Value<String>? type,
    Value<DateTime>? releaseDate,
    Value<int>? storyOrder,
    Value<String>? synopsis,
    Value<int?>? runtimeMinutes,
    Value<int?>? seasons,
    Value<String?>? posterUrl,
    Value<int>? rowid,
  }) {
    return MediaItemsCompanion(
      id: id ?? this.id,
      universeId: universeId ?? this.universeId,
      title: title ?? this.title,
      type: type ?? this.type,
      releaseDate: releaseDate ?? this.releaseDate,
      storyOrder: storyOrder ?? this.storyOrder,
      synopsis: synopsis ?? this.synopsis,
      runtimeMinutes: runtimeMinutes ?? this.runtimeMinutes,
      seasons: seasons ?? this.seasons,
      posterUrl: posterUrl ?? this.posterUrl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (universeId.present) {
      map['universe_id'] = Variable<String>(universeId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (releaseDate.present) {
      map['release_date'] = Variable<DateTime>(releaseDate.value);
    }
    if (storyOrder.present) {
      map['story_order'] = Variable<int>(storyOrder.value);
    }
    if (synopsis.present) {
      map['synopsis'] = Variable<String>(synopsis.value);
    }
    if (runtimeMinutes.present) {
      map['runtime_minutes'] = Variable<int>(runtimeMinutes.value);
    }
    if (seasons.present) {
      map['seasons'] = Variable<int>(seasons.value);
    }
    if (posterUrl.present) {
      map['poster_url'] = Variable<String>(posterUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaItemsCompanion(')
          ..write('id: $id, ')
          ..write('universeId: $universeId, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('storyOrder: $storyOrder, ')
          ..write('synopsis: $synopsis, ')
          ..write('runtimeMinutes: $runtimeMinutes, ')
          ..write('seasons: $seasons, ')
          ..write('posterUrl: $posterUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProgressEntriesTable extends UserProgressEntries
    with TableInfo<$UserProgressEntriesTable, UserProgressRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProgressEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _mediaItemIdMeta = const VerificationMeta(
    'mediaItemId',
  );
  @override
  late final GeneratedColumn<String> mediaItemId = GeneratedColumn<String>(
    'media_item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES media_items (id)',
    ),
  );
  static const VerificationMeta _isWatchedMeta = const VerificationMeta(
    'isWatched',
  );
  @override
  late final GeneratedColumn<bool> isWatched = GeneratedColumn<bool>(
    'is_watched',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_watched" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _watchedAtMeta = const VerificationMeta(
    'watchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> watchedAt = GeneratedColumn<DateTime>(
    'watched_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
    'tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _personalNoteMeta = const VerificationMeta(
    'personalNote',
  );
  @override
  late final GeneratedColumn<String> personalNote = GeneratedColumn<String>(
    'personal_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    mediaItemId,
    isWatched,
    watchedAt,
    tags,
    personalNote,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProgressRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('media_item_id')) {
      context.handle(
        _mediaItemIdMeta,
        mediaItemId.isAcceptableOrUnknown(
          data['media_item_id']!,
          _mediaItemIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mediaItemIdMeta);
    }
    if (data.containsKey('is_watched')) {
      context.handle(
        _isWatchedMeta,
        isWatched.isAcceptableOrUnknown(data['is_watched']!, _isWatchedMeta),
      );
    }
    if (data.containsKey('watched_at')) {
      context.handle(
        _watchedAtMeta,
        watchedAt.isAcceptableOrUnknown(data['watched_at']!, _watchedAtMeta),
      );
    }
    if (data.containsKey('tags')) {
      context.handle(
        _tagsMeta,
        tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta),
      );
    }
    if (data.containsKey('personal_note')) {
      context.handle(
        _personalNoteMeta,
        personalNote.isAcceptableOrUnknown(
          data['personal_note']!,
          _personalNoteMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {mediaItemId};
  @override
  UserProgressRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProgressRow(
      mediaItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_item_id'],
      )!,
      isWatched: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_watched'],
      )!,
      watchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}watched_at'],
      ),
      tags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags'],
      )!,
      personalNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}personal_note'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProgressEntriesTable createAlias(String alias) {
    return $UserProgressEntriesTable(attachedDatabase, alias);
  }
}

class UserProgressRow extends DataClass implements Insertable<UserProgressRow> {
  final String mediaItemId;
  final bool isWatched;
  final DateTime? watchedAt;
  final String tags;
  final String personalNote;
  final DateTime updatedAt;
  const UserProgressRow({
    required this.mediaItemId,
    required this.isWatched,
    this.watchedAt,
    required this.tags,
    required this.personalNote,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['media_item_id'] = Variable<String>(mediaItemId);
    map['is_watched'] = Variable<bool>(isWatched);
    if (!nullToAbsent || watchedAt != null) {
      map['watched_at'] = Variable<DateTime>(watchedAt);
    }
    map['tags'] = Variable<String>(tags);
    map['personal_note'] = Variable<String>(personalNote);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProgressEntriesCompanion toCompanion(bool nullToAbsent) {
    return UserProgressEntriesCompanion(
      mediaItemId: Value(mediaItemId),
      isWatched: Value(isWatched),
      watchedAt: watchedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(watchedAt),
      tags: Value(tags),
      personalNote: Value(personalNote),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProgressRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProgressRow(
      mediaItemId: serializer.fromJson<String>(json['mediaItemId']),
      isWatched: serializer.fromJson<bool>(json['isWatched']),
      watchedAt: serializer.fromJson<DateTime?>(json['watchedAt']),
      tags: serializer.fromJson<String>(json['tags']),
      personalNote: serializer.fromJson<String>(json['personalNote']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'mediaItemId': serializer.toJson<String>(mediaItemId),
      'isWatched': serializer.toJson<bool>(isWatched),
      'watchedAt': serializer.toJson<DateTime?>(watchedAt),
      'tags': serializer.toJson<String>(tags),
      'personalNote': serializer.toJson<String>(personalNote),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProgressRow copyWith({
    String? mediaItemId,
    bool? isWatched,
    Value<DateTime?> watchedAt = const Value.absent(),
    String? tags,
    String? personalNote,
    DateTime? updatedAt,
  }) => UserProgressRow(
    mediaItemId: mediaItemId ?? this.mediaItemId,
    isWatched: isWatched ?? this.isWatched,
    watchedAt: watchedAt.present ? watchedAt.value : this.watchedAt,
    tags: tags ?? this.tags,
    personalNote: personalNote ?? this.personalNote,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProgressRow copyWithCompanion(UserProgressEntriesCompanion data) {
    return UserProgressRow(
      mediaItemId: data.mediaItemId.present
          ? data.mediaItemId.value
          : this.mediaItemId,
      isWatched: data.isWatched.present ? data.isWatched.value : this.isWatched,
      watchedAt: data.watchedAt.present ? data.watchedAt.value : this.watchedAt,
      tags: data.tags.present ? data.tags.value : this.tags,
      personalNote: data.personalNote.present
          ? data.personalNote.value
          : this.personalNote,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProgressRow(')
          ..write('mediaItemId: $mediaItemId, ')
          ..write('isWatched: $isWatched, ')
          ..write('watchedAt: $watchedAt, ')
          ..write('tags: $tags, ')
          ..write('personalNote: $personalNote, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    mediaItemId,
    isWatched,
    watchedAt,
    tags,
    personalNote,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProgressRow &&
          other.mediaItemId == this.mediaItemId &&
          other.isWatched == this.isWatched &&
          other.watchedAt == this.watchedAt &&
          other.tags == this.tags &&
          other.personalNote == this.personalNote &&
          other.updatedAt == this.updatedAt);
}

class UserProgressEntriesCompanion extends UpdateCompanion<UserProgressRow> {
  final Value<String> mediaItemId;
  final Value<bool> isWatched;
  final Value<DateTime?> watchedAt;
  final Value<String> tags;
  final Value<String> personalNote;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserProgressEntriesCompanion({
    this.mediaItemId = const Value.absent(),
    this.isWatched = const Value.absent(),
    this.watchedAt = const Value.absent(),
    this.tags = const Value.absent(),
    this.personalNote = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProgressEntriesCompanion.insert({
    required String mediaItemId,
    this.isWatched = const Value.absent(),
    this.watchedAt = const Value.absent(),
    this.tags = const Value.absent(),
    this.personalNote = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : mediaItemId = Value(mediaItemId),
       updatedAt = Value(updatedAt);
  static Insertable<UserProgressRow> custom({
    Expression<String>? mediaItemId,
    Expression<bool>? isWatched,
    Expression<DateTime>? watchedAt,
    Expression<String>? tags,
    Expression<String>? personalNote,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (mediaItemId != null) 'media_item_id': mediaItemId,
      if (isWatched != null) 'is_watched': isWatched,
      if (watchedAt != null) 'watched_at': watchedAt,
      if (tags != null) 'tags': tags,
      if (personalNote != null) 'personal_note': personalNote,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProgressEntriesCompanion copyWith({
    Value<String>? mediaItemId,
    Value<bool>? isWatched,
    Value<DateTime?>? watchedAt,
    Value<String>? tags,
    Value<String>? personalNote,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserProgressEntriesCompanion(
      mediaItemId: mediaItemId ?? this.mediaItemId,
      isWatched: isWatched ?? this.isWatched,
      watchedAt: watchedAt ?? this.watchedAt,
      tags: tags ?? this.tags,
      personalNote: personalNote ?? this.personalNote,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (mediaItemId.present) {
      map['media_item_id'] = Variable<String>(mediaItemId.value);
    }
    if (isWatched.present) {
      map['is_watched'] = Variable<bool>(isWatched.value);
    }
    if (watchedAt.present) {
      map['watched_at'] = Variable<DateTime>(watchedAt.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (personalNote.present) {
      map['personal_note'] = Variable<String>(personalNote.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProgressEntriesCompanion(')
          ..write('mediaItemId: $mediaItemId, ')
          ..write('isWatched: $isWatched, ')
          ..write('watchedAt: $watchedAt, ')
          ..write('tags: $tags, ')
          ..write('personalNote: $personalNote, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UniversesTable universes = $UniversesTable(this);
  late final $MediaItemsTable mediaItems = $MediaItemsTable(this);
  late final $UserProgressEntriesTable userProgressEntries =
      $UserProgressEntriesTable(this);
  late final Index idxMediaItemsUniverse = Index(
    'idx_media_items_universe',
    'CREATE INDEX idx_media_items_universe ON media_items (universe_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    universes,
    mediaItems,
    userProgressEntries,
    idxMediaItemsUniverse,
  ];
}

typedef $$UniversesTableCreateCompanionBuilder = UniversesCompanion Function({
  required String id,
  required String name,
  Value<String> description,
  Value<String> accentColorHex,
  Value<String?> coverUrl,
  Value<int> rowid,
});
typedef $$UniversesTableUpdateCompanionBuilder = UniversesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> description,
  Value<String> accentColorHex,
  Value<String?> coverUrl,
  Value<int> rowid,
});

final class $$UniversesTableReferences
    extends BaseReferences<_$AppDatabase, $UniversesTable, UniverseRow> {
  $$UniversesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MediaItemsTable, List<MediaItemRow>>
  _mediaItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaItems,
    aliasName: 'universes__id__media_items__universe_id',
  );

  $$MediaItemsTableProcessedTableManager get mediaItemsRefs {
    final manager = $$MediaItemsTableTableManager(
      $_db,
      $_db.mediaItems,
    ).filter((f) => f.universeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mediaItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UniversesTableFilterComposer
    extends Composer<_$AppDatabase, $UniversesTable> {
  $$UniversesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accentColorHex => $composableBuilder(
    column: $table.accentColorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mediaItemsRefs(
    Expression<bool> Function($$MediaItemsTableFilterComposer f) f,
  ) {
    final $$MediaItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaItems,
      getReferencedColumn: (t) => t.universeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaItemsTableFilterComposer(
            $db: $db,
            $table: $db.mediaItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UniversesTableOrderingComposer
    extends Composer<_$AppDatabase, $UniversesTable> {
  $$UniversesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accentColorHex => $composableBuilder(
    column: $table.accentColorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UniversesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UniversesTable> {
  $$UniversesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accentColorHex => $composableBuilder(
    column: $table.accentColorHex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coverUrl =>
      $composableBuilder(column: $table.coverUrl, builder: (column) => column);

  Expression<T> mediaItemsRefs<T extends Object>(
    Expression<T> Function($$MediaItemsTableAnnotationComposer a) f,
  ) {
    final $$MediaItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaItems,
      getReferencedColumn: (t) => t.universeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UniversesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UniversesTable,
          UniverseRow,
          $$UniversesTableFilterComposer,
          $$UniversesTableOrderingComposer,
          $$UniversesTableAnnotationComposer,
          $$UniversesTableCreateCompanionBuilder,
          $$UniversesTableUpdateCompanionBuilder,
          (UniverseRow, $$UniversesTableReferences),
          UniverseRow,
          PrefetchHooks Function({bool mediaItemsRefs})
        > {
  $$UniversesTableTableManager(_$AppDatabase db, $UniversesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UniversesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UniversesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UniversesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> accentColorHex = const Value.absent(),
                Value<String?> coverUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UniversesCompanion(
                id: id,
                name: name,
                description: description,
                accentColorHex: accentColorHex,
                coverUrl: coverUrl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> description = const Value.absent(),
                Value<String> accentColorHex = const Value.absent(),
                Value<String?> coverUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UniversesCompanion.insert(
                id: id,
                name: name,
                description: description,
                accentColorHex: accentColorHex,
                coverUrl: coverUrl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UniversesTable, UniverseRow>(table),
                  $$UniversesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mediaItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (mediaItemsRefs) db.mediaItems],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (mediaItemsRefs)
                    await $_getPrefetchedDataByColumns<
                      UniverseRow,
                      $UniversesTable,
                      MediaItemRow,
                      $MediaItemsTable
                    >(
                      currentTable: table,
                      referencedTable: $$UniversesTableReferences
                          ._mediaItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$UniversesTableReferences(
                            db,
                            table,
                            p0,
                          ).mediaItemsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'universe_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$UniversesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UniversesTable,
      UniverseRow,
      $$UniversesTableFilterComposer,
      $$UniversesTableOrderingComposer,
      $$UniversesTableAnnotationComposer,
      $$UniversesTableCreateCompanionBuilder,
      $$UniversesTableUpdateCompanionBuilder,
      (UniverseRow, $$UniversesTableReferences),
      UniverseRow,
      PrefetchHooks Function({bool mediaItemsRefs})
    >;
typedef $$MediaItemsTableCreateCompanionBuilder = MediaItemsCompanion Function({
  required String id,
  required String universeId,
  required String title,
  required String type,
  required DateTime releaseDate,
  required int storyOrder,
  Value<String> synopsis,
  Value<int?> runtimeMinutes,
  Value<int?> seasons,
  Value<String?> posterUrl,
  Value<int> rowid,
});
typedef $$MediaItemsTableUpdateCompanionBuilder = MediaItemsCompanion Function({
  Value<String> id,
  Value<String> universeId,
  Value<String> title,
  Value<String> type,
  Value<DateTime> releaseDate,
  Value<int> storyOrder,
  Value<String> synopsis,
  Value<int?> runtimeMinutes,
  Value<int?> seasons,
  Value<String?> posterUrl,
  Value<int> rowid,
});

final class $$MediaItemsTableReferences
    extends BaseReferences<_$AppDatabase, $MediaItemsTable, MediaItemRow> {
  $$MediaItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UniversesTable _universeIdTable(_$AppDatabase db) =>
      db.universes.createAlias('media_items__universe_id__universes__id');

  $$UniversesTableProcessedTableManager get universeId {
    final $_column = $_itemColumn<String>('universe_id')!;

    final manager = $$UniversesTableTableManager(
      $_db,
      $_db.universes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_universeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$UserProgressEntriesTable, List<UserProgressRow>>
  _userProgressEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.userProgressEntries,
        aliasName: 'media_items__id__user_progress__media_item_id',
      );

  $$UserProgressEntriesTableProcessedTableManager get userProgressEntriesRefs {
    final manager = $$UserProgressEntriesTableTableManager(
      $_db,
      $_db.userProgressEntries,
    ).filter((f) => f.mediaItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _userProgressEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MediaItemsTableFilterComposer
    extends Composer<_$AppDatabase, $MediaItemsTable> {
  $$MediaItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get releaseDate => $composableBuilder(
    column: $table.releaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get storyOrder => $composableBuilder(
    column: $table.storyOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get synopsis => $composableBuilder(
    column: $table.synopsis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get runtimeMinutes => $composableBuilder(
    column: $table.runtimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seasons => $composableBuilder(
    column: $table.seasons,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get posterUrl => $composableBuilder(
    column: $table.posterUrl,
    builder: (column) => ColumnFilters(column),
  );

  $$UniversesTableFilterComposer get universeId {
    final $$UniversesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.universeId,
      referencedTable: $db.universes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UniversesTableFilterComposer(
            $db: $db,
            $table: $db.universes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> userProgressEntriesRefs(
    Expression<bool> Function($$UserProgressEntriesTableFilterComposer f) f,
  ) {
    final $$UserProgressEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userProgressEntries,
      getReferencedColumn: (t) => t.mediaItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserProgressEntriesTableFilterComposer(
            $db: $db,
            $table: $db.userProgressEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MediaItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaItemsTable> {
  $$MediaItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get releaseDate => $composableBuilder(
    column: $table.releaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get storyOrder => $composableBuilder(
    column: $table.storyOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get synopsis => $composableBuilder(
    column: $table.synopsis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get runtimeMinutes => $composableBuilder(
    column: $table.runtimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seasons => $composableBuilder(
    column: $table.seasons,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get posterUrl => $composableBuilder(
    column: $table.posterUrl,
    builder: (column) => ColumnOrderings(column),
  );

  $$UniversesTableOrderingComposer get universeId {
    final $$UniversesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.universeId,
      referencedTable: $db.universes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UniversesTableOrderingComposer(
            $db: $db,
            $table: $db.universes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaItemsTable> {
  $$MediaItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get releaseDate => $composableBuilder(
    column: $table.releaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get storyOrder => $composableBuilder(
    column: $table.storyOrder,
    builder: (column) => column,
  );

  GeneratedColumn<String> get synopsis =>
      $composableBuilder(column: $table.synopsis, builder: (column) => column);

  GeneratedColumn<int> get runtimeMinutes => $composableBuilder(
    column: $table.runtimeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seasons =>
      $composableBuilder(column: $table.seasons, builder: (column) => column);

  GeneratedColumn<String> get posterUrl =>
      $composableBuilder(column: $table.posterUrl, builder: (column) => column);

  $$UniversesTableAnnotationComposer get universeId {
    final $$UniversesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.universeId,
      referencedTable: $db.universes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UniversesTableAnnotationComposer(
            $db: $db,
            $table: $db.universes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> userProgressEntriesRefs<T extends Object>(
    Expression<T> Function($$UserProgressEntriesTableAnnotationComposer a) f,
  ) {
    final $$UserProgressEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.userProgressEntries,
          getReferencedColumn: (t) => t.mediaItemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$UserProgressEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.userProgressEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MediaItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaItemsTable,
          MediaItemRow,
          $$MediaItemsTableFilterComposer,
          $$MediaItemsTableOrderingComposer,
          $$MediaItemsTableAnnotationComposer,
          $$MediaItemsTableCreateCompanionBuilder,
          $$MediaItemsTableUpdateCompanionBuilder,
          (MediaItemRow, $$MediaItemsTableReferences),
          MediaItemRow,
          PrefetchHooks Function({
            bool universeId,
            bool userProgressEntriesRefs,
          })
        > {
  $$MediaItemsTableTableManager(_$AppDatabase db, $MediaItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> universeId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> releaseDate = const Value.absent(),
                Value<int> storyOrder = const Value.absent(),
                Value<String> synopsis = const Value.absent(),
                Value<int?> runtimeMinutes = const Value.absent(),
                Value<int?> seasons = const Value.absent(),
                Value<String?> posterUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaItemsCompanion(
                id: id,
                universeId: universeId,
                title: title,
                type: type,
                releaseDate: releaseDate,
                storyOrder: storyOrder,
                synopsis: synopsis,
                runtimeMinutes: runtimeMinutes,
                seasons: seasons,
                posterUrl: posterUrl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String universeId,
                required String title,
                required String type,
                required DateTime releaseDate,
                required int storyOrder,
                Value<String> synopsis = const Value.absent(),
                Value<int?> runtimeMinutes = const Value.absent(),
                Value<int?> seasons = const Value.absent(),
                Value<String?> posterUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaItemsCompanion.insert(
                id: id,
                universeId: universeId,
                title: title,
                type: type,
                releaseDate: releaseDate,
                storyOrder: storyOrder,
                synopsis: synopsis,
                runtimeMinutes: runtimeMinutes,
                seasons: seasons,
                posterUrl: posterUrl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaItemsTable, MediaItemRow>(table),
                  $$MediaItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({universeId = false, userProgressEntriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (userProgressEntriesRefs) db.userProgressEntries,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (universeId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.universeId,
                            referencedTable: $$MediaItemsTableReferences
                                ._universeIdTable(db),
                            referencedColumn: $$MediaItemsTableReferences
                                ._universeIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (userProgressEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          MediaItemRow,
                          $MediaItemsTable,
                          UserProgressRow,
                          $UserProgressEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MediaItemsTableReferences
                              ._userProgressEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MediaItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).userProgressEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'media_item_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MediaItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaItemsTable,
      MediaItemRow,
      $$MediaItemsTableFilterComposer,
      $$MediaItemsTableOrderingComposer,
      $$MediaItemsTableAnnotationComposer,
      $$MediaItemsTableCreateCompanionBuilder,
      $$MediaItemsTableUpdateCompanionBuilder,
      (MediaItemRow, $$MediaItemsTableReferences),
      MediaItemRow,
      PrefetchHooks Function({bool universeId, bool userProgressEntriesRefs})
    >;
typedef $$UserProgressEntriesTableCreateCompanionBuilder =
    UserProgressEntriesCompanion Function({
      required String mediaItemId,
      Value<bool> isWatched,
      Value<DateTime?> watchedAt,
      Value<String> tags,
      Value<String> personalNote,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserProgressEntriesTableUpdateCompanionBuilder =
    UserProgressEntriesCompanion Function({
      Value<String> mediaItemId,
      Value<bool> isWatched,
      Value<DateTime?> watchedAt,
      Value<String> tags,
      Value<String> personalNote,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$UserProgressEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $UserProgressEntriesTable,
          UserProgressRow
        > {
  $$UserProgressEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MediaItemsTable _mediaItemIdTable(_$AppDatabase db) => db.mediaItems
      .createAlias('user_progress__media_item_id__media_items__id');

  $$MediaItemsTableProcessedTableManager get mediaItemId {
    final $_column = $_itemColumn<String>('media_item_id')!;

    final manager = $$MediaItemsTableTableManager(
      $_db,
      $_db.mediaItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mediaItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UserProgressEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProgressEntriesTable> {
  $$UserProgressEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isWatched => $composableBuilder(
    column: $table.isWatched,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get watchedAt => $composableBuilder(
    column: $table.watchedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personalNote => $composableBuilder(
    column: $table.personalNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$MediaItemsTableFilterComposer get mediaItemId {
    final $$MediaItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mediaItemId,
      referencedTable: $db.mediaItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaItemsTableFilterComposer(
            $db: $db,
            $table: $db.mediaItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserProgressEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProgressEntriesTable> {
  $$UserProgressEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isWatched => $composableBuilder(
    column: $table.isWatched,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get watchedAt => $composableBuilder(
    column: $table.watchedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personalNote => $composableBuilder(
    column: $table.personalNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$MediaItemsTableOrderingComposer get mediaItemId {
    final $$MediaItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mediaItemId,
      referencedTable: $db.mediaItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaItemsTableOrderingComposer(
            $db: $db,
            $table: $db.mediaItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserProgressEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProgressEntriesTable> {
  $$UserProgressEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isWatched =>
      $composableBuilder(column: $table.isWatched, builder: (column) => column);

  GeneratedColumn<DateTime> get watchedAt =>
      $composableBuilder(column: $table.watchedAt, builder: (column) => column);

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<String> get personalNote => $composableBuilder(
    column: $table.personalNote,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$MediaItemsTableAnnotationComposer get mediaItemId {
    final $$MediaItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mediaItemId,
      referencedTable: $db.mediaItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserProgressEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProgressEntriesTable,
          UserProgressRow,
          $$UserProgressEntriesTableFilterComposer,
          $$UserProgressEntriesTableOrderingComposer,
          $$UserProgressEntriesTableAnnotationComposer,
          $$UserProgressEntriesTableCreateCompanionBuilder,
          $$UserProgressEntriesTableUpdateCompanionBuilder,
          (UserProgressRow, $$UserProgressEntriesTableReferences),
          UserProgressRow,
          PrefetchHooks Function({bool mediaItemId})
        > {
  $$UserProgressEntriesTableTableManager(
    _$AppDatabase db,
    $UserProgressEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProgressEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProgressEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$UserProgressEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> mediaItemId = const Value.absent(),
                Value<bool> isWatched = const Value.absent(),
                Value<DateTime?> watchedAt = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String> personalNote = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProgressEntriesCompanion(
                mediaItemId: mediaItemId,
                isWatched: isWatched,
                watchedAt: watchedAt,
                tags: tags,
                personalNote: personalNote,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String mediaItemId,
                Value<bool> isWatched = const Value.absent(),
                Value<DateTime?> watchedAt = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String> personalNote = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserProgressEntriesCompanion.insert(
                mediaItemId: mediaItemId,
                isWatched: isWatched,
                watchedAt: watchedAt,
                tags: tags,
                personalNote: personalNote,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProgressEntriesTable, UserProgressRow>(
                    table,
                  ),
                  $$UserProgressEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mediaItemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (mediaItemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mediaItemId,
                        referencedTable: $$UserProgressEntriesTableReferences
                            ._mediaItemIdTable(db),
                        referencedColumn: $$UserProgressEntriesTableReferences
                            ._mediaItemIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$UserProgressEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProgressEntriesTable,
      UserProgressRow,
      $$UserProgressEntriesTableFilterComposer,
      $$UserProgressEntriesTableOrderingComposer,
      $$UserProgressEntriesTableAnnotationComposer,
      $$UserProgressEntriesTableCreateCompanionBuilder,
      $$UserProgressEntriesTableUpdateCompanionBuilder,
      (UserProgressRow, $$UserProgressEntriesTableReferences),
      UserProgressRow,
      PrefetchHooks Function({bool mediaItemId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UniversesTableTableManager get universes =>
      $$UniversesTableTableManager(_db, _db.universes);
  $$MediaItemsTableTableManager get mediaItems =>
      $$MediaItemsTableTableManager(_db, _db.mediaItems);
  $$UserProgressEntriesTableTableManager get userProgressEntries =>
      $$UserProgressEntriesTableTableManager(_db, _db.userProgressEntries);
}
