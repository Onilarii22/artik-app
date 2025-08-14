// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 0;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      id: fields[0] as String,
      firstname: fields[1] as String,
      lastname: fields[2] as String,
      phone: fields[4] as String,
      email: fields[3] as String,
      npi: fields[5] as String?,
      location: fields[6] as String?,
      rccm: fields[7] as String?,
      role: fields[8] as UserRole,
      status: fields[9] as String,
      categoryId: fields[10] as String?,
      emailVerified: fields[11] as bool,
      emailVerifiedAt: fields[12] as DateTime?,
      createdAt: fields[13] as DateTime?,
      updatedAt: fields[14] as DateTime?,
      deletedAt: fields[15] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.firstname)
      ..writeByte(2)
      ..write(obj.lastname)
      ..writeByte(3)
      ..write(obj.email)
      ..writeByte(4)
      ..write(obj.phone)
      ..writeByte(5)
      ..write(obj.npi)
      ..writeByte(6)
      ..write(obj.location)
      ..writeByte(7)
      ..write(obj.rccm)
      ..writeByte(8)
      ..write(obj.role)
      ..writeByte(9)
      ..write(obj.status)
      ..writeByte(10)
      ..write(obj.categoryId)
      ..writeByte(11)
      ..write(obj.emailVerified)
      ..writeByte(12)
      ..write(obj.emailVerifiedAt)
      ..writeByte(13)
      ..write(obj.createdAt)
      ..writeByte(14)
      ..write(obj.updatedAt)
      ..writeByte(15)
      ..write(obj.deletedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['id'] as String,
      firstname: json['firstname'] as String,
      lastname: json['lastname'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      npi: json['npi'] as String?,
      location: json['location'] as String?,
      rccm: json['rccm'] as String?,
      role: $enumDecode(_$UserRoleEnumMap, json['role']),
      status: json['status'] as String,
      categoryId: json['categoryId'] as String?,
      emailVerified: json['emailVerified'] as bool? ?? false,
      emailVerifiedAt: json['emailVerifiedAt'] == null
          ? null
          : DateTime.parse(json['emailVerifiedAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'firstname': instance.firstname,
      'lastname': instance.lastname,
      'email': instance.email,
      'phone': instance.phone,
      'npi': instance.npi,
      'location': instance.location,
      'rccm': instance.rccm,
      'role': _$UserRoleEnumMap[instance.role]!,
      'status': instance.status,
      'categoryId': instance.categoryId,
      'emailVerified': instance.emailVerified,
      'emailVerifiedAt': instance.emailVerifiedAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };

const _$UserRoleEnumMap = {
  UserRole.CLIENT: 'CLIENT',
  UserRole.SUPERADMIN: 'SUPERADMIN',
  UserRole.ARTISAN: 'ARTISAN',
};
