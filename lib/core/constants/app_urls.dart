class AppUrls {
  AppUrls._();
  static const refreshToken = '/refreshToken';
  static const login = '/login';
  static const register = '/register';
  static const resetPassword = '/reset-password';
  static const forgotPassword = '/forgot-password';
  static const verifyOtp = '/verify-otp';
  static const deleteAccount = '/auth/delete-account';
  static const getUserDetailById = '/getUserById';
  static const deletePlant = '/deletePlant';
  static const String deleteUser = '/deleteUserById';
  static const deleteDevice = '/deleteDevice';
  static const updateNotificationPreference = "/updateNotificationPreference";
  static const updateUser = '/update_user';
  static const addDevice = '/addDevice';
  static const notificationList = '/notificationList';
  static const getPlantsAlerts = '/getPlantsAlerts';
  static const getAlertsSummary = '/getAlertsSummary';
  static const getNotificationPreference = "/getNotificationPreference";
  static const getDeviceListOfPlant = '/getDeviceListOfPlant';
  static const getDeviceByGoodsID = '/getDeviceBySn';
  static const getDeviceDetails = '/getDeviceDetails';
  static const getDeviceGenerator = '/generator';
  static const String getPlantFlowDiagram = '/getPlantFlowDiagram';
  static const String getDeviceFlowDiagram = '/getDeviceFlowDiagram';
  static const userListRole = '/user_list?role=';
  static const addPlant = '/createPlant';
  static const getDashboardCount = '/getDashboardCount';
  static const getAnalyticsCount = '/getAnalyticsCount';
  static const updatePlant = '/updatePlant';
  static const getPlantById = '/getPlantById';
  static const plantList = "/getAllPlants";
  static const getPlantAnalytics = "/getAnalyticsCount";
  static const checkDevice = "/checkDevice";
  static const activityLog = "/activityLog";
  static const activityAnalytics = "/analytics/activity-over-time";
  static const statesActivity = "/analytics/activity-by-log-type";
  static const uploadImage = '/upload_files';
  static const getPlantOverView = '/plantOverview';
  // Remote Settings
  static const getRegisterMap = '/modbus/register-map';
  // static const getRemoteSettingsValues = '/modbus/sn'; // append /:memberId/read
  // static const getRemoteSettingsValues = '/modbus/register-map'; // append /:memberId/read
  static const setRemoteSettings = '/modbus/sn'; // append /:memberId/write
  static const deviceList = '/getAllDeviceList';
  static const allUserList = '/getAllUsers';
  static const deviceOverview = '/analytics/device-overview';
  static const deviceMonthlyGraph = '/analytics/device-monthly-graph';
  //firmware
  static const uploadFirmWare = '/uploadFirmware';
  //session
  static const getActiveSession = '/get-active-sessions';
  static const logOutAllSession = '/logout-all-devices';
  static const logOutCurrent = '/logout-device';
  // Reporting / Device Reports
  static const getDeviceSNList = '/SnList';
  static const getDeviceReport = '/deviceReport';
  static const exportReport = '/deviceReport/export';
  //third party
  static const signatureUrl = '/OpenAPI/v1/Openapi/getSign';
  static const plantOverViewGraphUrl = '/redirection/getV1000Line';
  static const deviceGraphUrl = '/redirection/getHybridLine';
  static const batteryGraphUrl = '/redirection/getBatteryDeviceData';
  static const getBatteryDetailUrl = '/getBatteryDetail';
  static const getAlertPlantUrl = '/redirection/getLogInfo';
  static const batteryHistoricalGraphUrl = '/getBatteryHistoricalGraph';
}
