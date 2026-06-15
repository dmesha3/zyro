class ApiEndpoints {
  const ApiEndpoints._();

  static const exists = 'auth/exists';
  static const requestOtp = 'auth/register/request-otp';
  static const verifyOtp = 'auth/register/verify-otp';
  static const setupPin = 'auth/setup-pin';
  static const login = 'auth/login';
  static const refreshToken = 'auth/refresh-token';
  static const logout = 'auth/logout';
  static const dashboard = 'dashboard';
  static const wallets = 'wallets';
  static const cards = 'cards';
  static const transferPreview = 'transfers/preview';
  static const transferConfirm = 'transfers/confirm';
  static const paymentPreview = 'payments/preview';
  static const paymentConfirm = 'payments/confirm';
  static const transactions = 'transactions';
  static const statisticsSummary = 'statistics/summary';
  static const statisticsCategories = 'statistics/categories';
  static const statisticsCashflow = 'statistics/cashflow';
}
