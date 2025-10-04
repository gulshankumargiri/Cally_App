class Endpoints {
  static const baseUrl = "https://mock-api.calleyacd.com/api/auth";

  static const register = "$baseUrl/register";
  static const sendOtp = "$baseUrl/send-otp";
  static const login = "$baseUrl/login";
  static const verifyOtp = "$baseUrl/verify-otp";

  static String list(String userId) =>
      "https://mock-api.calleyacd.com/api/list?userId=$userId";

  static String listDetail(String id) =>
      "https://mock-api.calleyacd.com/api/list/$id";
}
