class ApiEndpoints {
  const ApiEndpoints._();

  static const requestOtp = '/api/v1/auth/request-otp';
  static const verifyOtp = '/api/v1/auth/verify-otp';
  static const setupPin = '/api/v1/auth/setup-pin';
  static const login = '/api/v1/auth/login';
  static const refreshToken = '/api/v1/auth/refresh-token';
  static const logout = '/api/v1/auth/logout';
  static const dashboard = '/api/v1/dashboard';
  static const wallets = '/api/v1/wallets';
  static const cards = '/api/v1/cards';
  static const transferPreview = '/api/v1/transfers/preview';
  static const transferConfirm = '/api/v1/transfers/confirm';
  static const paymentPreview = '/api/v1/payments/preview';
  static const paymentConfirm = '/api/v1/payments/confirm';
  static const transactions = '/api/v1/transactions';
  static const statisticsSummary = '/api/v1/statistics/summary';
  static const statisticsCategories = '/api/v1/statistics/categories';
  static const statisticsCashflow = '/api/v1/statistics/cashflow';
}
