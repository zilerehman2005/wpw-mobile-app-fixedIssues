library globals;

import 'dart:io';

import 'package:intl/intl.dart';

const String API_URL = 'https://staging.api.wepaintwell.com/v1';

int serviceId = 0;
String measure = 'm2';
double apartmentSize = 0.0;
dynamic numberOfBedrooms = 0;
String startDate = '';
String projectLocation = '';
String serviceType = 'internal';
String description = '';
bool isEmpty = true;
bool wallRemainLight = false;

String servicePathImage = '';
String serviceBgColor = '';
String serviceName = '';
String numberOfCoats = '';
String paintQuality = '';
String amountOfColor = 'One';
String wallCondition = 'Average';
dynamic packagePrice = 0;
dynamic packagePriceTTC = 0;
dynamic tva = 0;
dynamic numberOfCoatsPrice = 0;
dynamic paintQualityPrice = 0;
dynamic amountOfColorsPrice = 0;
dynamic wallConditionPrice = 0;

Map<String, dynamic>? estimate;
String choosedPackage = 'entry';
dynamic colorPalette;

String choosedPalette = '';

bool entryPackageOpened = false;
bool intermediatePackageOpened = false;
bool advancedPackageOpened = false;

dynamic basePrice = 0;

List<Map<String, String>> selectedColors = [];
List<String> selectedColorsCode = ['#FFFFFF'];

List<Map<String, String>> entrySelectedColors = [];
List<String> entrySelectedColorsCode = ['#FFFFFF'];
List<Map<String, String>> intermediateSelectedColors = [];
List<String> intermediateSelectedColorsCode = ['#FFFFFF'];
List<Map<String, String>> advancedSelectedColors = [];
List<String> advancedSelectedColorsCode = ['#FFFFFF'];
int? colorIndex;

String name = '';
String phone = '';
String email = '';
String address = '';

List<File> mediaFiles = [];
List<File> permitFiles = [];

int orderId = 0;
dynamic orderReference = '';
var priceFormatter = NumberFormat('#,##0.##', 'en_US');


class AppGlobal {
  static String lang='en';
  ///Local URL
  // static String baseUrl = 'http://192.168.100.26:5000/api/';

  ///Live URL
  static String baseUrl = 'https://warrantyapi.thecbt.live/api/v1/';
  static String fcmToken = '';
  static String token = '';
}