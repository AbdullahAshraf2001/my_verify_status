class EndPoint {
  static String baseUrl = 'https://ims-api.dev.originsysglobal.com/api';

  static String verifyStatusScan(String itemCode) =>
      "$baseUrl/verify-status/$itemCode";
}