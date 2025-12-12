import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../styles/app_images.dart';

// Lazy getters to ensure dotenv is loaded before accessing values
String get baseUrl => "https://sacron-backend.devstagearea.com";
String get apiUrl => "https://sacron-backend.devstagearea.com/api";
String get localApiUrl => "http://192.168.18.40:5000/api";
String get thirdPartyBaseUrl => dotenv.env['THIRD_PARTY_BASE_URL'] ?? "http://www.cloudinverter.net/dist/server/api/CodeIgniter/index.php";
String get thirdPartyBaseUrl2 => dotenv.env['THIRD_PARTY_BASE_URL2'] ?? "https://eu.uzenergy-portal.com";
const defaultUser = AppImages.dummyUser;
String get googleMapKey => dotenv.env['GOOGLE_MAP_KEY'] ?? 'AIzaSyB8HAul4vIiKkXgT7D_7WizIJTU0oWsCF8';


//WEB CODE

