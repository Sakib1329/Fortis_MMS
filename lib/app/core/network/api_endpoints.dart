class ApiEndpoints {
  ApiEndpoints._();

  // Auth & Security (Fortis MMS)
  static const String login = 'Security/Login';
  static const String sendMailOtp = 'Security/SendMailOtp';
  static const String createPassword = 'Security/CreatePassword';
  static const String changePassword = 'Security/ChangePassword';
  static const String userMenu = 'Security/GetUserMenu';
  static const String refreshToken = 'Security/RefreshToken';
  
  // Stored Procedure APIs
  static const String crudBySp = 'api/MasterData/CrudBySp';
  static const String crudSubmit = 'api/MasterData/Crud/Submit';
  static const String paginatedDataBySp = 'api/MasterData/CrudBySp/PaginatedDataBySp';

  // Legacy/Default Boilerplate Paths (Retained if needed)
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String forgotPassword = '/auth/forgot-password';
  static const String profile = '/user/profile';
  static const String updateProfile = '/user/profile';
}
