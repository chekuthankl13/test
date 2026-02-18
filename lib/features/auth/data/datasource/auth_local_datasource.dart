import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../model/user_model.dart';

abstract class AuthLocalDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String name, String email, String password);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Future<bool> isLoggedIn();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final Box _usersBox;
  final Box _sessionBox;
  final Uuid _uuid;

  AuthLocalDataSourceImpl({
    required Box usersBox,
    required Box sessionBox,
  })  : _usersBox = usersBox,
        _sessionBox = sessionBox,
        _uuid = const Uuid();

  static const List<String> _avatarColors = [
    '#6C5CE7',
    '#00CEC9',
    '#FF6B6B',
    '#FDAA5D',
    '#00B894',
    '#E84393',
    '#74B9FF',
    '#A29BFE',
  ];

  @override
  Future<UserModel> login(String email, String password) async {
    final users = _usersBox.values.toList();

    for (final userData in users) {
      final map = Map<dynamic, dynamic>.from(userData as Map);
      if (map['email'] == email && map['password'] == password) {
        final user = UserModel.fromMap(map);
        await _sessionBox.put(
            AppConstants.currentUserKey, user.id);
        await _sessionBox.put(AppConstants.isLoggedInKey, true);
        return user;
      }
    }

    throw const AuthException('Invalid email or password');
  }

  @override
  Future<UserModel> register(
      String name, String email, String password) async {
    final users = _usersBox.values.toList();
    for (final userData in users) {
      final map = Map<dynamic, dynamic>.from(userData as Map);
      if (map['email'] == email) {
        throw const AuthException('An account with this email already exists');
      }
    }

    final id = _uuid.v4();
    final colorIndex = users.length % _avatarColors.length;
    final user = UserModel(
      id: id,
      name: name,
      email: email,
      avatarColor: _avatarColors[colorIndex],
      createdAt: DateTime.now(),
    );

    final data = user.toMap();
    data['password'] = password;
    await _usersBox.put(id, data);

    await _sessionBox.put(AppConstants.currentUserKey, id);
    await _sessionBox.put(AppConstants.isLoggedInKey, true);

    return user;
  }

  @override
  Future<void> logout() async {
    await _sessionBox.delete(AppConstants.currentUserKey);
    await _sessionBox.put(AppConstants.isLoggedInKey, false);
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final userId =
        _sessionBox.get(AppConstants.currentUserKey) as String?;
    if (userId == null) return null;

    final userData = _usersBox.get(userId);
    if (userData == null) return null;

    return UserModel.fromMap(Map<dynamic, dynamic>.from(userData as Map));
  }

  @override
  Future<bool> isLoggedIn() async {
    return _sessionBox.get(AppConstants.isLoggedInKey, defaultValue: false)
        as bool;
  }
}
