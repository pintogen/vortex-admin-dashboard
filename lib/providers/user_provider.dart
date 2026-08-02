import 'package:flutter/material.dart';

import '../data/mock/mock_users.dart';
import '../data/models/user_model.dart';

class UserProvider extends ChangeNotifier {
  final List<UserModel> _allUsers = List.from(mockUsers);

  List<UserModel> users = List.from(mockUsers);

  String _searchQuery = '';
  String _selectedRole = 'All';
  String _selectedStatus = 'All';

  void searchUsers(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void filterByRole(String role) {
    _selectedRole = role;
    _applyFilters();
  }

  void filterByStatus(String status) {
    _selectedStatus = status;
    _applyFilters();
  }

  void _applyFilters() {
    users = _allUsers.where((user) {
      final matchesSearch =
          user.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          user.email.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          user.role.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesRole =
          _selectedRole == 'All' || user.role == _selectedRole;

      final matchesStatus =
          _selectedStatus == 'All' || user.status == _selectedStatus;

      return matchesSearch && matchesRole && matchesStatus;
    }).toList();

    notifyListeners();
  }

  void addUser(UserModel user) {
    _allUsers.add(user);
    _applyFilters();
  }

  void deleteUser(UserModel user) {
    _allUsers.remove(user);
    _applyFilters();
  }

  void updateUser(
    UserModel oldUser,
    UserModel updatedUser,
  ) {
    final index = _allUsers.indexOf(oldUser);

    if (index != -1) {
      _allUsers[index] = updatedUser;
      _applyFilters();
    }
  }
}