import '../models/user_model.dart';

final List<UserModel> mockUsers = [
  UserModel(
    name: 'John Doe',
    email: 'john@vortex.com',
    role: 'Admin',
    status: 'Active',
  ),
  UserModel(
    name: 'Sarah Lee',
    email: 'sarah@vortex.com',
    role: 'Manager',
    status: 'Active',
  ),
  UserModel(
    name: 'David Smith',
    email: 'david@vortex.com',
    role: 'Editor',
    status: 'Inactive',
  ),
  UserModel(
    name: 'Grace Wilson',
    email: 'grace@vortex.com',
    role: 'Viewer',
    status: 'Active',
  ),
  UserModel(
    name: 'Michael Johnson',
    email: 'michael@vortex.com',
    role: 'Manager',
    status: 'Pending',
  ),
];