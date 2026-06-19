// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TransactionsTableTable extends TransactionsTable
    with TableInfo<$TransactionsTableTable, TransactionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    note,
    amount,
    date,
    category,
    type,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransactionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransactionsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
    );
  }

  @override
  $TransactionsTableTable createAlias(String alias) {
    return $TransactionsTableTable(attachedDatabase, alias);
  }
}

class TransactionsTableData extends DataClass
    implements Insertable<TransactionsTableData> {
  final int id;
  final String note;
  final double amount;
  final DateTime date;
  final String category;
  final String type;
  const TransactionsTableData({
    required this.id,
    required this.note,
    required this.amount,
    required this.date,
    required this.category,
    required this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['note'] = Variable<String>(note);
    map['amount'] = Variable<double>(amount);
    map['date'] = Variable<DateTime>(date);
    map['category'] = Variable<String>(category);
    map['type'] = Variable<String>(type);
    return map;
  }

  TransactionsTableCompanion toCompanion(bool nullToAbsent) {
    return TransactionsTableCompanion(
      id: Value(id),
      note: Value(note),
      amount: Value(amount),
      date: Value(date),
      category: Value(category),
      type: Value(type),
    );
  }

  factory TransactionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionsTableData(
      id: serializer.fromJson<int>(json['id']),
      note: serializer.fromJson<String>(json['note']),
      amount: serializer.fromJson<double>(json['amount']),
      date: serializer.fromJson<DateTime>(json['date']),
      category: serializer.fromJson<String>(json['category']),
      type: serializer.fromJson<String>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'note': serializer.toJson<String>(note),
      'amount': serializer.toJson<double>(amount),
      'date': serializer.toJson<DateTime>(date),
      'category': serializer.toJson<String>(category),
      'type': serializer.toJson<String>(type),
    };
  }

  TransactionsTableData copyWith({
    int? id,
    String? note,
    double? amount,
    DateTime? date,
    String? category,
    String? type,
  }) => TransactionsTableData(
    id: id ?? this.id,
    note: note ?? this.note,
    amount: amount ?? this.amount,
    date: date ?? this.date,
    category: category ?? this.category,
    type: type ?? this.type,
  );
  TransactionsTableData copyWithCompanion(TransactionsTableCompanion data) {
    return TransactionsTableData(
      id: data.id.present ? data.id.value : this.id,
      note: data.note.present ? data.note.value : this.note,
      amount: data.amount.present ? data.amount.value : this.amount,
      date: data.date.present ? data.date.value : this.date,
      category: data.category.present ? data.category.value : this.category,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsTableData(')
          ..write('id: $id, ')
          ..write('note: $note, ')
          ..write('amount: $amount, ')
          ..write('date: $date, ')
          ..write('category: $category, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, note, amount, date, category, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionsTableData &&
          other.id == this.id &&
          other.note == this.note &&
          other.amount == this.amount &&
          other.date == this.date &&
          other.category == this.category &&
          other.type == this.type);
}

class TransactionsTableCompanion
    extends UpdateCompanion<TransactionsTableData> {
  final Value<int> id;
  final Value<String> note;
  final Value<double> amount;
  final Value<DateTime> date;
  final Value<String> category;
  final Value<String> type;
  const TransactionsTableCompanion({
    this.id = const Value.absent(),
    this.note = const Value.absent(),
    this.amount = const Value.absent(),
    this.date = const Value.absent(),
    this.category = const Value.absent(),
    this.type = const Value.absent(),
  });
  TransactionsTableCompanion.insert({
    this.id = const Value.absent(),
    required String note,
    required double amount,
    required DateTime date,
    required String category,
    required String type,
  }) : note = Value(note),
       amount = Value(amount),
       date = Value(date),
       category = Value(category),
       type = Value(type);
  static Insertable<TransactionsTableData> custom({
    Expression<int>? id,
    Expression<String>? note,
    Expression<double>? amount,
    Expression<DateTime>? date,
    Expression<String>? category,
    Expression<String>? type,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (note != null) 'note': note,
      if (amount != null) 'amount': amount,
      if (date != null) 'date': date,
      if (category != null) 'category': category,
      if (type != null) 'type': type,
    });
  }

  TransactionsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? note,
    Value<double>? amount,
    Value<DateTime>? date,
    Value<String>? category,
    Value<String>? type,
  }) {
    return TransactionsTableCompanion(
      id: id ?? this.id,
      note: note ?? this.note,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      type: type ?? this.type,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsTableCompanion(')
          ..write('id: $id, ')
          ..write('note: $note, ')
          ..write('amount: $amount, ')
          ..write('date: $date, ')
          ..write('category: $category, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }
}

class $IncomeSourcesTableTable extends IncomeSourcesTable
    with TableInfo<$IncomeSourcesTableTable, IncomeSourcesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IncomeSourcesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dayOfMonthMeta = const VerificationMeta(
    'dayOfMonth',
  );
  @override
  late final GeneratedColumn<int> dayOfMonth = GeneratedColumn<int>(
    'day_of_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isRecurringMeta = const VerificationMeta(
    'isRecurring',
  );
  @override
  late final GeneratedColumn<bool> isRecurring = GeneratedColumn<bool>(
    'is_recurring',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_recurring" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    amount,
    type,
    tag,
    dayOfMonth,
    isRecurring,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'income_sources_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<IncomeSourcesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    }
    if (data.containsKey('day_of_month')) {
      context.handle(
        _dayOfMonthMeta,
        dayOfMonth.isAcceptableOrUnknown(
          data['day_of_month']!,
          _dayOfMonthMeta,
        ),
      );
    }
    if (data.containsKey('is_recurring')) {
      context.handle(
        _isRecurringMeta,
        isRecurring.isAcceptableOrUnknown(
          data['is_recurring']!,
          _isRecurringMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IncomeSourcesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IncomeSourcesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      ),
      dayOfMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_of_month'],
      ),
      isRecurring: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_recurring'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $IncomeSourcesTableTable createAlias(String alias) {
    return $IncomeSourcesTableTable(attachedDatabase, alias);
  }
}

class IncomeSourcesTableData extends DataClass
    implements Insertable<IncomeSourcesTableData> {
  final int id;
  final String name;
  final double amount;
  final String type;
  final String? tag;
  final int? dayOfMonth;
  final bool isRecurring;
  final DateTime createdAt;
  const IncomeSourcesTableData({
    required this.id,
    required this.name,
    required this.amount,
    required this.type,
    this.tag,
    this.dayOfMonth,
    required this.isRecurring,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['amount'] = Variable<double>(amount);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || tag != null) {
      map['tag'] = Variable<String>(tag);
    }
    if (!nullToAbsent || dayOfMonth != null) {
      map['day_of_month'] = Variable<int>(dayOfMonth);
    }
    map['is_recurring'] = Variable<bool>(isRecurring);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  IncomeSourcesTableCompanion toCompanion(bool nullToAbsent) {
    return IncomeSourcesTableCompanion(
      id: Value(id),
      name: Value(name),
      amount: Value(amount),
      type: Value(type),
      tag: tag == null && nullToAbsent ? const Value.absent() : Value(tag),
      dayOfMonth: dayOfMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(dayOfMonth),
      isRecurring: Value(isRecurring),
      createdAt: Value(createdAt),
    );
  }

  factory IncomeSourcesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IncomeSourcesTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double>(json['amount']),
      type: serializer.fromJson<String>(json['type']),
      tag: serializer.fromJson<String?>(json['tag']),
      dayOfMonth: serializer.fromJson<int?>(json['dayOfMonth']),
      isRecurring: serializer.fromJson<bool>(json['isRecurring']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double>(amount),
      'type': serializer.toJson<String>(type),
      'tag': serializer.toJson<String?>(tag),
      'dayOfMonth': serializer.toJson<int?>(dayOfMonth),
      'isRecurring': serializer.toJson<bool>(isRecurring),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  IncomeSourcesTableData copyWith({
    int? id,
    String? name,
    double? amount,
    String? type,
    Value<String?> tag = const Value.absent(),
    Value<int?> dayOfMonth = const Value.absent(),
    bool? isRecurring,
    DateTime? createdAt,
  }) => IncomeSourcesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    amount: amount ?? this.amount,
    type: type ?? this.type,
    tag: tag.present ? tag.value : this.tag,
    dayOfMonth: dayOfMonth.present ? dayOfMonth.value : this.dayOfMonth,
    isRecurring: isRecurring ?? this.isRecurring,
    createdAt: createdAt ?? this.createdAt,
  );
  IncomeSourcesTableData copyWithCompanion(IncomeSourcesTableCompanion data) {
    return IncomeSourcesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      type: data.type.present ? data.type.value : this.type,
      tag: data.tag.present ? data.tag.value : this.tag,
      dayOfMonth: data.dayOfMonth.present
          ? data.dayOfMonth.value
          : this.dayOfMonth,
      isRecurring: data.isRecurring.present
          ? data.isRecurring.value
          : this.isRecurring,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IncomeSourcesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('type: $type, ')
          ..write('tag: $tag, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('isRecurring: $isRecurring, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    amount,
    type,
    tag,
    dayOfMonth,
    isRecurring,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncomeSourcesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.type == this.type &&
          other.tag == this.tag &&
          other.dayOfMonth == this.dayOfMonth &&
          other.isRecurring == this.isRecurring &&
          other.createdAt == this.createdAt);
}

class IncomeSourcesTableCompanion
    extends UpdateCompanion<IncomeSourcesTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> amount;
  final Value<String> type;
  final Value<String?> tag;
  final Value<int?> dayOfMonth;
  final Value<bool> isRecurring;
  final Value<DateTime> createdAt;
  const IncomeSourcesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.type = const Value.absent(),
    this.tag = const Value.absent(),
    this.dayOfMonth = const Value.absent(),
    this.isRecurring = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  IncomeSourcesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double amount,
    required String type,
    this.tag = const Value.absent(),
    this.dayOfMonth = const Value.absent(),
    this.isRecurring = const Value.absent(),
    required DateTime createdAt,
  }) : name = Value(name),
       amount = Value(amount),
       type = Value(type),
       createdAt = Value(createdAt);
  static Insertable<IncomeSourcesTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? type,
    Expression<String>? tag,
    Expression<int>? dayOfMonth,
    Expression<bool>? isRecurring,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (type != null) 'type': type,
      if (tag != null) 'tag': tag,
      if (dayOfMonth != null) 'day_of_month': dayOfMonth,
      if (isRecurring != null) 'is_recurring': isRecurring,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  IncomeSourcesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? amount,
    Value<String>? type,
    Value<String?>? tag,
    Value<int?>? dayOfMonth,
    Value<bool>? isRecurring,
    Value<DateTime>? createdAt,
  }) {
    return IncomeSourcesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      tag: tag ?? this.tag,
      dayOfMonth: dayOfMonth ?? this.dayOfMonth,
      isRecurring: isRecurring ?? this.isRecurring,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (dayOfMonth.present) {
      map['day_of_month'] = Variable<int>(dayOfMonth.value);
    }
    if (isRecurring.present) {
      map['is_recurring'] = Variable<bool>(isRecurring.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IncomeSourcesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('type: $type, ')
          ..write('tag: $tag, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('isRecurring: $isRecurring, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $DebtsTableTable extends DebtsTable
    with TableInfo<$DebtsTableTable, DebtsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DebtsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
    'total_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remainingAmountMeta = const VerificationMeta(
    'remainingAmount',
  );
  @override
  late final GeneratedColumn<double> remainingAmount = GeneratedColumn<double>(
    'remaining_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthlyPaymentMeta = const VerificationMeta(
    'monthlyPayment',
  );
  @override
  late final GeneratedColumn<double> monthlyPayment = GeneratedColumn<double>(
    'monthly_payment',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalInstallmentsMeta = const VerificationMeta(
    'totalInstallments',
  );
  @override
  late final GeneratedColumn<int> totalInstallments = GeneratedColumn<int>(
    'total_installments',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidInstallmentsMeta = const VerificationMeta(
    'paidInstallments',
  );
  @override
  late final GeneratedColumn<int> paidInstallments = GeneratedColumn<int>(
    'paid_installments',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _interestRateMeta = const VerificationMeta(
    'interestRate',
  );
  @override
  late final GeneratedColumn<double> interestRate = GeneratedColumn<double>(
    'interest_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _dueDayOfMonthMeta = const VerificationMeta(
    'dueDayOfMonth',
  );
  @override
  late final GeneratedColumn<int> dueDayOfMonth = GeneratedColumn<int>(
    'due_day_of_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snoozedNotificationMeta =
      const VerificationMeta('snoozedNotification');
  @override
  late final GeneratedColumn<bool> snoozedNotification = GeneratedColumn<bool>(
    'snoozed_notification',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("snoozed_notification" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    totalAmount,
    remainingAmount,
    monthlyPayment,
    totalInstallments,
    paidInstallments,
    interestRate,
    dueDayOfMonth,
    status,
    startDate,
    endDate,
    snoozedNotification,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'debts_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<DebtsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('remaining_amount')) {
      context.handle(
        _remainingAmountMeta,
        remainingAmount.isAcceptableOrUnknown(
          data['remaining_amount']!,
          _remainingAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remainingAmountMeta);
    }
    if (data.containsKey('monthly_payment')) {
      context.handle(
        _monthlyPaymentMeta,
        monthlyPayment.isAcceptableOrUnknown(
          data['monthly_payment']!,
          _monthlyPaymentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyPaymentMeta);
    }
    if (data.containsKey('total_installments')) {
      context.handle(
        _totalInstallmentsMeta,
        totalInstallments.isAcceptableOrUnknown(
          data['total_installments']!,
          _totalInstallmentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalInstallmentsMeta);
    }
    if (data.containsKey('paid_installments')) {
      context.handle(
        _paidInstallmentsMeta,
        paidInstallments.isAcceptableOrUnknown(
          data['paid_installments']!,
          _paidInstallmentsMeta,
        ),
      );
    }
    if (data.containsKey('interest_rate')) {
      context.handle(
        _interestRateMeta,
        interestRate.isAcceptableOrUnknown(
          data['interest_rate']!,
          _interestRateMeta,
        ),
      );
    }
    if (data.containsKey('due_day_of_month')) {
      context.handle(
        _dueDayOfMonthMeta,
        dueDayOfMonth.isAcceptableOrUnknown(
          data['due_day_of_month']!,
          _dueDayOfMonthMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dueDayOfMonthMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('snoozed_notification')) {
      context.handle(
        _snoozedNotificationMeta,
        snoozedNotification.isAcceptableOrUnknown(
          data['snoozed_notification']!,
          _snoozedNotificationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DebtsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DebtsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_amount'],
      )!,
      remainingAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}remaining_amount'],
      )!,
      monthlyPayment: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_payment'],
      )!,
      totalInstallments: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_installments'],
      )!,
      paidInstallments: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_installments'],
      )!,
      interestRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}interest_rate'],
      )!,
      dueDayOfMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_day_of_month'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      snoozedNotification: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}snoozed_notification'],
      )!,
    );
  }

  @override
  $DebtsTableTable createAlias(String alias) {
    return $DebtsTableTable(attachedDatabase, alias);
  }
}

class DebtsTableData extends DataClass implements Insertable<DebtsTableData> {
  final int id;
  final String name;
  final double totalAmount;
  final double remainingAmount;
  final double monthlyPayment;
  final int totalInstallments;
  final int paidInstallments;
  final double interestRate;
  final int dueDayOfMonth;
  final String status;
  final DateTime startDate;
  final DateTime? endDate;
  final bool snoozedNotification;
  const DebtsTableData({
    required this.id,
    required this.name,
    required this.totalAmount,
    required this.remainingAmount,
    required this.monthlyPayment,
    required this.totalInstallments,
    required this.paidInstallments,
    required this.interestRate,
    required this.dueDayOfMonth,
    required this.status,
    required this.startDate,
    this.endDate,
    required this.snoozedNotification,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['total_amount'] = Variable<double>(totalAmount);
    map['remaining_amount'] = Variable<double>(remainingAmount);
    map['monthly_payment'] = Variable<double>(monthlyPayment);
    map['total_installments'] = Variable<int>(totalInstallments);
    map['paid_installments'] = Variable<int>(paidInstallments);
    map['interest_rate'] = Variable<double>(interestRate);
    map['due_day_of_month'] = Variable<int>(dueDayOfMonth);
    map['status'] = Variable<String>(status);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['snoozed_notification'] = Variable<bool>(snoozedNotification);
    return map;
  }

  DebtsTableCompanion toCompanion(bool nullToAbsent) {
    return DebtsTableCompanion(
      id: Value(id),
      name: Value(name),
      totalAmount: Value(totalAmount),
      remainingAmount: Value(remainingAmount),
      monthlyPayment: Value(monthlyPayment),
      totalInstallments: Value(totalInstallments),
      paidInstallments: Value(paidInstallments),
      interestRate: Value(interestRate),
      dueDayOfMonth: Value(dueDayOfMonth),
      status: Value(status),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      snoozedNotification: Value(snoozedNotification),
    );
  }

  factory DebtsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DebtsTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      remainingAmount: serializer.fromJson<double>(json['remainingAmount']),
      monthlyPayment: serializer.fromJson<double>(json['monthlyPayment']),
      totalInstallments: serializer.fromJson<int>(json['totalInstallments']),
      paidInstallments: serializer.fromJson<int>(json['paidInstallments']),
      interestRate: serializer.fromJson<double>(json['interestRate']),
      dueDayOfMonth: serializer.fromJson<int>(json['dueDayOfMonth']),
      status: serializer.fromJson<String>(json['status']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      snoozedNotification: serializer.fromJson<bool>(
        json['snoozedNotification'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'remainingAmount': serializer.toJson<double>(remainingAmount),
      'monthlyPayment': serializer.toJson<double>(monthlyPayment),
      'totalInstallments': serializer.toJson<int>(totalInstallments),
      'paidInstallments': serializer.toJson<int>(paidInstallments),
      'interestRate': serializer.toJson<double>(interestRate),
      'dueDayOfMonth': serializer.toJson<int>(dueDayOfMonth),
      'status': serializer.toJson<String>(status),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'snoozedNotification': serializer.toJson<bool>(snoozedNotification),
    };
  }

  DebtsTableData copyWith({
    int? id,
    String? name,
    double? totalAmount,
    double? remainingAmount,
    double? monthlyPayment,
    int? totalInstallments,
    int? paidInstallments,
    double? interestRate,
    int? dueDayOfMonth,
    String? status,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    bool? snoozedNotification,
  }) => DebtsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    totalAmount: totalAmount ?? this.totalAmount,
    remainingAmount: remainingAmount ?? this.remainingAmount,
    monthlyPayment: monthlyPayment ?? this.monthlyPayment,
    totalInstallments: totalInstallments ?? this.totalInstallments,
    paidInstallments: paidInstallments ?? this.paidInstallments,
    interestRate: interestRate ?? this.interestRate,
    dueDayOfMonth: dueDayOfMonth ?? this.dueDayOfMonth,
    status: status ?? this.status,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    snoozedNotification: snoozedNotification ?? this.snoozedNotification,
  );
  DebtsTableData copyWithCompanion(DebtsTableCompanion data) {
    return DebtsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
      remainingAmount: data.remainingAmount.present
          ? data.remainingAmount.value
          : this.remainingAmount,
      monthlyPayment: data.monthlyPayment.present
          ? data.monthlyPayment.value
          : this.monthlyPayment,
      totalInstallments: data.totalInstallments.present
          ? data.totalInstallments.value
          : this.totalInstallments,
      paidInstallments: data.paidInstallments.present
          ? data.paidInstallments.value
          : this.paidInstallments,
      interestRate: data.interestRate.present
          ? data.interestRate.value
          : this.interestRate,
      dueDayOfMonth: data.dueDayOfMonth.present
          ? data.dueDayOfMonth.value
          : this.dueDayOfMonth,
      status: data.status.present ? data.status.value : this.status,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      snoozedNotification: data.snoozedNotification.present
          ? data.snoozedNotification.value
          : this.snoozedNotification,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DebtsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('remainingAmount: $remainingAmount, ')
          ..write('monthlyPayment: $monthlyPayment, ')
          ..write('totalInstallments: $totalInstallments, ')
          ..write('paidInstallments: $paidInstallments, ')
          ..write('interestRate: $interestRate, ')
          ..write('dueDayOfMonth: $dueDayOfMonth, ')
          ..write('status: $status, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('snoozedNotification: $snoozedNotification')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    totalAmount,
    remainingAmount,
    monthlyPayment,
    totalInstallments,
    paidInstallments,
    interestRate,
    dueDayOfMonth,
    status,
    startDate,
    endDate,
    snoozedNotification,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DebtsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.totalAmount == this.totalAmount &&
          other.remainingAmount == this.remainingAmount &&
          other.monthlyPayment == this.monthlyPayment &&
          other.totalInstallments == this.totalInstallments &&
          other.paidInstallments == this.paidInstallments &&
          other.interestRate == this.interestRate &&
          other.dueDayOfMonth == this.dueDayOfMonth &&
          other.status == this.status &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.snoozedNotification == this.snoozedNotification);
}

class DebtsTableCompanion extends UpdateCompanion<DebtsTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> totalAmount;
  final Value<double> remainingAmount;
  final Value<double> monthlyPayment;
  final Value<int> totalInstallments;
  final Value<int> paidInstallments;
  final Value<double> interestRate;
  final Value<int> dueDayOfMonth;
  final Value<String> status;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<bool> snoozedNotification;
  const DebtsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.remainingAmount = const Value.absent(),
    this.monthlyPayment = const Value.absent(),
    this.totalInstallments = const Value.absent(),
    this.paidInstallments = const Value.absent(),
    this.interestRate = const Value.absent(),
    this.dueDayOfMonth = const Value.absent(),
    this.status = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.snoozedNotification = const Value.absent(),
  });
  DebtsTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double totalAmount,
    required double remainingAmount,
    required double monthlyPayment,
    required int totalInstallments,
    this.paidInstallments = const Value.absent(),
    this.interestRate = const Value.absent(),
    required int dueDayOfMonth,
    this.status = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.snoozedNotification = const Value.absent(),
  }) : name = Value(name),
       totalAmount = Value(totalAmount),
       remainingAmount = Value(remainingAmount),
       monthlyPayment = Value(monthlyPayment),
       totalInstallments = Value(totalInstallments),
       dueDayOfMonth = Value(dueDayOfMonth),
       startDate = Value(startDate);
  static Insertable<DebtsTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? totalAmount,
    Expression<double>? remainingAmount,
    Expression<double>? monthlyPayment,
    Expression<int>? totalInstallments,
    Expression<int>? paidInstallments,
    Expression<double>? interestRate,
    Expression<int>? dueDayOfMonth,
    Expression<String>? status,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<bool>? snoozedNotification,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (remainingAmount != null) 'remaining_amount': remainingAmount,
      if (monthlyPayment != null) 'monthly_payment': monthlyPayment,
      if (totalInstallments != null) 'total_installments': totalInstallments,
      if (paidInstallments != null) 'paid_installments': paidInstallments,
      if (interestRate != null) 'interest_rate': interestRate,
      if (dueDayOfMonth != null) 'due_day_of_month': dueDayOfMonth,
      if (status != null) 'status': status,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (snoozedNotification != null)
        'snoozed_notification': snoozedNotification,
    });
  }

  DebtsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? totalAmount,
    Value<double>? remainingAmount,
    Value<double>? monthlyPayment,
    Value<int>? totalInstallments,
    Value<int>? paidInstallments,
    Value<double>? interestRate,
    Value<int>? dueDayOfMonth,
    Value<String>? status,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<bool>? snoozedNotification,
  }) {
    return DebtsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      totalAmount: totalAmount ?? this.totalAmount,
      remainingAmount: remainingAmount ?? this.remainingAmount,
      monthlyPayment: monthlyPayment ?? this.monthlyPayment,
      totalInstallments: totalInstallments ?? this.totalInstallments,
      paidInstallments: paidInstallments ?? this.paidInstallments,
      interestRate: interestRate ?? this.interestRate,
      dueDayOfMonth: dueDayOfMonth ?? this.dueDayOfMonth,
      status: status ?? this.status,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      snoozedNotification: snoozedNotification ?? this.snoozedNotification,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (remainingAmount.present) {
      map['remaining_amount'] = Variable<double>(remainingAmount.value);
    }
    if (monthlyPayment.present) {
      map['monthly_payment'] = Variable<double>(monthlyPayment.value);
    }
    if (totalInstallments.present) {
      map['total_installments'] = Variable<int>(totalInstallments.value);
    }
    if (paidInstallments.present) {
      map['paid_installments'] = Variable<int>(paidInstallments.value);
    }
    if (interestRate.present) {
      map['interest_rate'] = Variable<double>(interestRate.value);
    }
    if (dueDayOfMonth.present) {
      map['due_day_of_month'] = Variable<int>(dueDayOfMonth.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (snoozedNotification.present) {
      map['snoozed_notification'] = Variable<bool>(snoozedNotification.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DebtsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('remainingAmount: $remainingAmount, ')
          ..write('monthlyPayment: $monthlyPayment, ')
          ..write('totalInstallments: $totalInstallments, ')
          ..write('paidInstallments: $paidInstallments, ')
          ..write('interestRate: $interestRate, ')
          ..write('dueDayOfMonth: $dueDayOfMonth, ')
          ..write('status: $status, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('snoozedNotification: $snoozedNotification')
          ..write(')'))
        .toString();
  }
}

class $InstallmentPaymentsTableTable extends InstallmentPaymentsTable
    with
        TableInfo<
          $InstallmentPaymentsTableTable,
          InstallmentPaymentsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstallmentPaymentsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _debtIdMeta = const VerificationMeta('debtId');
  @override
  late final GeneratedColumn<int> debtId = GeneratedColumn<int>(
    'debt_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES debts_table (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidDateMeta = const VerificationMeta(
    'paidDate',
  );
  @override
  late final GeneratedColumn<DateTime> paidDate = GeneratedColumn<DateTime>(
    'paid_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isExtraMeta = const VerificationMeta(
    'isExtra',
  );
  @override
  late final GeneratedColumn<bool> isExtra = GeneratedColumn<bool>(
    'is_extra',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_extra" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, debtId, amount, paidDate, isExtra];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'installment_payments_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<InstallmentPaymentsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('debt_id')) {
      context.handle(
        _debtIdMeta,
        debtId.isAcceptableOrUnknown(data['debt_id']!, _debtIdMeta),
      );
    } else if (isInserting) {
      context.missing(_debtIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('paid_date')) {
      context.handle(
        _paidDateMeta,
        paidDate.isAcceptableOrUnknown(data['paid_date']!, _paidDateMeta),
      );
    } else if (isInserting) {
      context.missing(_paidDateMeta);
    }
    if (data.containsKey('is_extra')) {
      context.handle(
        _isExtraMeta,
        isExtra.isAcceptableOrUnknown(data['is_extra']!, _isExtraMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InstallmentPaymentsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InstallmentPaymentsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      debtId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}debt_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      paidDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_date'],
      )!,
      isExtra: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_extra'],
      )!,
    );
  }

  @override
  $InstallmentPaymentsTableTable createAlias(String alias) {
    return $InstallmentPaymentsTableTable(attachedDatabase, alias);
  }
}

class InstallmentPaymentsTableData extends DataClass
    implements Insertable<InstallmentPaymentsTableData> {
  final int id;
  final int debtId;
  final double amount;
  final DateTime paidDate;
  final bool isExtra;
  const InstallmentPaymentsTableData({
    required this.id,
    required this.debtId,
    required this.amount,
    required this.paidDate,
    required this.isExtra,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['debt_id'] = Variable<int>(debtId);
    map['amount'] = Variable<double>(amount);
    map['paid_date'] = Variable<DateTime>(paidDate);
    map['is_extra'] = Variable<bool>(isExtra);
    return map;
  }

  InstallmentPaymentsTableCompanion toCompanion(bool nullToAbsent) {
    return InstallmentPaymentsTableCompanion(
      id: Value(id),
      debtId: Value(debtId),
      amount: Value(amount),
      paidDate: Value(paidDate),
      isExtra: Value(isExtra),
    );
  }

  factory InstallmentPaymentsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InstallmentPaymentsTableData(
      id: serializer.fromJson<int>(json['id']),
      debtId: serializer.fromJson<int>(json['debtId']),
      amount: serializer.fromJson<double>(json['amount']),
      paidDate: serializer.fromJson<DateTime>(json['paidDate']),
      isExtra: serializer.fromJson<bool>(json['isExtra']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'debtId': serializer.toJson<int>(debtId),
      'amount': serializer.toJson<double>(amount),
      'paidDate': serializer.toJson<DateTime>(paidDate),
      'isExtra': serializer.toJson<bool>(isExtra),
    };
  }

  InstallmentPaymentsTableData copyWith({
    int? id,
    int? debtId,
    double? amount,
    DateTime? paidDate,
    bool? isExtra,
  }) => InstallmentPaymentsTableData(
    id: id ?? this.id,
    debtId: debtId ?? this.debtId,
    amount: amount ?? this.amount,
    paidDate: paidDate ?? this.paidDate,
    isExtra: isExtra ?? this.isExtra,
  );
  InstallmentPaymentsTableData copyWithCompanion(
    InstallmentPaymentsTableCompanion data,
  ) {
    return InstallmentPaymentsTableData(
      id: data.id.present ? data.id.value : this.id,
      debtId: data.debtId.present ? data.debtId.value : this.debtId,
      amount: data.amount.present ? data.amount.value : this.amount,
      paidDate: data.paidDate.present ? data.paidDate.value : this.paidDate,
      isExtra: data.isExtra.present ? data.isExtra.value : this.isExtra,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstallmentPaymentsTableData(')
          ..write('id: $id, ')
          ..write('debtId: $debtId, ')
          ..write('amount: $amount, ')
          ..write('paidDate: $paidDate, ')
          ..write('isExtra: $isExtra')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, debtId, amount, paidDate, isExtra);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InstallmentPaymentsTableData &&
          other.id == this.id &&
          other.debtId == this.debtId &&
          other.amount == this.amount &&
          other.paidDate == this.paidDate &&
          other.isExtra == this.isExtra);
}

class InstallmentPaymentsTableCompanion
    extends UpdateCompanion<InstallmentPaymentsTableData> {
  final Value<int> id;
  final Value<int> debtId;
  final Value<double> amount;
  final Value<DateTime> paidDate;
  final Value<bool> isExtra;
  const InstallmentPaymentsTableCompanion({
    this.id = const Value.absent(),
    this.debtId = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidDate = const Value.absent(),
    this.isExtra = const Value.absent(),
  });
  InstallmentPaymentsTableCompanion.insert({
    this.id = const Value.absent(),
    required int debtId,
    required double amount,
    required DateTime paidDate,
    this.isExtra = const Value.absent(),
  }) : debtId = Value(debtId),
       amount = Value(amount),
       paidDate = Value(paidDate);
  static Insertable<InstallmentPaymentsTableData> custom({
    Expression<int>? id,
    Expression<int>? debtId,
    Expression<double>? amount,
    Expression<DateTime>? paidDate,
    Expression<bool>? isExtra,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (debtId != null) 'debt_id': debtId,
      if (amount != null) 'amount': amount,
      if (paidDate != null) 'paid_date': paidDate,
      if (isExtra != null) 'is_extra': isExtra,
    });
  }

  InstallmentPaymentsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? debtId,
    Value<double>? amount,
    Value<DateTime>? paidDate,
    Value<bool>? isExtra,
  }) {
    return InstallmentPaymentsTableCompanion(
      id: id ?? this.id,
      debtId: debtId ?? this.debtId,
      amount: amount ?? this.amount,
      paidDate: paidDate ?? this.paidDate,
      isExtra: isExtra ?? this.isExtra,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (debtId.present) {
      map['debt_id'] = Variable<int>(debtId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paidDate.present) {
      map['paid_date'] = Variable<DateTime>(paidDate.value);
    }
    if (isExtra.present) {
      map['is_extra'] = Variable<bool>(isExtra.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstallmentPaymentsTableCompanion(')
          ..write('id: $id, ')
          ..write('debtId: $debtId, ')
          ..write('amount: $amount, ')
          ..write('paidDate: $paidDate, ')
          ..write('isExtra: $isExtra')
          ..write(')'))
        .toString();
  }
}

class $MonthlyBudgetTableTable extends MonthlyBudgetTable
    with TableInfo<$MonthlyBudgetTableTable, MonthlyBudgetTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlyBudgetTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _monthlyLimitMeta = const VerificationMeta(
    'monthlyLimit',
  );
  @override
  late final GeneratedColumn<double> monthlyLimit = GeneratedColumn<double>(
    'monthly_limit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rolloverEnabledMeta = const VerificationMeta(
    'rolloverEnabled',
  );
  @override
  late final GeneratedColumn<bool> rolloverEnabled = GeneratedColumn<bool>(
    'rollover_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("rollover_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _rolloverAmountMeta = const VerificationMeta(
    'rolloverAmount',
  );
  @override
  late final GeneratedColumn<double> rolloverAmount = GeneratedColumn<double>(
    'rollover_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    monthlyLimit,
    year,
    month,
    rolloverEnabled,
    rolloverAmount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_budget_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonthlyBudgetTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('monthly_limit')) {
      context.handle(
        _monthlyLimitMeta,
        monthlyLimit.isAcceptableOrUnknown(
          data['monthly_limit']!,
          _monthlyLimitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyLimitMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('rollover_enabled')) {
      context.handle(
        _rolloverEnabledMeta,
        rolloverEnabled.isAcceptableOrUnknown(
          data['rollover_enabled']!,
          _rolloverEnabledMeta,
        ),
      );
    }
    if (data.containsKey('rollover_amount')) {
      context.handle(
        _rolloverAmountMeta,
        rolloverAmount.isAcceptableOrUnknown(
          data['rollover_amount']!,
          _rolloverAmountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MonthlyBudgetTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlyBudgetTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      monthlyLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_limit'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      rolloverEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}rollover_enabled'],
      )!,
      rolloverAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rollover_amount'],
      )!,
    );
  }

  @override
  $MonthlyBudgetTableTable createAlias(String alias) {
    return $MonthlyBudgetTableTable(attachedDatabase, alias);
  }
}

class MonthlyBudgetTableData extends DataClass
    implements Insertable<MonthlyBudgetTableData> {
  final int id;
  final double monthlyLimit;
  final int year;
  final int month;
  final bool rolloverEnabled;
  final double rolloverAmount;
  const MonthlyBudgetTableData({
    required this.id,
    required this.monthlyLimit,
    required this.year,
    required this.month,
    required this.rolloverEnabled,
    required this.rolloverAmount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['monthly_limit'] = Variable<double>(monthlyLimit);
    map['year'] = Variable<int>(year);
    map['month'] = Variable<int>(month);
    map['rollover_enabled'] = Variable<bool>(rolloverEnabled);
    map['rollover_amount'] = Variable<double>(rolloverAmount);
    return map;
  }

  MonthlyBudgetTableCompanion toCompanion(bool nullToAbsent) {
    return MonthlyBudgetTableCompanion(
      id: Value(id),
      monthlyLimit: Value(monthlyLimit),
      year: Value(year),
      month: Value(month),
      rolloverEnabled: Value(rolloverEnabled),
      rolloverAmount: Value(rolloverAmount),
    );
  }

  factory MonthlyBudgetTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlyBudgetTableData(
      id: serializer.fromJson<int>(json['id']),
      monthlyLimit: serializer.fromJson<double>(json['monthlyLimit']),
      year: serializer.fromJson<int>(json['year']),
      month: serializer.fromJson<int>(json['month']),
      rolloverEnabled: serializer.fromJson<bool>(json['rolloverEnabled']),
      rolloverAmount: serializer.fromJson<double>(json['rolloverAmount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monthlyLimit': serializer.toJson<double>(monthlyLimit),
      'year': serializer.toJson<int>(year),
      'month': serializer.toJson<int>(month),
      'rolloverEnabled': serializer.toJson<bool>(rolloverEnabled),
      'rolloverAmount': serializer.toJson<double>(rolloverAmount),
    };
  }

  MonthlyBudgetTableData copyWith({
    int? id,
    double? monthlyLimit,
    int? year,
    int? month,
    bool? rolloverEnabled,
    double? rolloverAmount,
  }) => MonthlyBudgetTableData(
    id: id ?? this.id,
    monthlyLimit: monthlyLimit ?? this.monthlyLimit,
    year: year ?? this.year,
    month: month ?? this.month,
    rolloverEnabled: rolloverEnabled ?? this.rolloverEnabled,
    rolloverAmount: rolloverAmount ?? this.rolloverAmount,
  );
  MonthlyBudgetTableData copyWithCompanion(MonthlyBudgetTableCompanion data) {
    return MonthlyBudgetTableData(
      id: data.id.present ? data.id.value : this.id,
      monthlyLimit: data.monthlyLimit.present
          ? data.monthlyLimit.value
          : this.monthlyLimit,
      year: data.year.present ? data.year.value : this.year,
      month: data.month.present ? data.month.value : this.month,
      rolloverEnabled: data.rolloverEnabled.present
          ? data.rolloverEnabled.value
          : this.rolloverEnabled,
      rolloverAmount: data.rolloverAmount.present
          ? data.rolloverAmount.value
          : this.rolloverAmount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyBudgetTableData(')
          ..write('id: $id, ')
          ..write('monthlyLimit: $monthlyLimit, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('rolloverEnabled: $rolloverEnabled, ')
          ..write('rolloverAmount: $rolloverAmount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    monthlyLimit,
    year,
    month,
    rolloverEnabled,
    rolloverAmount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlyBudgetTableData &&
          other.id == this.id &&
          other.monthlyLimit == this.monthlyLimit &&
          other.year == this.year &&
          other.month == this.month &&
          other.rolloverEnabled == this.rolloverEnabled &&
          other.rolloverAmount == this.rolloverAmount);
}

class MonthlyBudgetTableCompanion
    extends UpdateCompanion<MonthlyBudgetTableData> {
  final Value<int> id;
  final Value<double> monthlyLimit;
  final Value<int> year;
  final Value<int> month;
  final Value<bool> rolloverEnabled;
  final Value<double> rolloverAmount;
  const MonthlyBudgetTableCompanion({
    this.id = const Value.absent(),
    this.monthlyLimit = const Value.absent(),
    this.year = const Value.absent(),
    this.month = const Value.absent(),
    this.rolloverEnabled = const Value.absent(),
    this.rolloverAmount = const Value.absent(),
  });
  MonthlyBudgetTableCompanion.insert({
    this.id = const Value.absent(),
    required double monthlyLimit,
    required int year,
    required int month,
    this.rolloverEnabled = const Value.absent(),
    this.rolloverAmount = const Value.absent(),
  }) : monthlyLimit = Value(monthlyLimit),
       year = Value(year),
       month = Value(month);
  static Insertable<MonthlyBudgetTableData> custom({
    Expression<int>? id,
    Expression<double>? monthlyLimit,
    Expression<int>? year,
    Expression<int>? month,
    Expression<bool>? rolloverEnabled,
    Expression<double>? rolloverAmount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monthlyLimit != null) 'monthly_limit': monthlyLimit,
      if (year != null) 'year': year,
      if (month != null) 'month': month,
      if (rolloverEnabled != null) 'rollover_enabled': rolloverEnabled,
      if (rolloverAmount != null) 'rollover_amount': rolloverAmount,
    });
  }

  MonthlyBudgetTableCompanion copyWith({
    Value<int>? id,
    Value<double>? monthlyLimit,
    Value<int>? year,
    Value<int>? month,
    Value<bool>? rolloverEnabled,
    Value<double>? rolloverAmount,
  }) {
    return MonthlyBudgetTableCompanion(
      id: id ?? this.id,
      monthlyLimit: monthlyLimit ?? this.monthlyLimit,
      year: year ?? this.year,
      month: month ?? this.month,
      rolloverEnabled: rolloverEnabled ?? this.rolloverEnabled,
      rolloverAmount: rolloverAmount ?? this.rolloverAmount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monthlyLimit.present) {
      map['monthly_limit'] = Variable<double>(monthlyLimit.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (rolloverEnabled.present) {
      map['rollover_enabled'] = Variable<bool>(rolloverEnabled.value);
    }
    if (rolloverAmount.present) {
      map['rollover_amount'] = Variable<double>(rolloverAmount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyBudgetTableCompanion(')
          ..write('id: $id, ')
          ..write('monthlyLimit: $monthlyLimit, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('rolloverEnabled: $rolloverEnabled, ')
          ..write('rolloverAmount: $rolloverAmount')
          ..write(')'))
        .toString();
  }
}

class $CategoryBudgetTableTable extends CategoryBudgetTable
    with TableInfo<$CategoryBudgetTableTable, CategoryBudgetTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoryBudgetTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _budgetIdMeta = const VerificationMeta(
    'budgetId',
  );
  @override
  late final GeneratedColumn<int> budgetId = GeneratedColumn<int>(
    'budget_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES monthly_budget_table (id)',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _limitAmountMeta = const VerificationMeta(
    'limitAmount',
  );
  @override
  late final GeneratedColumn<double> limitAmount = GeneratedColumn<double>(
    'limit_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, budgetId, category, limitAmount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'category_budget_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryBudgetTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('budget_id')) {
      context.handle(
        _budgetIdMeta,
        budgetId.isAcceptableOrUnknown(data['budget_id']!, _budgetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_budgetIdMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('limit_amount')) {
      context.handle(
        _limitAmountMeta,
        limitAmount.isAcceptableOrUnknown(
          data['limit_amount']!,
          _limitAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_limitAmountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryBudgetTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryBudgetTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      budgetId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}budget_id'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      limitAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}limit_amount'],
      )!,
    );
  }

  @override
  $CategoryBudgetTableTable createAlias(String alias) {
    return $CategoryBudgetTableTable(attachedDatabase, alias);
  }
}

class CategoryBudgetTableData extends DataClass
    implements Insertable<CategoryBudgetTableData> {
  final int id;
  final int budgetId;
  final String category;
  final double limitAmount;
  const CategoryBudgetTableData({
    required this.id,
    required this.budgetId,
    required this.category,
    required this.limitAmount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['budget_id'] = Variable<int>(budgetId);
    map['category'] = Variable<String>(category);
    map['limit_amount'] = Variable<double>(limitAmount);
    return map;
  }

  CategoryBudgetTableCompanion toCompanion(bool nullToAbsent) {
    return CategoryBudgetTableCompanion(
      id: Value(id),
      budgetId: Value(budgetId),
      category: Value(category),
      limitAmount: Value(limitAmount),
    );
  }

  factory CategoryBudgetTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryBudgetTableData(
      id: serializer.fromJson<int>(json['id']),
      budgetId: serializer.fromJson<int>(json['budgetId']),
      category: serializer.fromJson<String>(json['category']),
      limitAmount: serializer.fromJson<double>(json['limitAmount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'budgetId': serializer.toJson<int>(budgetId),
      'category': serializer.toJson<String>(category),
      'limitAmount': serializer.toJson<double>(limitAmount),
    };
  }

  CategoryBudgetTableData copyWith({
    int? id,
    int? budgetId,
    String? category,
    double? limitAmount,
  }) => CategoryBudgetTableData(
    id: id ?? this.id,
    budgetId: budgetId ?? this.budgetId,
    category: category ?? this.category,
    limitAmount: limitAmount ?? this.limitAmount,
  );
  CategoryBudgetTableData copyWithCompanion(CategoryBudgetTableCompanion data) {
    return CategoryBudgetTableData(
      id: data.id.present ? data.id.value : this.id,
      budgetId: data.budgetId.present ? data.budgetId.value : this.budgetId,
      category: data.category.present ? data.category.value : this.category,
      limitAmount: data.limitAmount.present
          ? data.limitAmount.value
          : this.limitAmount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryBudgetTableData(')
          ..write('id: $id, ')
          ..write('budgetId: $budgetId, ')
          ..write('category: $category, ')
          ..write('limitAmount: $limitAmount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, budgetId, category, limitAmount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryBudgetTableData &&
          other.id == this.id &&
          other.budgetId == this.budgetId &&
          other.category == this.category &&
          other.limitAmount == this.limitAmount);
}

class CategoryBudgetTableCompanion
    extends UpdateCompanion<CategoryBudgetTableData> {
  final Value<int> id;
  final Value<int> budgetId;
  final Value<String> category;
  final Value<double> limitAmount;
  const CategoryBudgetTableCompanion({
    this.id = const Value.absent(),
    this.budgetId = const Value.absent(),
    this.category = const Value.absent(),
    this.limitAmount = const Value.absent(),
  });
  CategoryBudgetTableCompanion.insert({
    this.id = const Value.absent(),
    required int budgetId,
    required String category,
    required double limitAmount,
  }) : budgetId = Value(budgetId),
       category = Value(category),
       limitAmount = Value(limitAmount);
  static Insertable<CategoryBudgetTableData> custom({
    Expression<int>? id,
    Expression<int>? budgetId,
    Expression<String>? category,
    Expression<double>? limitAmount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (budgetId != null) 'budget_id': budgetId,
      if (category != null) 'category': category,
      if (limitAmount != null) 'limit_amount': limitAmount,
    });
  }

  CategoryBudgetTableCompanion copyWith({
    Value<int>? id,
    Value<int>? budgetId,
    Value<String>? category,
    Value<double>? limitAmount,
  }) {
    return CategoryBudgetTableCompanion(
      id: id ?? this.id,
      budgetId: budgetId ?? this.budgetId,
      category: category ?? this.category,
      limitAmount: limitAmount ?? this.limitAmount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (budgetId.present) {
      map['budget_id'] = Variable<int>(budgetId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (limitAmount.present) {
      map['limit_amount'] = Variable<double>(limitAmount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoryBudgetTableCompanion(')
          ..write('id: $id, ')
          ..write('budgetId: $budgetId, ')
          ..write('category: $category, ')
          ..write('limitAmount: $limitAmount')
          ..write(')'))
        .toString();
  }
}

class $GoalsTableTable extends GoalsTable
    with TableInfo<$GoalsTableTable, GoalsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetAmountMeta = const VerificationMeta(
    'targetAmount',
  );
  @override
  late final GeneratedColumn<double> targetAmount = GeneratedColumn<double>(
    'target_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentAmountMeta = const VerificationMeta(
    'currentAmount',
  );
  @override
  late final GeneratedColumn<double> currentAmount = GeneratedColumn<double>(
    'current_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthlyAllocationMeta = const VerificationMeta(
    'monthlyAllocation',
  );
  @override
  late final GeneratedColumn<double> monthlyAllocation =
      GeneratedColumn<double>(
        'monthly_allocation',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _deadlineMeta = const VerificationMeta(
    'deadline',
  );
  @override
  late final GeneratedColumn<DateTime> deadline = GeneratedColumn<DateTime>(
    'deadline',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
  static const VerificationMeta _isAutoDeductMeta = const VerificationMeta(
    'isAutoDeduct',
  );
  @override
  late final GeneratedColumn<bool> isAutoDeduct = GeneratedColumn<bool>(
    'is_auto_deduct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_auto_deduct" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    icon,
    colorHex,
    targetAmount,
    currentAmount,
    priority,
    monthlyAllocation,
    deadline,
    type,
    isAutoDeduct,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goals_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    } else if (isInserting) {
      context.missing(_colorHexMeta);
    }
    if (data.containsKey('target_amount')) {
      context.handle(
        _targetAmountMeta,
        targetAmount.isAcceptableOrUnknown(
          data['target_amount']!,
          _targetAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetAmountMeta);
    }
    if (data.containsKey('current_amount')) {
      context.handle(
        _currentAmountMeta,
        currentAmount.isAcceptableOrUnknown(
          data['current_amount']!,
          _currentAmountMeta,
        ),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('monthly_allocation')) {
      context.handle(
        _monthlyAllocationMeta,
        monthlyAllocation.isAcceptableOrUnknown(
          data['monthly_allocation']!,
          _monthlyAllocationMeta,
        ),
      );
    }
    if (data.containsKey('deadline')) {
      context.handle(
        _deadlineMeta,
        deadline.isAcceptableOrUnknown(data['deadline']!, _deadlineMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('is_auto_deduct')) {
      context.handle(
        _isAutoDeductMeta,
        isAutoDeduct.isAcceptableOrUnknown(
          data['is_auto_deduct']!,
          _isAutoDeductMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GoalsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      targetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_amount'],
      )!,
      currentAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_amount'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
      monthlyAllocation: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_allocation'],
      )!,
      deadline: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deadline'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      isAutoDeduct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_auto_deduct'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $GoalsTableTable createAlias(String alias) {
    return $GoalsTableTable(attachedDatabase, alias);
  }
}

class GoalsTableData extends DataClass implements Insertable<GoalsTableData> {
  final int id;
  final String name;
  final String icon;
  final String colorHex;
  final double targetAmount;
  final double currentAmount;
  final int priority;
  final double monthlyAllocation;
  final DateTime? deadline;
  final String type;
  final bool isAutoDeduct;
  final String status;
  final DateTime createdAt;
  const GoalsTableData({
    required this.id,
    required this.name,
    required this.icon,
    required this.colorHex,
    required this.targetAmount,
    required this.currentAmount,
    required this.priority,
    required this.monthlyAllocation,
    this.deadline,
    required this.type,
    required this.isAutoDeduct,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['icon'] = Variable<String>(icon);
    map['color_hex'] = Variable<String>(colorHex);
    map['target_amount'] = Variable<double>(targetAmount);
    map['current_amount'] = Variable<double>(currentAmount);
    map['priority'] = Variable<int>(priority);
    map['monthly_allocation'] = Variable<double>(monthlyAllocation);
    if (!nullToAbsent || deadline != null) {
      map['deadline'] = Variable<DateTime>(deadline);
    }
    map['type'] = Variable<String>(type);
    map['is_auto_deduct'] = Variable<bool>(isAutoDeduct);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  GoalsTableCompanion toCompanion(bool nullToAbsent) {
    return GoalsTableCompanion(
      id: Value(id),
      name: Value(name),
      icon: Value(icon),
      colorHex: Value(colorHex),
      targetAmount: Value(targetAmount),
      currentAmount: Value(currentAmount),
      priority: Value(priority),
      monthlyAllocation: Value(monthlyAllocation),
      deadline: deadline == null && nullToAbsent
          ? const Value.absent()
          : Value(deadline),
      type: Value(type),
      isAutoDeduct: Value(isAutoDeduct),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory GoalsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalsTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String>(json['icon']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      targetAmount: serializer.fromJson<double>(json['targetAmount']),
      currentAmount: serializer.fromJson<double>(json['currentAmount']),
      priority: serializer.fromJson<int>(json['priority']),
      monthlyAllocation: serializer.fromJson<double>(json['monthlyAllocation']),
      deadline: serializer.fromJson<DateTime?>(json['deadline']),
      type: serializer.fromJson<String>(json['type']),
      isAutoDeduct: serializer.fromJson<bool>(json['isAutoDeduct']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String>(icon),
      'colorHex': serializer.toJson<String>(colorHex),
      'targetAmount': serializer.toJson<double>(targetAmount),
      'currentAmount': serializer.toJson<double>(currentAmount),
      'priority': serializer.toJson<int>(priority),
      'monthlyAllocation': serializer.toJson<double>(monthlyAllocation),
      'deadline': serializer.toJson<DateTime?>(deadline),
      'type': serializer.toJson<String>(type),
      'isAutoDeduct': serializer.toJson<bool>(isAutoDeduct),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  GoalsTableData copyWith({
    int? id,
    String? name,
    String? icon,
    String? colorHex,
    double? targetAmount,
    double? currentAmount,
    int? priority,
    double? monthlyAllocation,
    Value<DateTime?> deadline = const Value.absent(),
    String? type,
    bool? isAutoDeduct,
    String? status,
    DateTime? createdAt,
  }) => GoalsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    icon: icon ?? this.icon,
    colorHex: colorHex ?? this.colorHex,
    targetAmount: targetAmount ?? this.targetAmount,
    currentAmount: currentAmount ?? this.currentAmount,
    priority: priority ?? this.priority,
    monthlyAllocation: monthlyAllocation ?? this.monthlyAllocation,
    deadline: deadline.present ? deadline.value : this.deadline,
    type: type ?? this.type,
    isAutoDeduct: isAutoDeduct ?? this.isAutoDeduct,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  GoalsTableData copyWithCompanion(GoalsTableCompanion data) {
    return GoalsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      targetAmount: data.targetAmount.present
          ? data.targetAmount.value
          : this.targetAmount,
      currentAmount: data.currentAmount.present
          ? data.currentAmount.value
          : this.currentAmount,
      priority: data.priority.present ? data.priority.value : this.priority,
      monthlyAllocation: data.monthlyAllocation.present
          ? data.monthlyAllocation.value
          : this.monthlyAllocation,
      deadline: data.deadline.present ? data.deadline.value : this.deadline,
      type: data.type.present ? data.type.value : this.type,
      isAutoDeduct: data.isAutoDeduct.present
          ? data.isAutoDeduct.value
          : this.isAutoDeduct,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('targetAmount: $targetAmount, ')
          ..write('currentAmount: $currentAmount, ')
          ..write('priority: $priority, ')
          ..write('monthlyAllocation: $monthlyAllocation, ')
          ..write('deadline: $deadline, ')
          ..write('type: $type, ')
          ..write('isAutoDeduct: $isAutoDeduct, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    icon,
    colorHex,
    targetAmount,
    currentAmount,
    priority,
    monthlyAllocation,
    deadline,
    type,
    isAutoDeduct,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.colorHex == this.colorHex &&
          other.targetAmount == this.targetAmount &&
          other.currentAmount == this.currentAmount &&
          other.priority == this.priority &&
          other.monthlyAllocation == this.monthlyAllocation &&
          other.deadline == this.deadline &&
          other.type == this.type &&
          other.isAutoDeduct == this.isAutoDeduct &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class GoalsTableCompanion extends UpdateCompanion<GoalsTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> icon;
  final Value<String> colorHex;
  final Value<double> targetAmount;
  final Value<double> currentAmount;
  final Value<int> priority;
  final Value<double> monthlyAllocation;
  final Value<DateTime?> deadline;
  final Value<String> type;
  final Value<bool> isAutoDeduct;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const GoalsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.targetAmount = const Value.absent(),
    this.currentAmount = const Value.absent(),
    this.priority = const Value.absent(),
    this.monthlyAllocation = const Value.absent(),
    this.deadline = const Value.absent(),
    this.type = const Value.absent(),
    this.isAutoDeduct = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  GoalsTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String icon,
    required String colorHex,
    required double targetAmount,
    this.currentAmount = const Value.absent(),
    required int priority,
    this.monthlyAllocation = const Value.absent(),
    this.deadline = const Value.absent(),
    required String type,
    this.isAutoDeduct = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime createdAt,
  }) : name = Value(name),
       icon = Value(icon),
       colorHex = Value(colorHex),
       targetAmount = Value(targetAmount),
       priority = Value(priority),
       type = Value(type),
       createdAt = Value(createdAt);
  static Insertable<GoalsTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<String>? colorHex,
    Expression<double>? targetAmount,
    Expression<double>? currentAmount,
    Expression<int>? priority,
    Expression<double>? monthlyAllocation,
    Expression<DateTime>? deadline,
    Expression<String>? type,
    Expression<bool>? isAutoDeduct,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (colorHex != null) 'color_hex': colorHex,
      if (targetAmount != null) 'target_amount': targetAmount,
      if (currentAmount != null) 'current_amount': currentAmount,
      if (priority != null) 'priority': priority,
      if (monthlyAllocation != null) 'monthly_allocation': monthlyAllocation,
      if (deadline != null) 'deadline': deadline,
      if (type != null) 'type': type,
      if (isAutoDeduct != null) 'is_auto_deduct': isAutoDeduct,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  GoalsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? icon,
    Value<String>? colorHex,
    Value<double>? targetAmount,
    Value<double>? currentAmount,
    Value<int>? priority,
    Value<double>? monthlyAllocation,
    Value<DateTime?>? deadline,
    Value<String>? type,
    Value<bool>? isAutoDeduct,
    Value<String>? status,
    Value<DateTime>? createdAt,
  }) {
    return GoalsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      priority: priority ?? this.priority,
      monthlyAllocation: monthlyAllocation ?? this.monthlyAllocation,
      deadline: deadline ?? this.deadline,
      type: type ?? this.type,
      isAutoDeduct: isAutoDeduct ?? this.isAutoDeduct,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (targetAmount.present) {
      map['target_amount'] = Variable<double>(targetAmount.value);
    }
    if (currentAmount.present) {
      map['current_amount'] = Variable<double>(currentAmount.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (monthlyAllocation.present) {
      map['monthly_allocation'] = Variable<double>(monthlyAllocation.value);
    }
    if (deadline.present) {
      map['deadline'] = Variable<DateTime>(deadline.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (isAutoDeduct.present) {
      map['is_auto_deduct'] = Variable<bool>(isAutoDeduct.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('targetAmount: $targetAmount, ')
          ..write('currentAmount: $currentAmount, ')
          ..write('priority: $priority, ')
          ..write('monthlyAllocation: $monthlyAllocation, ')
          ..write('deadline: $deadline, ')
          ..write('type: $type, ')
          ..write('isAutoDeduct: $isAutoDeduct, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $GoalContributionsTableTable extends GoalContributionsTable
    with TableInfo<$GoalContributionsTableTable, GoalContributionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalContributionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<int> goalId = GeneratedColumn<int>(
    'goal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES goals_table (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, goalId, amount, date, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goal_contributions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalContributionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_goalIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GoalContributionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalContributionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
    );
  }

  @override
  $GoalContributionsTableTable createAlias(String alias) {
    return $GoalContributionsTableTable(attachedDatabase, alias);
  }
}

class GoalContributionsTableData extends DataClass
    implements Insertable<GoalContributionsTableData> {
  final int id;
  final int goalId;
  final double amount;
  final DateTime date;
  final String source;
  const GoalContributionsTableData({
    required this.id,
    required this.goalId,
    required this.amount,
    required this.date,
    required this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['goal_id'] = Variable<int>(goalId);
    map['amount'] = Variable<double>(amount);
    map['date'] = Variable<DateTime>(date);
    map['source'] = Variable<String>(source);
    return map;
  }

  GoalContributionsTableCompanion toCompanion(bool nullToAbsent) {
    return GoalContributionsTableCompanion(
      id: Value(id),
      goalId: Value(goalId),
      amount: Value(amount),
      date: Value(date),
      source: Value(source),
    );
  }

  factory GoalContributionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalContributionsTableData(
      id: serializer.fromJson<int>(json['id']),
      goalId: serializer.fromJson<int>(json['goalId']),
      amount: serializer.fromJson<double>(json['amount']),
      date: serializer.fromJson<DateTime>(json['date']),
      source: serializer.fromJson<String>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'goalId': serializer.toJson<int>(goalId),
      'amount': serializer.toJson<double>(amount),
      'date': serializer.toJson<DateTime>(date),
      'source': serializer.toJson<String>(source),
    };
  }

  GoalContributionsTableData copyWith({
    int? id,
    int? goalId,
    double? amount,
    DateTime? date,
    String? source,
  }) => GoalContributionsTableData(
    id: id ?? this.id,
    goalId: goalId ?? this.goalId,
    amount: amount ?? this.amount,
    date: date ?? this.date,
    source: source ?? this.source,
  );
  GoalContributionsTableData copyWithCompanion(
    GoalContributionsTableCompanion data,
  ) {
    return GoalContributionsTableData(
      id: data.id.present ? data.id.value : this.id,
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      amount: data.amount.present ? data.amount.value : this.amount,
      date: data.date.present ? data.date.value : this.date,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalContributionsTableData(')
          ..write('id: $id, ')
          ..write('goalId: $goalId, ')
          ..write('amount: $amount, ')
          ..write('date: $date, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, goalId, amount, date, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalContributionsTableData &&
          other.id == this.id &&
          other.goalId == this.goalId &&
          other.amount == this.amount &&
          other.date == this.date &&
          other.source == this.source);
}

class GoalContributionsTableCompanion
    extends UpdateCompanion<GoalContributionsTableData> {
  final Value<int> id;
  final Value<int> goalId;
  final Value<double> amount;
  final Value<DateTime> date;
  final Value<String> source;
  const GoalContributionsTableCompanion({
    this.id = const Value.absent(),
    this.goalId = const Value.absent(),
    this.amount = const Value.absent(),
    this.date = const Value.absent(),
    this.source = const Value.absent(),
  });
  GoalContributionsTableCompanion.insert({
    this.id = const Value.absent(),
    required int goalId,
    required double amount,
    required DateTime date,
    required String source,
  }) : goalId = Value(goalId),
       amount = Value(amount),
       date = Value(date),
       source = Value(source);
  static Insertable<GoalContributionsTableData> custom({
    Expression<int>? id,
    Expression<int>? goalId,
    Expression<double>? amount,
    Expression<DateTime>? date,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (goalId != null) 'goal_id': goalId,
      if (amount != null) 'amount': amount,
      if (date != null) 'date': date,
      if (source != null) 'source': source,
    });
  }

  GoalContributionsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? goalId,
    Value<double>? amount,
    Value<DateTime>? date,
    Value<String>? source,
  }) {
    return GoalContributionsTableCompanion(
      id: id ?? this.id,
      goalId: goalId ?? this.goalId,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (goalId.present) {
      map['goal_id'] = Variable<int>(goalId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalContributionsTableCompanion(')
          ..write('id: $id, ')
          ..write('goalId: $goalId, ')
          ..write('amount: $amount, ')
          ..write('date: $date, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $SuppliesTableTable extends SuppliesTable
    with TableInfo<$SuppliesTableTable, SuppliesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SuppliesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recurrenceMeta = const VerificationMeta(
    'recurrence',
  );
  @override
  late final GeneratedColumn<String> recurrence = GeneratedColumn<String>(
    'recurrence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextDueDateMeta = const VerificationMeta(
    'nextDueDate',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueDate = GeneratedColumn<DateTime>(
    'next_due_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPaidDateMeta = const VerificationMeta(
    'lastPaidDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastPaidDate = GeneratedColumn<DateTime>(
    'last_paid_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isAutoDeductMeta = const VerificationMeta(
    'isAutoDeduct',
  );
  @override
  late final GeneratedColumn<bool> isAutoDeduct = GeneratedColumn<bool>(
    'is_auto_deduct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_auto_deduct" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _linkedGoalIdMeta = const VerificationMeta(
    'linkedGoalId',
  );
  @override
  late final GeneratedColumn<int> linkedGoalId = GeneratedColumn<int>(
    'linked_goal_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES goals_table (id)',
    ),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    cost,
    recurrence,
    nextDueDate,
    lastPaidDate,
    isActive,
    isAutoDeduct,
    linkedGoalId,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supplies_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SuppliesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    } else if (isInserting) {
      context.missing(_costMeta);
    }
    if (data.containsKey('recurrence')) {
      context.handle(
        _recurrenceMeta,
        recurrence.isAcceptableOrUnknown(data['recurrence']!, _recurrenceMeta),
      );
    } else if (isInserting) {
      context.missing(_recurrenceMeta);
    }
    if (data.containsKey('next_due_date')) {
      context.handle(
        _nextDueDateMeta,
        nextDueDate.isAcceptableOrUnknown(
          data['next_due_date']!,
          _nextDueDateMeta,
        ),
      );
    }
    if (data.containsKey('last_paid_date')) {
      context.handle(
        _lastPaidDateMeta,
        lastPaidDate.isAcceptableOrUnknown(
          data['last_paid_date']!,
          _lastPaidDateMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('is_auto_deduct')) {
      context.handle(
        _isAutoDeductMeta,
        isAutoDeduct.isAcceptableOrUnknown(
          data['is_auto_deduct']!,
          _isAutoDeductMeta,
        ),
      );
    }
    if (data.containsKey('linked_goal_id')) {
      context.handle(
        _linkedGoalIdMeta,
        linkedGoalId.isAcceptableOrUnknown(
          data['linked_goal_id']!,
          _linkedGoalIdMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SuppliesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SuppliesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost'],
      )!,
      recurrence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence'],
      )!,
      nextDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_date'],
      ),
      lastPaidDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_paid_date'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      isAutoDeduct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_auto_deduct'],
      )!,
      linkedGoalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}linked_goal_id'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $SuppliesTableTable createAlias(String alias) {
    return $SuppliesTableTable(attachedDatabase, alias);
  }
}

class SuppliesTableData extends DataClass
    implements Insertable<SuppliesTableData> {
  final int id;
  final String name;
  final String category;
  final double cost;
  final String recurrence;
  final DateTime? nextDueDate;
  final DateTime? lastPaidDate;
  final bool isActive;
  final bool isAutoDeduct;
  final int? linkedGoalId;
  final String? notes;
  const SuppliesTableData({
    required this.id,
    required this.name,
    required this.category,
    required this.cost,
    required this.recurrence,
    this.nextDueDate,
    this.lastPaidDate,
    required this.isActive,
    required this.isAutoDeduct,
    this.linkedGoalId,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['cost'] = Variable<double>(cost);
    map['recurrence'] = Variable<String>(recurrence);
    if (!nullToAbsent || nextDueDate != null) {
      map['next_due_date'] = Variable<DateTime>(nextDueDate);
    }
    if (!nullToAbsent || lastPaidDate != null) {
      map['last_paid_date'] = Variable<DateTime>(lastPaidDate);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['is_auto_deduct'] = Variable<bool>(isAutoDeduct);
    if (!nullToAbsent || linkedGoalId != null) {
      map['linked_goal_id'] = Variable<int>(linkedGoalId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  SuppliesTableCompanion toCompanion(bool nullToAbsent) {
    return SuppliesTableCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      cost: Value(cost),
      recurrence: Value(recurrence),
      nextDueDate: nextDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(nextDueDate),
      lastPaidDate: lastPaidDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPaidDate),
      isActive: Value(isActive),
      isAutoDeduct: Value(isAutoDeduct),
      linkedGoalId: linkedGoalId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedGoalId),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory SuppliesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SuppliesTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      cost: serializer.fromJson<double>(json['cost']),
      recurrence: serializer.fromJson<String>(json['recurrence']),
      nextDueDate: serializer.fromJson<DateTime?>(json['nextDueDate']),
      lastPaidDate: serializer.fromJson<DateTime?>(json['lastPaidDate']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isAutoDeduct: serializer.fromJson<bool>(json['isAutoDeduct']),
      linkedGoalId: serializer.fromJson<int?>(json['linkedGoalId']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'cost': serializer.toJson<double>(cost),
      'recurrence': serializer.toJson<String>(recurrence),
      'nextDueDate': serializer.toJson<DateTime?>(nextDueDate),
      'lastPaidDate': serializer.toJson<DateTime?>(lastPaidDate),
      'isActive': serializer.toJson<bool>(isActive),
      'isAutoDeduct': serializer.toJson<bool>(isAutoDeduct),
      'linkedGoalId': serializer.toJson<int?>(linkedGoalId),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  SuppliesTableData copyWith({
    int? id,
    String? name,
    String? category,
    double? cost,
    String? recurrence,
    Value<DateTime?> nextDueDate = const Value.absent(),
    Value<DateTime?> lastPaidDate = const Value.absent(),
    bool? isActive,
    bool? isAutoDeduct,
    Value<int?> linkedGoalId = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => SuppliesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    cost: cost ?? this.cost,
    recurrence: recurrence ?? this.recurrence,
    nextDueDate: nextDueDate.present ? nextDueDate.value : this.nextDueDate,
    lastPaidDate: lastPaidDate.present ? lastPaidDate.value : this.lastPaidDate,
    isActive: isActive ?? this.isActive,
    isAutoDeduct: isAutoDeduct ?? this.isAutoDeduct,
    linkedGoalId: linkedGoalId.present ? linkedGoalId.value : this.linkedGoalId,
    notes: notes.present ? notes.value : this.notes,
  );
  SuppliesTableData copyWithCompanion(SuppliesTableCompanion data) {
    return SuppliesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      cost: data.cost.present ? data.cost.value : this.cost,
      recurrence: data.recurrence.present
          ? data.recurrence.value
          : this.recurrence,
      nextDueDate: data.nextDueDate.present
          ? data.nextDueDate.value
          : this.nextDueDate,
      lastPaidDate: data.lastPaidDate.present
          ? data.lastPaidDate.value
          : this.lastPaidDate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      isAutoDeduct: data.isAutoDeduct.present
          ? data.isAutoDeduct.value
          : this.isAutoDeduct,
      linkedGoalId: data.linkedGoalId.present
          ? data.linkedGoalId.value
          : this.linkedGoalId,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SuppliesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('cost: $cost, ')
          ..write('recurrence: $recurrence, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('lastPaidDate: $lastPaidDate, ')
          ..write('isActive: $isActive, ')
          ..write('isAutoDeduct: $isAutoDeduct, ')
          ..write('linkedGoalId: $linkedGoalId, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    category,
    cost,
    recurrence,
    nextDueDate,
    lastPaidDate,
    isActive,
    isAutoDeduct,
    linkedGoalId,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SuppliesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.cost == this.cost &&
          other.recurrence == this.recurrence &&
          other.nextDueDate == this.nextDueDate &&
          other.lastPaidDate == this.lastPaidDate &&
          other.isActive == this.isActive &&
          other.isAutoDeduct == this.isAutoDeduct &&
          other.linkedGoalId == this.linkedGoalId &&
          other.notes == this.notes);
}

class SuppliesTableCompanion extends UpdateCompanion<SuppliesTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> category;
  final Value<double> cost;
  final Value<String> recurrence;
  final Value<DateTime?> nextDueDate;
  final Value<DateTime?> lastPaidDate;
  final Value<bool> isActive;
  final Value<bool> isAutoDeduct;
  final Value<int?> linkedGoalId;
  final Value<String?> notes;
  const SuppliesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.cost = const Value.absent(),
    this.recurrence = const Value.absent(),
    this.nextDueDate = const Value.absent(),
    this.lastPaidDate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isAutoDeduct = const Value.absent(),
    this.linkedGoalId = const Value.absent(),
    this.notes = const Value.absent(),
  });
  SuppliesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String category,
    required double cost,
    required String recurrence,
    this.nextDueDate = const Value.absent(),
    this.lastPaidDate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isAutoDeduct = const Value.absent(),
    this.linkedGoalId = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name),
       category = Value(category),
       cost = Value(cost),
       recurrence = Value(recurrence);
  static Insertable<SuppliesTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<double>? cost,
    Expression<String>? recurrence,
    Expression<DateTime>? nextDueDate,
    Expression<DateTime>? lastPaidDate,
    Expression<bool>? isActive,
    Expression<bool>? isAutoDeduct,
    Expression<int>? linkedGoalId,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (cost != null) 'cost': cost,
      if (recurrence != null) 'recurrence': recurrence,
      if (nextDueDate != null) 'next_due_date': nextDueDate,
      if (lastPaidDate != null) 'last_paid_date': lastPaidDate,
      if (isActive != null) 'is_active': isActive,
      if (isAutoDeduct != null) 'is_auto_deduct': isAutoDeduct,
      if (linkedGoalId != null) 'linked_goal_id': linkedGoalId,
      if (notes != null) 'notes': notes,
    });
  }

  SuppliesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? category,
    Value<double>? cost,
    Value<String>? recurrence,
    Value<DateTime?>? nextDueDate,
    Value<DateTime?>? lastPaidDate,
    Value<bool>? isActive,
    Value<bool>? isAutoDeduct,
    Value<int?>? linkedGoalId,
    Value<String?>? notes,
  }) {
    return SuppliesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      cost: cost ?? this.cost,
      recurrence: recurrence ?? this.recurrence,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      lastPaidDate: lastPaidDate ?? this.lastPaidDate,
      isActive: isActive ?? this.isActive,
      isAutoDeduct: isAutoDeduct ?? this.isAutoDeduct,
      linkedGoalId: linkedGoalId ?? this.linkedGoalId,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (recurrence.present) {
      map['recurrence'] = Variable<String>(recurrence.value);
    }
    if (nextDueDate.present) {
      map['next_due_date'] = Variable<DateTime>(nextDueDate.value);
    }
    if (lastPaidDate.present) {
      map['last_paid_date'] = Variable<DateTime>(lastPaidDate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (isAutoDeduct.present) {
      map['is_auto_deduct'] = Variable<bool>(isAutoDeduct.value);
    }
    if (linkedGoalId.present) {
      map['linked_goal_id'] = Variable<int>(linkedGoalId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SuppliesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('cost: $cost, ')
          ..write('recurrence: $recurrence, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('lastPaidDate: $lastPaidDate, ')
          ..write('isActive: $isActive, ')
          ..write('isAutoDeduct: $isAutoDeduct, ')
          ..write('linkedGoalId: $linkedGoalId, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $SalaryDistributionsTableTable extends SalaryDistributionsTable
    with
        TableInfo<
          $SalaryDistributionsTableTable,
          SalaryDistributionsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalaryDistributionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _distributionDateMeta = const VerificationMeta(
    'distributionDate',
  );
  @override
  late final GeneratedColumn<DateTime> distributionDate =
      GeneratedColumn<DateTime>(
        'distribution_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _totalSalaryMeta = const VerificationMeta(
    'totalSalary',
  );
  @override
  late final GeneratedColumn<double> totalSalary = GeneratedColumn<double>(
    'total_salary',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalDebtsMeta = const VerificationMeta(
    'totalDebts',
  );
  @override
  late final GeneratedColumn<double> totalDebts = GeneratedColumn<double>(
    'total_debts',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalGoalsMeta = const VerificationMeta(
    'totalGoals',
  );
  @override
  late final GeneratedColumn<double> totalGoals = GeneratedColumn<double>(
    'total_goals',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalSuppliesMeta = const VerificationMeta(
    'totalSupplies',
  );
  @override
  late final GeneratedColumn<double> totalSupplies = GeneratedColumn<double>(
    'total_supplies',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _freeBalanceMeta = const VerificationMeta(
    'freeBalance',
  );
  @override
  late final GeneratedColumn<double> freeBalance = GeneratedColumn<double>(
    'free_balance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsJsonMeta = const VerificationMeta(
    'detailsJson',
  );
  @override
  late final GeneratedColumn<String> detailsJson = GeneratedColumn<String>(
    'details_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    distributionDate,
    totalSalary,
    totalDebts,
    totalGoals,
    totalSupplies,
    freeBalance,
    detailsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salary_distributions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalaryDistributionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('distribution_date')) {
      context.handle(
        _distributionDateMeta,
        distributionDate.isAcceptableOrUnknown(
          data['distribution_date']!,
          _distributionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distributionDateMeta);
    }
    if (data.containsKey('total_salary')) {
      context.handle(
        _totalSalaryMeta,
        totalSalary.isAcceptableOrUnknown(
          data['total_salary']!,
          _totalSalaryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalSalaryMeta);
    }
    if (data.containsKey('total_debts')) {
      context.handle(
        _totalDebtsMeta,
        totalDebts.isAcceptableOrUnknown(data['total_debts']!, _totalDebtsMeta),
      );
    } else if (isInserting) {
      context.missing(_totalDebtsMeta);
    }
    if (data.containsKey('total_goals')) {
      context.handle(
        _totalGoalsMeta,
        totalGoals.isAcceptableOrUnknown(data['total_goals']!, _totalGoalsMeta),
      );
    } else if (isInserting) {
      context.missing(_totalGoalsMeta);
    }
    if (data.containsKey('total_supplies')) {
      context.handle(
        _totalSuppliesMeta,
        totalSupplies.isAcceptableOrUnknown(
          data['total_supplies']!,
          _totalSuppliesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalSuppliesMeta);
    }
    if (data.containsKey('free_balance')) {
      context.handle(
        _freeBalanceMeta,
        freeBalance.isAcceptableOrUnknown(
          data['free_balance']!,
          _freeBalanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_freeBalanceMeta);
    }
    if (data.containsKey('details_json')) {
      context.handle(
        _detailsJsonMeta,
        detailsJson.isAcceptableOrUnknown(
          data['details_json']!,
          _detailsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_detailsJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SalaryDistributionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalaryDistributionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      distributionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}distribution_date'],
      )!,
      totalSalary: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_salary'],
      )!,
      totalDebts: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_debts'],
      )!,
      totalGoals: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_goals'],
      )!,
      totalSupplies: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_supplies'],
      )!,
      freeBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}free_balance'],
      )!,
      detailsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details_json'],
      )!,
    );
  }

  @override
  $SalaryDistributionsTableTable createAlias(String alias) {
    return $SalaryDistributionsTableTable(attachedDatabase, alias);
  }
}

class SalaryDistributionsTableData extends DataClass
    implements Insertable<SalaryDistributionsTableData> {
  final int id;
  final DateTime distributionDate;
  final double totalSalary;
  final double totalDebts;
  final double totalGoals;
  final double totalSupplies;
  final double freeBalance;
  final String detailsJson;
  const SalaryDistributionsTableData({
    required this.id,
    required this.distributionDate,
    required this.totalSalary,
    required this.totalDebts,
    required this.totalGoals,
    required this.totalSupplies,
    required this.freeBalance,
    required this.detailsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['distribution_date'] = Variable<DateTime>(distributionDate);
    map['total_salary'] = Variable<double>(totalSalary);
    map['total_debts'] = Variable<double>(totalDebts);
    map['total_goals'] = Variable<double>(totalGoals);
    map['total_supplies'] = Variable<double>(totalSupplies);
    map['free_balance'] = Variable<double>(freeBalance);
    map['details_json'] = Variable<String>(detailsJson);
    return map;
  }

  SalaryDistributionsTableCompanion toCompanion(bool nullToAbsent) {
    return SalaryDistributionsTableCompanion(
      id: Value(id),
      distributionDate: Value(distributionDate),
      totalSalary: Value(totalSalary),
      totalDebts: Value(totalDebts),
      totalGoals: Value(totalGoals),
      totalSupplies: Value(totalSupplies),
      freeBalance: Value(freeBalance),
      detailsJson: Value(detailsJson),
    );
  }

  factory SalaryDistributionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalaryDistributionsTableData(
      id: serializer.fromJson<int>(json['id']),
      distributionDate: serializer.fromJson<DateTime>(json['distributionDate']),
      totalSalary: serializer.fromJson<double>(json['totalSalary']),
      totalDebts: serializer.fromJson<double>(json['totalDebts']),
      totalGoals: serializer.fromJson<double>(json['totalGoals']),
      totalSupplies: serializer.fromJson<double>(json['totalSupplies']),
      freeBalance: serializer.fromJson<double>(json['freeBalance']),
      detailsJson: serializer.fromJson<String>(json['detailsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'distributionDate': serializer.toJson<DateTime>(distributionDate),
      'totalSalary': serializer.toJson<double>(totalSalary),
      'totalDebts': serializer.toJson<double>(totalDebts),
      'totalGoals': serializer.toJson<double>(totalGoals),
      'totalSupplies': serializer.toJson<double>(totalSupplies),
      'freeBalance': serializer.toJson<double>(freeBalance),
      'detailsJson': serializer.toJson<String>(detailsJson),
    };
  }

  SalaryDistributionsTableData copyWith({
    int? id,
    DateTime? distributionDate,
    double? totalSalary,
    double? totalDebts,
    double? totalGoals,
    double? totalSupplies,
    double? freeBalance,
    String? detailsJson,
  }) => SalaryDistributionsTableData(
    id: id ?? this.id,
    distributionDate: distributionDate ?? this.distributionDate,
    totalSalary: totalSalary ?? this.totalSalary,
    totalDebts: totalDebts ?? this.totalDebts,
    totalGoals: totalGoals ?? this.totalGoals,
    totalSupplies: totalSupplies ?? this.totalSupplies,
    freeBalance: freeBalance ?? this.freeBalance,
    detailsJson: detailsJson ?? this.detailsJson,
  );
  SalaryDistributionsTableData copyWithCompanion(
    SalaryDistributionsTableCompanion data,
  ) {
    return SalaryDistributionsTableData(
      id: data.id.present ? data.id.value : this.id,
      distributionDate: data.distributionDate.present
          ? data.distributionDate.value
          : this.distributionDate,
      totalSalary: data.totalSalary.present
          ? data.totalSalary.value
          : this.totalSalary,
      totalDebts: data.totalDebts.present
          ? data.totalDebts.value
          : this.totalDebts,
      totalGoals: data.totalGoals.present
          ? data.totalGoals.value
          : this.totalGoals,
      totalSupplies: data.totalSupplies.present
          ? data.totalSupplies.value
          : this.totalSupplies,
      freeBalance: data.freeBalance.present
          ? data.freeBalance.value
          : this.freeBalance,
      detailsJson: data.detailsJson.present
          ? data.detailsJson.value
          : this.detailsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalaryDistributionsTableData(')
          ..write('id: $id, ')
          ..write('distributionDate: $distributionDate, ')
          ..write('totalSalary: $totalSalary, ')
          ..write('totalDebts: $totalDebts, ')
          ..write('totalGoals: $totalGoals, ')
          ..write('totalSupplies: $totalSupplies, ')
          ..write('freeBalance: $freeBalance, ')
          ..write('detailsJson: $detailsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    distributionDate,
    totalSalary,
    totalDebts,
    totalGoals,
    totalSupplies,
    freeBalance,
    detailsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalaryDistributionsTableData &&
          other.id == this.id &&
          other.distributionDate == this.distributionDate &&
          other.totalSalary == this.totalSalary &&
          other.totalDebts == this.totalDebts &&
          other.totalGoals == this.totalGoals &&
          other.totalSupplies == this.totalSupplies &&
          other.freeBalance == this.freeBalance &&
          other.detailsJson == this.detailsJson);
}

class SalaryDistributionsTableCompanion
    extends UpdateCompanion<SalaryDistributionsTableData> {
  final Value<int> id;
  final Value<DateTime> distributionDate;
  final Value<double> totalSalary;
  final Value<double> totalDebts;
  final Value<double> totalGoals;
  final Value<double> totalSupplies;
  final Value<double> freeBalance;
  final Value<String> detailsJson;
  const SalaryDistributionsTableCompanion({
    this.id = const Value.absent(),
    this.distributionDate = const Value.absent(),
    this.totalSalary = const Value.absent(),
    this.totalDebts = const Value.absent(),
    this.totalGoals = const Value.absent(),
    this.totalSupplies = const Value.absent(),
    this.freeBalance = const Value.absent(),
    this.detailsJson = const Value.absent(),
  });
  SalaryDistributionsTableCompanion.insert({
    this.id = const Value.absent(),
    required DateTime distributionDate,
    required double totalSalary,
    required double totalDebts,
    required double totalGoals,
    required double totalSupplies,
    required double freeBalance,
    required String detailsJson,
  }) : distributionDate = Value(distributionDate),
       totalSalary = Value(totalSalary),
       totalDebts = Value(totalDebts),
       totalGoals = Value(totalGoals),
       totalSupplies = Value(totalSupplies),
       freeBalance = Value(freeBalance),
       detailsJson = Value(detailsJson);
  static Insertable<SalaryDistributionsTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? distributionDate,
    Expression<double>? totalSalary,
    Expression<double>? totalDebts,
    Expression<double>? totalGoals,
    Expression<double>? totalSupplies,
    Expression<double>? freeBalance,
    Expression<String>? detailsJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (distributionDate != null) 'distribution_date': distributionDate,
      if (totalSalary != null) 'total_salary': totalSalary,
      if (totalDebts != null) 'total_debts': totalDebts,
      if (totalGoals != null) 'total_goals': totalGoals,
      if (totalSupplies != null) 'total_supplies': totalSupplies,
      if (freeBalance != null) 'free_balance': freeBalance,
      if (detailsJson != null) 'details_json': detailsJson,
    });
  }

  SalaryDistributionsTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? distributionDate,
    Value<double>? totalSalary,
    Value<double>? totalDebts,
    Value<double>? totalGoals,
    Value<double>? totalSupplies,
    Value<double>? freeBalance,
    Value<String>? detailsJson,
  }) {
    return SalaryDistributionsTableCompanion(
      id: id ?? this.id,
      distributionDate: distributionDate ?? this.distributionDate,
      totalSalary: totalSalary ?? this.totalSalary,
      totalDebts: totalDebts ?? this.totalDebts,
      totalGoals: totalGoals ?? this.totalGoals,
      totalSupplies: totalSupplies ?? this.totalSupplies,
      freeBalance: freeBalance ?? this.freeBalance,
      detailsJson: detailsJson ?? this.detailsJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (distributionDate.present) {
      map['distribution_date'] = Variable<DateTime>(distributionDate.value);
    }
    if (totalSalary.present) {
      map['total_salary'] = Variable<double>(totalSalary.value);
    }
    if (totalDebts.present) {
      map['total_debts'] = Variable<double>(totalDebts.value);
    }
    if (totalGoals.present) {
      map['total_goals'] = Variable<double>(totalGoals.value);
    }
    if (totalSupplies.present) {
      map['total_supplies'] = Variable<double>(totalSupplies.value);
    }
    if (freeBalance.present) {
      map['free_balance'] = Variable<double>(freeBalance.value);
    }
    if (detailsJson.present) {
      map['details_json'] = Variable<String>(detailsJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalaryDistributionsTableCompanion(')
          ..write('id: $id, ')
          ..write('distributionDate: $distributionDate, ')
          ..write('totalSalary: $totalSalary, ')
          ..write('totalDebts: $totalDebts, ')
          ..write('totalGoals: $totalGoals, ')
          ..write('totalSupplies: $totalSupplies, ')
          ..write('freeBalance: $freeBalance, ')
          ..write('detailsJson: $detailsJson')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TransactionsTableTable transactionsTable =
      $TransactionsTableTable(this);
  late final $IncomeSourcesTableTable incomeSourcesTable =
      $IncomeSourcesTableTable(this);
  late final $DebtsTableTable debtsTable = $DebtsTableTable(this);
  late final $InstallmentPaymentsTableTable installmentPaymentsTable =
      $InstallmentPaymentsTableTable(this);
  late final $MonthlyBudgetTableTable monthlyBudgetTable =
      $MonthlyBudgetTableTable(this);
  late final $CategoryBudgetTableTable categoryBudgetTable =
      $CategoryBudgetTableTable(this);
  late final $GoalsTableTable goalsTable = $GoalsTableTable(this);
  late final $GoalContributionsTableTable goalContributionsTable =
      $GoalContributionsTableTable(this);
  late final $SuppliesTableTable suppliesTable = $SuppliesTableTable(this);
  late final $SalaryDistributionsTableTable salaryDistributionsTable =
      $SalaryDistributionsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    transactionsTable,
    incomeSourcesTable,
    debtsTable,
    installmentPaymentsTable,
    monthlyBudgetTable,
    categoryBudgetTable,
    goalsTable,
    goalContributionsTable,
    suppliesTable,
    salaryDistributionsTable,
  ];
}

typedef $$TransactionsTableTableCreateCompanionBuilder =
    TransactionsTableCompanion Function({
      Value<int> id,
      required String note,
      required double amount,
      required DateTime date,
      required String category,
      required String type,
    });
typedef $$TransactionsTableTableUpdateCompanionBuilder =
    TransactionsTableCompanion Function({
      Value<int> id,
      Value<String> note,
      Value<double> amount,
      Value<DateTime> date,
      Value<String> category,
      Value<String> type,
    });

class $$TransactionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTableTable> {
  $$TransactionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransactionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTableTable> {
  $$TransactionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransactionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTableTable> {
  $$TransactionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);
}

class $$TransactionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTableTable,
          TransactionsTableData,
          $$TransactionsTableTableFilterComposer,
          $$TransactionsTableTableOrderingComposer,
          $$TransactionsTableTableAnnotationComposer,
          $$TransactionsTableTableCreateCompanionBuilder,
          $$TransactionsTableTableUpdateCompanionBuilder,
          (
            TransactionsTableData,
            BaseReferences<
              _$AppDatabase,
              $TransactionsTableTable,
              TransactionsTableData
            >,
          ),
          TransactionsTableData,
          PrefetchHooks Function()
        > {
  $$TransactionsTableTableTableManager(
    _$AppDatabase db,
    $TransactionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> type = const Value.absent(),
              }) => TransactionsTableCompanion(
                id: id,
                note: note,
                amount: amount,
                date: date,
                category: category,
                type: type,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String note,
                required double amount,
                required DateTime date,
                required String category,
                required String type,
              }) => TransactionsTableCompanion.insert(
                id: id,
                note: note,
                amount: amount,
                date: date,
                category: category,
                type: type,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransactionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTableTable,
      TransactionsTableData,
      $$TransactionsTableTableFilterComposer,
      $$TransactionsTableTableOrderingComposer,
      $$TransactionsTableTableAnnotationComposer,
      $$TransactionsTableTableCreateCompanionBuilder,
      $$TransactionsTableTableUpdateCompanionBuilder,
      (
        TransactionsTableData,
        BaseReferences<
          _$AppDatabase,
          $TransactionsTableTable,
          TransactionsTableData
        >,
      ),
      TransactionsTableData,
      PrefetchHooks Function()
    >;
typedef $$IncomeSourcesTableTableCreateCompanionBuilder =
    IncomeSourcesTableCompanion Function({
      Value<int> id,
      required String name,
      required double amount,
      required String type,
      Value<String?> tag,
      Value<int?> dayOfMonth,
      Value<bool> isRecurring,
      required DateTime createdAt,
    });
typedef $$IncomeSourcesTableTableUpdateCompanionBuilder =
    IncomeSourcesTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> amount,
      Value<String> type,
      Value<String?> tag,
      Value<int?> dayOfMonth,
      Value<bool> isRecurring,
      Value<DateTime> createdAt,
    });

class $$IncomeSourcesTableTableFilterComposer
    extends Composer<_$AppDatabase, $IncomeSourcesTableTable> {
  $$IncomeSourcesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRecurring => $composableBuilder(
    column: $table.isRecurring,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$IncomeSourcesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $IncomeSourcesTableTable> {
  $$IncomeSourcesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRecurring => $composableBuilder(
    column: $table.isRecurring,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IncomeSourcesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $IncomeSourcesTableTable> {
  $$IncomeSourcesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRecurring => $composableBuilder(
    column: $table.isRecurring,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$IncomeSourcesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IncomeSourcesTableTable,
          IncomeSourcesTableData,
          $$IncomeSourcesTableTableFilterComposer,
          $$IncomeSourcesTableTableOrderingComposer,
          $$IncomeSourcesTableTableAnnotationComposer,
          $$IncomeSourcesTableTableCreateCompanionBuilder,
          $$IncomeSourcesTableTableUpdateCompanionBuilder,
          (
            IncomeSourcesTableData,
            BaseReferences<
              _$AppDatabase,
              $IncomeSourcesTableTable,
              IncomeSourcesTableData
            >,
          ),
          IncomeSourcesTableData,
          PrefetchHooks Function()
        > {
  $$IncomeSourcesTableTableTableManager(
    _$AppDatabase db,
    $IncomeSourcesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IncomeSourcesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IncomeSourcesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IncomeSourcesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> tag = const Value.absent(),
                Value<int?> dayOfMonth = const Value.absent(),
                Value<bool> isRecurring = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => IncomeSourcesTableCompanion(
                id: id,
                name: name,
                amount: amount,
                type: type,
                tag: tag,
                dayOfMonth: dayOfMonth,
                isRecurring: isRecurring,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double amount,
                required String type,
                Value<String?> tag = const Value.absent(),
                Value<int?> dayOfMonth = const Value.absent(),
                Value<bool> isRecurring = const Value.absent(),
                required DateTime createdAt,
              }) => IncomeSourcesTableCompanion.insert(
                id: id,
                name: name,
                amount: amount,
                type: type,
                tag: tag,
                dayOfMonth: dayOfMonth,
                isRecurring: isRecurring,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$IncomeSourcesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IncomeSourcesTableTable,
      IncomeSourcesTableData,
      $$IncomeSourcesTableTableFilterComposer,
      $$IncomeSourcesTableTableOrderingComposer,
      $$IncomeSourcesTableTableAnnotationComposer,
      $$IncomeSourcesTableTableCreateCompanionBuilder,
      $$IncomeSourcesTableTableUpdateCompanionBuilder,
      (
        IncomeSourcesTableData,
        BaseReferences<
          _$AppDatabase,
          $IncomeSourcesTableTable,
          IncomeSourcesTableData
        >,
      ),
      IncomeSourcesTableData,
      PrefetchHooks Function()
    >;
typedef $$DebtsTableTableCreateCompanionBuilder =
    DebtsTableCompanion Function({
      Value<int> id,
      required String name,
      required double totalAmount,
      required double remainingAmount,
      required double monthlyPayment,
      required int totalInstallments,
      Value<int> paidInstallments,
      Value<double> interestRate,
      required int dueDayOfMonth,
      Value<String> status,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<bool> snoozedNotification,
    });
typedef $$DebtsTableTableUpdateCompanionBuilder =
    DebtsTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> totalAmount,
      Value<double> remainingAmount,
      Value<double> monthlyPayment,
      Value<int> totalInstallments,
      Value<int> paidInstallments,
      Value<double> interestRate,
      Value<int> dueDayOfMonth,
      Value<String> status,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<bool> snoozedNotification,
    });

final class $$DebtsTableTableReferences
    extends BaseReferences<_$AppDatabase, $DebtsTableTable, DebtsTableData> {
  $$DebtsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $InstallmentPaymentsTableTable,
    List<InstallmentPaymentsTableData>
  >
  _installmentPaymentsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.installmentPaymentsTable,
        aliasName: 'debts_table__id__installment_payments_table__debt_id',
      );

  $$InstallmentPaymentsTableTableProcessedTableManager
  get installmentPaymentsTableRefs {
    final manager = $$InstallmentPaymentsTableTableTableManager(
      $_db,
      $_db.installmentPaymentsTable,
    ).filter((f) => f.debtId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _installmentPaymentsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DebtsTableTableFilterComposer
    extends Composer<_$AppDatabase, $DebtsTableTable> {
  $$DebtsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get remainingAmount => $composableBuilder(
    column: $table.remainingAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monthlyPayment => $composableBuilder(
    column: $table.monthlyPayment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalInstallments => $composableBuilder(
    column: $table.totalInstallments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidInstallments => $composableBuilder(
    column: $table.paidInstallments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueDayOfMonth => $composableBuilder(
    column: $table.dueDayOfMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get snoozedNotification => $composableBuilder(
    column: $table.snoozedNotification,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> installmentPaymentsTableRefs(
    Expression<bool> Function($$InstallmentPaymentsTableTableFilterComposer f)
    f,
  ) {
    final $$InstallmentPaymentsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.installmentPaymentsTable,
          getReferencedColumn: (t) => t.debtId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InstallmentPaymentsTableTableFilterComposer(
                $db: $db,
                $table: $db.installmentPaymentsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DebtsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DebtsTableTable> {
  $$DebtsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get remainingAmount => $composableBuilder(
    column: $table.remainingAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyPayment => $composableBuilder(
    column: $table.monthlyPayment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalInstallments => $composableBuilder(
    column: $table.totalInstallments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidInstallments => $composableBuilder(
    column: $table.paidInstallments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueDayOfMonth => $composableBuilder(
    column: $table.dueDayOfMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get snoozedNotification => $composableBuilder(
    column: $table.snoozedNotification,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DebtsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DebtsTableTable> {
  $$DebtsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get remainingAmount => $composableBuilder(
    column: $table.remainingAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get monthlyPayment => $composableBuilder(
    column: $table.monthlyPayment,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalInstallments => $composableBuilder(
    column: $table.totalInstallments,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidInstallments => $composableBuilder(
    column: $table.paidInstallments,
    builder: (column) => column,
  );

  GeneratedColumn<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dueDayOfMonth => $composableBuilder(
    column: $table.dueDayOfMonth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get snoozedNotification => $composableBuilder(
    column: $table.snoozedNotification,
    builder: (column) => column,
  );

  Expression<T> installmentPaymentsTableRefs<T extends Object>(
    Expression<T> Function($$InstallmentPaymentsTableTableAnnotationComposer a)
    f,
  ) {
    final $$InstallmentPaymentsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.installmentPaymentsTable,
          getReferencedColumn: (t) => t.debtId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InstallmentPaymentsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.installmentPaymentsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DebtsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DebtsTableTable,
          DebtsTableData,
          $$DebtsTableTableFilterComposer,
          $$DebtsTableTableOrderingComposer,
          $$DebtsTableTableAnnotationComposer,
          $$DebtsTableTableCreateCompanionBuilder,
          $$DebtsTableTableUpdateCompanionBuilder,
          (DebtsTableData, $$DebtsTableTableReferences),
          DebtsTableData,
          PrefetchHooks Function({bool installmentPaymentsTableRefs})
        > {
  $$DebtsTableTableTableManager(_$AppDatabase db, $DebtsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DebtsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DebtsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DebtsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> totalAmount = const Value.absent(),
                Value<double> remainingAmount = const Value.absent(),
                Value<double> monthlyPayment = const Value.absent(),
                Value<int> totalInstallments = const Value.absent(),
                Value<int> paidInstallments = const Value.absent(),
                Value<double> interestRate = const Value.absent(),
                Value<int> dueDayOfMonth = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> snoozedNotification = const Value.absent(),
              }) => DebtsTableCompanion(
                id: id,
                name: name,
                totalAmount: totalAmount,
                remainingAmount: remainingAmount,
                monthlyPayment: monthlyPayment,
                totalInstallments: totalInstallments,
                paidInstallments: paidInstallments,
                interestRate: interestRate,
                dueDayOfMonth: dueDayOfMonth,
                status: status,
                startDate: startDate,
                endDate: endDate,
                snoozedNotification: snoozedNotification,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double totalAmount,
                required double remainingAmount,
                required double monthlyPayment,
                required int totalInstallments,
                Value<int> paidInstallments = const Value.absent(),
                Value<double> interestRate = const Value.absent(),
                required int dueDayOfMonth,
                Value<String> status = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> snoozedNotification = const Value.absent(),
              }) => DebtsTableCompanion.insert(
                id: id,
                name: name,
                totalAmount: totalAmount,
                remainingAmount: remainingAmount,
                monthlyPayment: monthlyPayment,
                totalInstallments: totalInstallments,
                paidInstallments: paidInstallments,
                interestRate: interestRate,
                dueDayOfMonth: dueDayOfMonth,
                status: status,
                startDate: startDate,
                endDate: endDate,
                snoozedNotification: snoozedNotification,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DebtsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({installmentPaymentsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (installmentPaymentsTableRefs) db.installmentPaymentsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (installmentPaymentsTableRefs)
                    await $_getPrefetchedData<
                      DebtsTableData,
                      $DebtsTableTable,
                      InstallmentPaymentsTableData
                    >(
                      currentTable: table,
                      referencedTable: $$DebtsTableTableReferences
                          ._installmentPaymentsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DebtsTableTableReferences(
                            db,
                            table,
                            p0,
                          ).installmentPaymentsTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.debtId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DebtsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DebtsTableTable,
      DebtsTableData,
      $$DebtsTableTableFilterComposer,
      $$DebtsTableTableOrderingComposer,
      $$DebtsTableTableAnnotationComposer,
      $$DebtsTableTableCreateCompanionBuilder,
      $$DebtsTableTableUpdateCompanionBuilder,
      (DebtsTableData, $$DebtsTableTableReferences),
      DebtsTableData,
      PrefetchHooks Function({bool installmentPaymentsTableRefs})
    >;
typedef $$InstallmentPaymentsTableTableCreateCompanionBuilder =
    InstallmentPaymentsTableCompanion Function({
      Value<int> id,
      required int debtId,
      required double amount,
      required DateTime paidDate,
      Value<bool> isExtra,
    });
typedef $$InstallmentPaymentsTableTableUpdateCompanionBuilder =
    InstallmentPaymentsTableCompanion Function({
      Value<int> id,
      Value<int> debtId,
      Value<double> amount,
      Value<DateTime> paidDate,
      Value<bool> isExtra,
    });

final class $$InstallmentPaymentsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InstallmentPaymentsTableTable,
          InstallmentPaymentsTableData
        > {
  $$InstallmentPaymentsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DebtsTableTable _debtIdTable(_$AppDatabase db) => db.debtsTable
      .createAlias('installment_payments_table__debt_id__debts_table__id');

  $$DebtsTableTableProcessedTableManager get debtId {
    final $_column = $_itemColumn<int>('debt_id')!;

    final manager = $$DebtsTableTableTableManager(
      $_db,
      $_db.debtsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_debtIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InstallmentPaymentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $InstallmentPaymentsTableTable> {
  $$InstallmentPaymentsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidDate => $composableBuilder(
    column: $table.paidDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isExtra => $composableBuilder(
    column: $table.isExtra,
    builder: (column) => ColumnFilters(column),
  );

  $$DebtsTableTableFilterComposer get debtId {
    final $$DebtsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.debtId,
      referencedTable: $db.debtsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DebtsTableTableFilterComposer(
            $db: $db,
            $table: $db.debtsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InstallmentPaymentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InstallmentPaymentsTableTable> {
  $$InstallmentPaymentsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidDate => $composableBuilder(
    column: $table.paidDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isExtra => $composableBuilder(
    column: $table.isExtra,
    builder: (column) => ColumnOrderings(column),
  );

  $$DebtsTableTableOrderingComposer get debtId {
    final $$DebtsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.debtId,
      referencedTable: $db.debtsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DebtsTableTableOrderingComposer(
            $db: $db,
            $table: $db.debtsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InstallmentPaymentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstallmentPaymentsTableTable> {
  $$InstallmentPaymentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get paidDate =>
      $composableBuilder(column: $table.paidDate, builder: (column) => column);

  GeneratedColumn<bool> get isExtra =>
      $composableBuilder(column: $table.isExtra, builder: (column) => column);

  $$DebtsTableTableAnnotationComposer get debtId {
    final $$DebtsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.debtId,
      referencedTable: $db.debtsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DebtsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.debtsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InstallmentPaymentsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstallmentPaymentsTableTable,
          InstallmentPaymentsTableData,
          $$InstallmentPaymentsTableTableFilterComposer,
          $$InstallmentPaymentsTableTableOrderingComposer,
          $$InstallmentPaymentsTableTableAnnotationComposer,
          $$InstallmentPaymentsTableTableCreateCompanionBuilder,
          $$InstallmentPaymentsTableTableUpdateCompanionBuilder,
          (
            InstallmentPaymentsTableData,
            $$InstallmentPaymentsTableTableReferences,
          ),
          InstallmentPaymentsTableData,
          PrefetchHooks Function({bool debtId})
        > {
  $$InstallmentPaymentsTableTableTableManager(
    _$AppDatabase db,
    $InstallmentPaymentsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstallmentPaymentsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$InstallmentPaymentsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InstallmentPaymentsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> debtId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<DateTime> paidDate = const Value.absent(),
                Value<bool> isExtra = const Value.absent(),
              }) => InstallmentPaymentsTableCompanion(
                id: id,
                debtId: debtId,
                amount: amount,
                paidDate: paidDate,
                isExtra: isExtra,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int debtId,
                required double amount,
                required DateTime paidDate,
                Value<bool> isExtra = const Value.absent(),
              }) => InstallmentPaymentsTableCompanion.insert(
                id: id,
                debtId: debtId,
                amount: amount,
                paidDate: paidDate,
                isExtra: isExtra,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$InstallmentPaymentsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({debtId = false}) {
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
                    if (debtId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.debtId,
                                referencedTable:
                                    $$InstallmentPaymentsTableTableReferences
                                        ._debtIdTable(db),
                                referencedColumn:
                                    $$InstallmentPaymentsTableTableReferences
                                        ._debtIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$InstallmentPaymentsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstallmentPaymentsTableTable,
      InstallmentPaymentsTableData,
      $$InstallmentPaymentsTableTableFilterComposer,
      $$InstallmentPaymentsTableTableOrderingComposer,
      $$InstallmentPaymentsTableTableAnnotationComposer,
      $$InstallmentPaymentsTableTableCreateCompanionBuilder,
      $$InstallmentPaymentsTableTableUpdateCompanionBuilder,
      (InstallmentPaymentsTableData, $$InstallmentPaymentsTableTableReferences),
      InstallmentPaymentsTableData,
      PrefetchHooks Function({bool debtId})
    >;
typedef $$MonthlyBudgetTableTableCreateCompanionBuilder =
    MonthlyBudgetTableCompanion Function({
      Value<int> id,
      required double monthlyLimit,
      required int year,
      required int month,
      Value<bool> rolloverEnabled,
      Value<double> rolloverAmount,
    });
typedef $$MonthlyBudgetTableTableUpdateCompanionBuilder =
    MonthlyBudgetTableCompanion Function({
      Value<int> id,
      Value<double> monthlyLimit,
      Value<int> year,
      Value<int> month,
      Value<bool> rolloverEnabled,
      Value<double> rolloverAmount,
    });

final class $$MonthlyBudgetTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MonthlyBudgetTableTable,
          MonthlyBudgetTableData
        > {
  $$MonthlyBudgetTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $CategoryBudgetTableTable,
    List<CategoryBudgetTableData>
  >
  _categoryBudgetTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.categoryBudgetTable,
        aliasName: 'monthly_budget_table__id__category_budget_table__budget_id',
      );

  $$CategoryBudgetTableTableProcessedTableManager get categoryBudgetTableRefs {
    final manager = $$CategoryBudgetTableTableTableManager(
      $_db,
      $_db.categoryBudgetTable,
    ).filter((f) => f.budgetId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _categoryBudgetTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MonthlyBudgetTableTableFilterComposer
    extends Composer<_$AppDatabase, $MonthlyBudgetTableTable> {
  $$MonthlyBudgetTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monthlyLimit => $composableBuilder(
    column: $table.monthlyLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get rolloverEnabled => $composableBuilder(
    column: $table.rolloverEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rolloverAmount => $composableBuilder(
    column: $table.rolloverAmount,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> categoryBudgetTableRefs(
    Expression<bool> Function($$CategoryBudgetTableTableFilterComposer f) f,
  ) {
    final $$CategoryBudgetTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.categoryBudgetTable,
      getReferencedColumn: (t) => t.budgetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoryBudgetTableTableFilterComposer(
            $db: $db,
            $table: $db.categoryBudgetTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MonthlyBudgetTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MonthlyBudgetTableTable> {
  $$MonthlyBudgetTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyLimit => $composableBuilder(
    column: $table.monthlyLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get rolloverEnabled => $composableBuilder(
    column: $table.rolloverEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rolloverAmount => $composableBuilder(
    column: $table.rolloverAmount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MonthlyBudgetTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonthlyBudgetTableTable> {
  $$MonthlyBudgetTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get monthlyLimit => $composableBuilder(
    column: $table.monthlyLimit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<bool> get rolloverEnabled => $composableBuilder(
    column: $table.rolloverEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rolloverAmount => $composableBuilder(
    column: $table.rolloverAmount,
    builder: (column) => column,
  );

  Expression<T> categoryBudgetTableRefs<T extends Object>(
    Expression<T> Function($$CategoryBudgetTableTableAnnotationComposer a) f,
  ) {
    final $$CategoryBudgetTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.categoryBudgetTable,
          getReferencedColumn: (t) => t.budgetId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CategoryBudgetTableTableAnnotationComposer(
                $db: $db,
                $table: $db.categoryBudgetTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MonthlyBudgetTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MonthlyBudgetTableTable,
          MonthlyBudgetTableData,
          $$MonthlyBudgetTableTableFilterComposer,
          $$MonthlyBudgetTableTableOrderingComposer,
          $$MonthlyBudgetTableTableAnnotationComposer,
          $$MonthlyBudgetTableTableCreateCompanionBuilder,
          $$MonthlyBudgetTableTableUpdateCompanionBuilder,
          (MonthlyBudgetTableData, $$MonthlyBudgetTableTableReferences),
          MonthlyBudgetTableData,
          PrefetchHooks Function({bool categoryBudgetTableRefs})
        > {
  $$MonthlyBudgetTableTableTableManager(
    _$AppDatabase db,
    $MonthlyBudgetTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlyBudgetTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonthlyBudgetTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MonthlyBudgetTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> monthlyLimit = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<bool> rolloverEnabled = const Value.absent(),
                Value<double> rolloverAmount = const Value.absent(),
              }) => MonthlyBudgetTableCompanion(
                id: id,
                monthlyLimit: monthlyLimit,
                year: year,
                month: month,
                rolloverEnabled: rolloverEnabled,
                rolloverAmount: rolloverAmount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required double monthlyLimit,
                required int year,
                required int month,
                Value<bool> rolloverEnabled = const Value.absent(),
                Value<double> rolloverAmount = const Value.absent(),
              }) => MonthlyBudgetTableCompanion.insert(
                id: id,
                monthlyLimit: monthlyLimit,
                year: year,
                month: month,
                rolloverEnabled: rolloverEnabled,
                rolloverAmount: rolloverAmount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MonthlyBudgetTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryBudgetTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (categoryBudgetTableRefs) db.categoryBudgetTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (categoryBudgetTableRefs)
                    await $_getPrefetchedData<
                      MonthlyBudgetTableData,
                      $MonthlyBudgetTableTable,
                      CategoryBudgetTableData
                    >(
                      currentTable: table,
                      referencedTable: $$MonthlyBudgetTableTableReferences
                          ._categoryBudgetTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MonthlyBudgetTableTableReferences(
                            db,
                            table,
                            p0,
                          ).categoryBudgetTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.budgetId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MonthlyBudgetTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MonthlyBudgetTableTable,
      MonthlyBudgetTableData,
      $$MonthlyBudgetTableTableFilterComposer,
      $$MonthlyBudgetTableTableOrderingComposer,
      $$MonthlyBudgetTableTableAnnotationComposer,
      $$MonthlyBudgetTableTableCreateCompanionBuilder,
      $$MonthlyBudgetTableTableUpdateCompanionBuilder,
      (MonthlyBudgetTableData, $$MonthlyBudgetTableTableReferences),
      MonthlyBudgetTableData,
      PrefetchHooks Function({bool categoryBudgetTableRefs})
    >;
typedef $$CategoryBudgetTableTableCreateCompanionBuilder =
    CategoryBudgetTableCompanion Function({
      Value<int> id,
      required int budgetId,
      required String category,
      required double limitAmount,
    });
typedef $$CategoryBudgetTableTableUpdateCompanionBuilder =
    CategoryBudgetTableCompanion Function({
      Value<int> id,
      Value<int> budgetId,
      Value<String> category,
      Value<double> limitAmount,
    });

final class $$CategoryBudgetTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CategoryBudgetTableTable,
          CategoryBudgetTableData
        > {
  $$CategoryBudgetTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MonthlyBudgetTableTable _budgetIdTable(_$AppDatabase db) =>
      db.monthlyBudgetTable.createAlias(
        'category_budget_table__budget_id__monthly_budget_table__id',
      );

  $$MonthlyBudgetTableTableProcessedTableManager get budgetId {
    final $_column = $_itemColumn<int>('budget_id')!;

    final manager = $$MonthlyBudgetTableTableTableManager(
      $_db,
      $_db.monthlyBudgetTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_budgetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CategoryBudgetTableTableFilterComposer
    extends Composer<_$AppDatabase, $CategoryBudgetTableTable> {
  $$CategoryBudgetTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get limitAmount => $composableBuilder(
    column: $table.limitAmount,
    builder: (column) => ColumnFilters(column),
  );

  $$MonthlyBudgetTableTableFilterComposer get budgetId {
    final $$MonthlyBudgetTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.budgetId,
      referencedTable: $db.monthlyBudgetTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyBudgetTableTableFilterComposer(
            $db: $db,
            $table: $db.monthlyBudgetTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CategoryBudgetTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoryBudgetTableTable> {
  $$CategoryBudgetTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get limitAmount => $composableBuilder(
    column: $table.limitAmount,
    builder: (column) => ColumnOrderings(column),
  );

  $$MonthlyBudgetTableTableOrderingComposer get budgetId {
    final $$MonthlyBudgetTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.budgetId,
      referencedTable: $db.monthlyBudgetTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyBudgetTableTableOrderingComposer(
            $db: $db,
            $table: $db.monthlyBudgetTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CategoryBudgetTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoryBudgetTableTable> {
  $$CategoryBudgetTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get limitAmount => $composableBuilder(
    column: $table.limitAmount,
    builder: (column) => column,
  );

  $$MonthlyBudgetTableTableAnnotationComposer get budgetId {
    final $$MonthlyBudgetTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.budgetId,
          referencedTable: $db.monthlyBudgetTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MonthlyBudgetTableTableAnnotationComposer(
                $db: $db,
                $table: $db.monthlyBudgetTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CategoryBudgetTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoryBudgetTableTable,
          CategoryBudgetTableData,
          $$CategoryBudgetTableTableFilterComposer,
          $$CategoryBudgetTableTableOrderingComposer,
          $$CategoryBudgetTableTableAnnotationComposer,
          $$CategoryBudgetTableTableCreateCompanionBuilder,
          $$CategoryBudgetTableTableUpdateCompanionBuilder,
          (CategoryBudgetTableData, $$CategoryBudgetTableTableReferences),
          CategoryBudgetTableData,
          PrefetchHooks Function({bool budgetId})
        > {
  $$CategoryBudgetTableTableTableManager(
    _$AppDatabase db,
    $CategoryBudgetTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoryBudgetTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoryBudgetTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CategoryBudgetTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> budgetId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<double> limitAmount = const Value.absent(),
              }) => CategoryBudgetTableCompanion(
                id: id,
                budgetId: budgetId,
                category: category,
                limitAmount: limitAmount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int budgetId,
                required String category,
                required double limitAmount,
              }) => CategoryBudgetTableCompanion.insert(
                id: id,
                budgetId: budgetId,
                category: category,
                limitAmount: limitAmount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoryBudgetTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({budgetId = false}) {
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
                    if (budgetId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.budgetId,
                                referencedTable:
                                    $$CategoryBudgetTableTableReferences
                                        ._budgetIdTable(db),
                                referencedColumn:
                                    $$CategoryBudgetTableTableReferences
                                        ._budgetIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$CategoryBudgetTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoryBudgetTableTable,
      CategoryBudgetTableData,
      $$CategoryBudgetTableTableFilterComposer,
      $$CategoryBudgetTableTableOrderingComposer,
      $$CategoryBudgetTableTableAnnotationComposer,
      $$CategoryBudgetTableTableCreateCompanionBuilder,
      $$CategoryBudgetTableTableUpdateCompanionBuilder,
      (CategoryBudgetTableData, $$CategoryBudgetTableTableReferences),
      CategoryBudgetTableData,
      PrefetchHooks Function({bool budgetId})
    >;
typedef $$GoalsTableTableCreateCompanionBuilder =
    GoalsTableCompanion Function({
      Value<int> id,
      required String name,
      required String icon,
      required String colorHex,
      required double targetAmount,
      Value<double> currentAmount,
      required int priority,
      Value<double> monthlyAllocation,
      Value<DateTime?> deadline,
      required String type,
      Value<bool> isAutoDeduct,
      Value<String> status,
      required DateTime createdAt,
    });
typedef $$GoalsTableTableUpdateCompanionBuilder =
    GoalsTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> icon,
      Value<String> colorHex,
      Value<double> targetAmount,
      Value<double> currentAmount,
      Value<int> priority,
      Value<double> monthlyAllocation,
      Value<DateTime?> deadline,
      Value<String> type,
      Value<bool> isAutoDeduct,
      Value<String> status,
      Value<DateTime> createdAt,
    });

final class $$GoalsTableTableReferences
    extends BaseReferences<_$AppDatabase, $GoalsTableTable, GoalsTableData> {
  $$GoalsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $GoalContributionsTableTable,
    List<GoalContributionsTableData>
  >
  _goalContributionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.goalContributionsTable,
        aliasName: 'goals_table__id__goal_contributions_table__goal_id',
      );

  $$GoalContributionsTableTableProcessedTableManager
  get goalContributionsTableRefs {
    final manager = $$GoalContributionsTableTableTableManager(
      $_db,
      $_db.goalContributionsTable,
    ).filter((f) => f.goalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _goalContributionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SuppliesTableTable, List<SuppliesTableData>>
  _suppliesTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.suppliesTable,
    aliasName: 'goals_table__id__supplies_table__linked_goal_id',
  );

  $$SuppliesTableTableProcessedTableManager get suppliesTableRefs {
    final manager = $$SuppliesTableTableTableManager(
      $_db,
      $_db.suppliesTable,
    ).filter((f) => f.linkedGoalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_suppliesTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GoalsTableTableFilterComposer
    extends Composer<_$AppDatabase, $GoalsTableTable> {
  $$GoalsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetAmount => $composableBuilder(
    column: $table.targetAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentAmount => $composableBuilder(
    column: $table.currentAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monthlyAllocation => $composableBuilder(
    column: $table.monthlyAllocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deadline => $composableBuilder(
    column: $table.deadline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAutoDeduct => $composableBuilder(
    column: $table.isAutoDeduct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> goalContributionsTableRefs(
    Expression<bool> Function($$GoalContributionsTableTableFilterComposer f) f,
  ) {
    final $$GoalContributionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.goalContributionsTable,
          getReferencedColumn: (t) => t.goalId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GoalContributionsTableTableFilterComposer(
                $db: $db,
                $table: $db.goalContributionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> suppliesTableRefs(
    Expression<bool> Function($$SuppliesTableTableFilterComposer f) f,
  ) {
    final $$SuppliesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.suppliesTable,
      getReferencedColumn: (t) => t.linkedGoalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliesTableTableFilterComposer(
            $db: $db,
            $table: $db.suppliesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GoalsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $GoalsTableTable> {
  $$GoalsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetAmount => $composableBuilder(
    column: $table.targetAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentAmount => $composableBuilder(
    column: $table.currentAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyAllocation => $composableBuilder(
    column: $table.monthlyAllocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deadline => $composableBuilder(
    column: $table.deadline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAutoDeduct => $composableBuilder(
    column: $table.isAutoDeduct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GoalsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $GoalsTableTable> {
  $$GoalsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<double> get targetAmount => $composableBuilder(
    column: $table.targetAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentAmount => $composableBuilder(
    column: $table.currentAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<double> get monthlyAllocation => $composableBuilder(
    column: $table.monthlyAllocation,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deadline =>
      $composableBuilder(column: $table.deadline, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get isAutoDeduct => $composableBuilder(
    column: $table.isAutoDeduct,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> goalContributionsTableRefs<T extends Object>(
    Expression<T> Function($$GoalContributionsTableTableAnnotationComposer a) f,
  ) {
    final $$GoalContributionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.goalContributionsTable,
          getReferencedColumn: (t) => t.goalId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GoalContributionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.goalContributionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> suppliesTableRefs<T extends Object>(
    Expression<T> Function($$SuppliesTableTableAnnotationComposer a) f,
  ) {
    final $$SuppliesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.suppliesTable,
      getReferencedColumn: (t) => t.linkedGoalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GoalsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GoalsTableTable,
          GoalsTableData,
          $$GoalsTableTableFilterComposer,
          $$GoalsTableTableOrderingComposer,
          $$GoalsTableTableAnnotationComposer,
          $$GoalsTableTableCreateCompanionBuilder,
          $$GoalsTableTableUpdateCompanionBuilder,
          (GoalsTableData, $$GoalsTableTableReferences),
          GoalsTableData,
          PrefetchHooks Function({
            bool goalContributionsTableRefs,
            bool suppliesTableRefs,
          })
        > {
  $$GoalsTableTableTableManager(_$AppDatabase db, $GoalsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GoalsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<double> targetAmount = const Value.absent(),
                Value<double> currentAmount = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<double> monthlyAllocation = const Value.absent(),
                Value<DateTime?> deadline = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<bool> isAutoDeduct = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => GoalsTableCompanion(
                id: id,
                name: name,
                icon: icon,
                colorHex: colorHex,
                targetAmount: targetAmount,
                currentAmount: currentAmount,
                priority: priority,
                monthlyAllocation: monthlyAllocation,
                deadline: deadline,
                type: type,
                isAutoDeduct: isAutoDeduct,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String icon,
                required String colorHex,
                required double targetAmount,
                Value<double> currentAmount = const Value.absent(),
                required int priority,
                Value<double> monthlyAllocation = const Value.absent(),
                Value<DateTime?> deadline = const Value.absent(),
                required String type,
                Value<bool> isAutoDeduct = const Value.absent(),
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
              }) => GoalsTableCompanion.insert(
                id: id,
                name: name,
                icon: icon,
                colorHex: colorHex,
                targetAmount: targetAmount,
                currentAmount: currentAmount,
                priority: priority,
                monthlyAllocation: monthlyAllocation,
                deadline: deadline,
                type: type,
                isAutoDeduct: isAutoDeduct,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$GoalsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                goalContributionsTableRefs = false,
                suppliesTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (goalContributionsTableRefs) db.goalContributionsTable,
                    if (suppliesTableRefs) db.suppliesTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (goalContributionsTableRefs)
                        await $_getPrefetchedData<
                          GoalsTableData,
                          $GoalsTableTable,
                          GoalContributionsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$GoalsTableTableReferences
                              ._goalContributionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GoalsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).goalContributionsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.goalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (suppliesTableRefs)
                        await $_getPrefetchedData<
                          GoalsTableData,
                          $GoalsTableTable,
                          SuppliesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$GoalsTableTableReferences
                              ._suppliesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GoalsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).suppliesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.linkedGoalId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$GoalsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GoalsTableTable,
      GoalsTableData,
      $$GoalsTableTableFilterComposer,
      $$GoalsTableTableOrderingComposer,
      $$GoalsTableTableAnnotationComposer,
      $$GoalsTableTableCreateCompanionBuilder,
      $$GoalsTableTableUpdateCompanionBuilder,
      (GoalsTableData, $$GoalsTableTableReferences),
      GoalsTableData,
      PrefetchHooks Function({
        bool goalContributionsTableRefs,
        bool suppliesTableRefs,
      })
    >;
typedef $$GoalContributionsTableTableCreateCompanionBuilder =
    GoalContributionsTableCompanion Function({
      Value<int> id,
      required int goalId,
      required double amount,
      required DateTime date,
      required String source,
    });
typedef $$GoalContributionsTableTableUpdateCompanionBuilder =
    GoalContributionsTableCompanion Function({
      Value<int> id,
      Value<int> goalId,
      Value<double> amount,
      Value<DateTime> date,
      Value<String> source,
    });

final class $$GoalContributionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $GoalContributionsTableTable,
          GoalContributionsTableData
        > {
  $$GoalContributionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GoalsTableTable _goalIdTable(_$AppDatabase db) => db.goalsTable
      .createAlias('goal_contributions_table__goal_id__goals_table__id');

  $$GoalsTableTableProcessedTableManager get goalId {
    final $_column = $_itemColumn<int>('goal_id')!;

    final manager = $$GoalsTableTableTableManager(
      $_db,
      $_db.goalsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_goalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GoalContributionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $GoalContributionsTableTable> {
  $$GoalContributionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  $$GoalsTableTableFilterComposer get goalId {
    final $$GoalsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goalsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableTableFilterComposer(
            $db: $db,
            $table: $db.goalsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalContributionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $GoalContributionsTableTable> {
  $$GoalContributionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  $$GoalsTableTableOrderingComposer get goalId {
    final $$GoalsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goalsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableTableOrderingComposer(
            $db: $db,
            $table: $db.goalsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalContributionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $GoalContributionsTableTable> {
  $$GoalContributionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  $$GoalsTableTableAnnotationComposer get goalId {
    final $$GoalsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.goalsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.goalsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalContributionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GoalContributionsTableTable,
          GoalContributionsTableData,
          $$GoalContributionsTableTableFilterComposer,
          $$GoalContributionsTableTableOrderingComposer,
          $$GoalContributionsTableTableAnnotationComposer,
          $$GoalContributionsTableTableCreateCompanionBuilder,
          $$GoalContributionsTableTableUpdateCompanionBuilder,
          (GoalContributionsTableData, $$GoalContributionsTableTableReferences),
          GoalContributionsTableData,
          PrefetchHooks Function({bool goalId})
        > {
  $$GoalContributionsTableTableTableManager(
    _$AppDatabase db,
    $GoalContributionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalContributionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$GoalContributionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GoalContributionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> goalId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> source = const Value.absent(),
              }) => GoalContributionsTableCompanion(
                id: id,
                goalId: goalId,
                amount: amount,
                date: date,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int goalId,
                required double amount,
                required DateTime date,
                required String source,
              }) => GoalContributionsTableCompanion.insert(
                id: id,
                goalId: goalId,
                amount: amount,
                date: date,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$GoalContributionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({goalId = false}) {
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
                    if (goalId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.goalId,
                                referencedTable:
                                    $$GoalContributionsTableTableReferences
                                        ._goalIdTable(db),
                                referencedColumn:
                                    $$GoalContributionsTableTableReferences
                                        ._goalIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$GoalContributionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GoalContributionsTableTable,
      GoalContributionsTableData,
      $$GoalContributionsTableTableFilterComposer,
      $$GoalContributionsTableTableOrderingComposer,
      $$GoalContributionsTableTableAnnotationComposer,
      $$GoalContributionsTableTableCreateCompanionBuilder,
      $$GoalContributionsTableTableUpdateCompanionBuilder,
      (GoalContributionsTableData, $$GoalContributionsTableTableReferences),
      GoalContributionsTableData,
      PrefetchHooks Function({bool goalId})
    >;
typedef $$SuppliesTableTableCreateCompanionBuilder =
    SuppliesTableCompanion Function({
      Value<int> id,
      required String name,
      required String category,
      required double cost,
      required String recurrence,
      Value<DateTime?> nextDueDate,
      Value<DateTime?> lastPaidDate,
      Value<bool> isActive,
      Value<bool> isAutoDeduct,
      Value<int?> linkedGoalId,
      Value<String?> notes,
    });
typedef $$SuppliesTableTableUpdateCompanionBuilder =
    SuppliesTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> category,
      Value<double> cost,
      Value<String> recurrence,
      Value<DateTime?> nextDueDate,
      Value<DateTime?> lastPaidDate,
      Value<bool> isActive,
      Value<bool> isAutoDeduct,
      Value<int?> linkedGoalId,
      Value<String?> notes,
    });

final class $$SuppliesTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $SuppliesTableTable, SuppliesTableData> {
  $$SuppliesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GoalsTableTable _linkedGoalIdTable(_$AppDatabase db) => db.goalsTable
      .createAlias('supplies_table__linked_goal_id__goals_table__id');

  $$GoalsTableTableProcessedTableManager? get linkedGoalId {
    final $_column = $_itemColumn<int>('linked_goal_id');
    if ($_column == null) return null;
    final manager = $$GoalsTableTableTableManager(
      $_db,
      $_db.goalsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_linkedGoalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SuppliesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SuppliesTableTable> {
  $$SuppliesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPaidDate => $composableBuilder(
    column: $table.lastPaidDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAutoDeduct => $composableBuilder(
    column: $table.isAutoDeduct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$GoalsTableTableFilterComposer get linkedGoalId {
    final $$GoalsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedGoalId,
      referencedTable: $db.goalsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableTableFilterComposer(
            $db: $db,
            $table: $db.goalsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SuppliesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SuppliesTableTable> {
  $$SuppliesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPaidDate => $composableBuilder(
    column: $table.lastPaidDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAutoDeduct => $composableBuilder(
    column: $table.isAutoDeduct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$GoalsTableTableOrderingComposer get linkedGoalId {
    final $$GoalsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedGoalId,
      referencedTable: $db.goalsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableTableOrderingComposer(
            $db: $db,
            $table: $db.goalsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SuppliesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SuppliesTableTable> {
  $$SuppliesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => column);

  GeneratedColumn<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPaidDate => $composableBuilder(
    column: $table.lastPaidDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get isAutoDeduct => $composableBuilder(
    column: $table.isAutoDeduct,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$GoalsTableTableAnnotationComposer get linkedGoalId {
    final $$GoalsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedGoalId,
      referencedTable: $db.goalsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.goalsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SuppliesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SuppliesTableTable,
          SuppliesTableData,
          $$SuppliesTableTableFilterComposer,
          $$SuppliesTableTableOrderingComposer,
          $$SuppliesTableTableAnnotationComposer,
          $$SuppliesTableTableCreateCompanionBuilder,
          $$SuppliesTableTableUpdateCompanionBuilder,
          (SuppliesTableData, $$SuppliesTableTableReferences),
          SuppliesTableData,
          PrefetchHooks Function({bool linkedGoalId})
        > {
  $$SuppliesTableTableTableManager(_$AppDatabase db, $SuppliesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SuppliesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SuppliesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SuppliesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<double> cost = const Value.absent(),
                Value<String> recurrence = const Value.absent(),
                Value<DateTime?> nextDueDate = const Value.absent(),
                Value<DateTime?> lastPaidDate = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isAutoDeduct = const Value.absent(),
                Value<int?> linkedGoalId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => SuppliesTableCompanion(
                id: id,
                name: name,
                category: category,
                cost: cost,
                recurrence: recurrence,
                nextDueDate: nextDueDate,
                lastPaidDate: lastPaidDate,
                isActive: isActive,
                isAutoDeduct: isAutoDeduct,
                linkedGoalId: linkedGoalId,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String category,
                required double cost,
                required String recurrence,
                Value<DateTime?> nextDueDate = const Value.absent(),
                Value<DateTime?> lastPaidDate = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isAutoDeduct = const Value.absent(),
                Value<int?> linkedGoalId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => SuppliesTableCompanion.insert(
                id: id,
                name: name,
                category: category,
                cost: cost,
                recurrence: recurrence,
                nextDueDate: nextDueDate,
                lastPaidDate: lastPaidDate,
                isActive: isActive,
                isAutoDeduct: isAutoDeduct,
                linkedGoalId: linkedGoalId,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SuppliesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({linkedGoalId = false}) {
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
                    if (linkedGoalId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.linkedGoalId,
                                referencedTable: $$SuppliesTableTableReferences
                                    ._linkedGoalIdTable(db),
                                referencedColumn: $$SuppliesTableTableReferences
                                    ._linkedGoalIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$SuppliesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SuppliesTableTable,
      SuppliesTableData,
      $$SuppliesTableTableFilterComposer,
      $$SuppliesTableTableOrderingComposer,
      $$SuppliesTableTableAnnotationComposer,
      $$SuppliesTableTableCreateCompanionBuilder,
      $$SuppliesTableTableUpdateCompanionBuilder,
      (SuppliesTableData, $$SuppliesTableTableReferences),
      SuppliesTableData,
      PrefetchHooks Function({bool linkedGoalId})
    >;
typedef $$SalaryDistributionsTableTableCreateCompanionBuilder =
    SalaryDistributionsTableCompanion Function({
      Value<int> id,
      required DateTime distributionDate,
      required double totalSalary,
      required double totalDebts,
      required double totalGoals,
      required double totalSupplies,
      required double freeBalance,
      required String detailsJson,
    });
typedef $$SalaryDistributionsTableTableUpdateCompanionBuilder =
    SalaryDistributionsTableCompanion Function({
      Value<int> id,
      Value<DateTime> distributionDate,
      Value<double> totalSalary,
      Value<double> totalDebts,
      Value<double> totalGoals,
      Value<double> totalSupplies,
      Value<double> freeBalance,
      Value<String> detailsJson,
    });

class $$SalaryDistributionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SalaryDistributionsTableTable> {
  $$SalaryDistributionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get distributionDate => $composableBuilder(
    column: $table.distributionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalSalary => $composableBuilder(
    column: $table.totalSalary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalDebts => $composableBuilder(
    column: $table.totalDebts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalGoals => $composableBuilder(
    column: $table.totalGoals,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalSupplies => $composableBuilder(
    column: $table.totalSupplies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get freeBalance => $composableBuilder(
    column: $table.freeBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detailsJson => $composableBuilder(
    column: $table.detailsJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SalaryDistributionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SalaryDistributionsTableTable> {
  $$SalaryDistributionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get distributionDate => $composableBuilder(
    column: $table.distributionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalSalary => $composableBuilder(
    column: $table.totalSalary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalDebts => $composableBuilder(
    column: $table.totalDebts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalGoals => $composableBuilder(
    column: $table.totalGoals,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalSupplies => $composableBuilder(
    column: $table.totalSupplies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get freeBalance => $composableBuilder(
    column: $table.freeBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detailsJson => $composableBuilder(
    column: $table.detailsJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SalaryDistributionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalaryDistributionsTableTable> {
  $$SalaryDistributionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get distributionDate => $composableBuilder(
    column: $table.distributionDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalSalary => $composableBuilder(
    column: $table.totalSalary,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalDebts => $composableBuilder(
    column: $table.totalDebts,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalGoals => $composableBuilder(
    column: $table.totalGoals,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalSupplies => $composableBuilder(
    column: $table.totalSupplies,
    builder: (column) => column,
  );

  GeneratedColumn<double> get freeBalance => $composableBuilder(
    column: $table.freeBalance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get detailsJson => $composableBuilder(
    column: $table.detailsJson,
    builder: (column) => column,
  );
}

class $$SalaryDistributionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalaryDistributionsTableTable,
          SalaryDistributionsTableData,
          $$SalaryDistributionsTableTableFilterComposer,
          $$SalaryDistributionsTableTableOrderingComposer,
          $$SalaryDistributionsTableTableAnnotationComposer,
          $$SalaryDistributionsTableTableCreateCompanionBuilder,
          $$SalaryDistributionsTableTableUpdateCompanionBuilder,
          (
            SalaryDistributionsTableData,
            BaseReferences<
              _$AppDatabase,
              $SalaryDistributionsTableTable,
              SalaryDistributionsTableData
            >,
          ),
          SalaryDistributionsTableData,
          PrefetchHooks Function()
        > {
  $$SalaryDistributionsTableTableTableManager(
    _$AppDatabase db,
    $SalaryDistributionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalaryDistributionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SalaryDistributionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SalaryDistributionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> distributionDate = const Value.absent(),
                Value<double> totalSalary = const Value.absent(),
                Value<double> totalDebts = const Value.absent(),
                Value<double> totalGoals = const Value.absent(),
                Value<double> totalSupplies = const Value.absent(),
                Value<double> freeBalance = const Value.absent(),
                Value<String> detailsJson = const Value.absent(),
              }) => SalaryDistributionsTableCompanion(
                id: id,
                distributionDate: distributionDate,
                totalSalary: totalSalary,
                totalDebts: totalDebts,
                totalGoals: totalGoals,
                totalSupplies: totalSupplies,
                freeBalance: freeBalance,
                detailsJson: detailsJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime distributionDate,
                required double totalSalary,
                required double totalDebts,
                required double totalGoals,
                required double totalSupplies,
                required double freeBalance,
                required String detailsJson,
              }) => SalaryDistributionsTableCompanion.insert(
                id: id,
                distributionDate: distributionDate,
                totalSalary: totalSalary,
                totalDebts: totalDebts,
                totalGoals: totalGoals,
                totalSupplies: totalSupplies,
                freeBalance: freeBalance,
                detailsJson: detailsJson,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SalaryDistributionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalaryDistributionsTableTable,
      SalaryDistributionsTableData,
      $$SalaryDistributionsTableTableFilterComposer,
      $$SalaryDistributionsTableTableOrderingComposer,
      $$SalaryDistributionsTableTableAnnotationComposer,
      $$SalaryDistributionsTableTableCreateCompanionBuilder,
      $$SalaryDistributionsTableTableUpdateCompanionBuilder,
      (
        SalaryDistributionsTableData,
        BaseReferences<
          _$AppDatabase,
          $SalaryDistributionsTableTable,
          SalaryDistributionsTableData
        >,
      ),
      SalaryDistributionsTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TransactionsTableTableTableManager get transactionsTable =>
      $$TransactionsTableTableTableManager(_db, _db.transactionsTable);
  $$IncomeSourcesTableTableTableManager get incomeSourcesTable =>
      $$IncomeSourcesTableTableTableManager(_db, _db.incomeSourcesTable);
  $$DebtsTableTableTableManager get debtsTable =>
      $$DebtsTableTableTableManager(_db, _db.debtsTable);
  $$InstallmentPaymentsTableTableTableManager get installmentPaymentsTable =>
      $$InstallmentPaymentsTableTableTableManager(
        _db,
        _db.installmentPaymentsTable,
      );
  $$MonthlyBudgetTableTableTableManager get monthlyBudgetTable =>
      $$MonthlyBudgetTableTableTableManager(_db, _db.monthlyBudgetTable);
  $$CategoryBudgetTableTableTableManager get categoryBudgetTable =>
      $$CategoryBudgetTableTableTableManager(_db, _db.categoryBudgetTable);
  $$GoalsTableTableTableManager get goalsTable =>
      $$GoalsTableTableTableManager(_db, _db.goalsTable);
  $$GoalContributionsTableTableTableManager get goalContributionsTable =>
      $$GoalContributionsTableTableTableManager(
        _db,
        _db.goalContributionsTable,
      );
  $$SuppliesTableTableTableManager get suppliesTable =>
      $$SuppliesTableTableTableManager(_db, _db.suppliesTable);
  $$SalaryDistributionsTableTableTableManager get salaryDistributionsTable =>
      $$SalaryDistributionsTableTableTableManager(
        _db,
        _db.salaryDistributionsTable,
      );
}
