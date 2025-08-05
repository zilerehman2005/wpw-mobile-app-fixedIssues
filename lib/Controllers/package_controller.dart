import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:wpw/Models/Service.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Services/order_service.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Services/stripe_service.dart';
import 'package:wpw/styles.dart';
import 'package:wpw/utils.dart';

class PackageController extends ChangeNotifier {
  OrderService orderService = OrderService();
  ApiService apiService = ApiService();
  PreferenceService preferenceService = PreferenceService();
  Utils utils = Utils();
  dynamic _service;
  bool _showAll = false;
  String _serviceType = 'internal';
  dynamic _numberOfBedRooms = 0;
  String _startDate = '';
  String _projectLocation = '';
  bool _wallRemainLight = true;
  bool _emptyProperty = true;
  bool _paintCeiling = true;
  dynamic _estimation;
  double _apartmentSize = 0;
  String _measure = 'sqm';
  String _choosedPackage = '';
  String _name = '';
  String _phoneNumber = '';
  String _email = '';
  String _address = '';
  int _locationId = 0;
  List<String> _location_areas = [];
  List<Map<String, Color>> _entryColors = [
    {'White': Colors.white}
  ];
  List<Map<String, Color>> _intermediateColors = [
    {'White': Colors.white}
  ];
  List<Map<String, Color>> _advancedColors = [
    {'White': Colors.white}
  ];

  int _colorToTake = 1;

  dynamic _colorPalette;

  dynamic _recommendedColors;

  dynamic get service => _service;

  dynamic get serviceType => _serviceType;

  dynamic get numberOfBedrooms => _numberOfBedRooms;
  dynamic get projectLocation => _projectLocation;

  dynamic get startDate => _startDate;

  dynamic get wallRemainLight => _wallRemainLight;

  dynamic get emptyProperty => _emptyProperty;
  dynamic get paintCeiling => _paintCeiling;

  dynamic get estimation => _estimation;

  dynamic get apartmentSize => _apartmentSize;

  dynamic get measure => _measure;

  dynamic get choosedPackage => _choosedPackage;

  dynamic get name => _name;

  dynamic get phoneNumber => _phoneNumber;

  dynamic get email => _email;

  dynamic get address => _address;

  dynamic get entryColors => _entryColors;

  dynamic get intermediateColors => _intermediateColors;

  dynamic get advancedColors => _advancedColors;

  dynamic get colorToTake => _colorToTake;

  dynamic get colorPalette => _colorPalette;

  dynamic get locationAreas => _location_areas;

  dynamic get showAll => _showAll;

  dynamic get recommendedColors => _recommendedColors;

  dynamic get locationId => _locationId;

  void setService(dynamic newService) {
    _service = newService;
    notifyListeners();
  }

  void setServiceType(String newType) {
    _serviceType = newType;
    notifyListeners();
  }

  void setNumberOfBedrooms(dynamic newValue) {
    _numberOfBedRooms = newValue;
  }
  void setProjectLocation(String newValue) {
    _projectLocation = newValue;
  }

  void setStartDate(String newValue) {
    _startDate = newValue;
  }

  void setWallRemainLight(bool newValue) {
    _wallRemainLight = newValue;
  }

  void setPropertyEmpty(bool newValue) {
    _emptyProperty = newValue;
  }

  void setPainCeling(bool newValue) {
    _paintCeiling = newValue;
  }

  void setApartmentSize(double newValue) {
    _apartmentSize = newValue;
  }

  void setMeasure(String newValue) {
    _measure = newValue;
    notifyListeners();
  }

  void setChoosedPackage(String newValue) {
    _choosedPackage = newValue;
  }

  void setName(String newValue) {
    _name = newValue;
  }

  void setPhoneNumber(String newValue) {
    _phoneNumber = newValue;
  }

  void setEmail(String newValue) {
    _email = newValue;
  }

  void setAddress(String newValue) {
    _address = newValue;
  }

  void setColorToPick(int newValue) {
    _colorToTake = newValue;
    notifyListeners();
  }

  void setShowAll(bool newValue) {
    _showAll = newValue;
    notifyListeners();
  }

  void setLocationAreas(List<String> newValue) {
    _location_areas = newValue;
    notifyListeners();
  }

  void setLocationId(int newValue) {
    _locationId = newValue;
    notifyListeners();
  }

  void removeColor(String package, int index) {
    if (package == 'entry') {
      _entryColors.removeAt(index);
    }

    if (package == 'intermediate') {
      _intermediateColors.removeAt(index);
    }

    if (package == 'advanced') {
      _advancedColors.removeAt(index);
    }

    notifyListeners();
  }

  void replaceColors(String package, dynamic newColors, [int palette = 1]) {
    List<Map<String, Color>> tmp = [];
    if (palette == 1) {
      Styles styles = Styles();
      newColors.forEach((map) {
        map.forEach((name, color) {
          tmp.add({name: styles.hexToColor(color)});
        });
      });
    } else {
      Styles styles = Styles();
      newColors.forEach((color) {
        tmp.add({color['name']: styles.hexToColor(color['hex'])});
      });
    }
    List<Map<String, String>> convertedColors = tmp.map((map) {
      return map.map((key, value) =>
          MapEntry(key, '#${value.value.toRadixString(16).padLeft(8, '0')}'));
    }).toList();

    if (package == 'entry') {
      _entryColors = tmp;
      preferenceService.saveData(
          'string', 'entryColors', jsonEncode(convertedColors));
    }

    if (package == 'mid') {
      _intermediateColors = tmp;
      preferenceService.saveData(
          'string', 'intermediateColors', jsonEncode(convertedColors));
    }

    if (package == 'premium') {
      _advancedColors = tmp;
      preferenceService.saveData(
          'string', 'premiumColors', jsonEncode(convertedColors));
    }

    notifyListeners();
  }

  void resetColor() {
    _entryColors = [];
    _intermediateColors = [];
    _advancedColors = [];
    _entryColors.add({'White': Colors.white});
    _intermediateColors.add({'White': Colors.white});
    _advancedColors.add({'White': Colors.white});
  }

  void setColorNumber(String package) {
    if (package == 'entry') {
      if (_entryColors.length < 4) {
        _entryColors.add({'White': Colors.white});
      }
    }

    if (package == 'intermediate') {
      if (_intermediateColors.length < 4) {
        _intermediateColors.add({'White': Colors.white});
      }
    }

    if (package == 'advanced') {
      if (_advancedColors.length < 4) {
        _advancedColors.add({'White': Colors.white});
      }
    }

    notifyListeners();
  }

  Future<void> updateEstimateData(
      int index, String package, String value) async {
    _estimation['packs'][package]['options'][index]['value'] = value;
    _estimation['packs'][package]['options'][index]['edited'] = true;

    Map<String, dynamic> options = {};
    for (int counter = 0;
        counter < _estimation['packs'][package]['options'].length;
        counter++) {
      options[_estimation['packs'][package]['options'][counter]['component']] =
          _estimation['packs'][package]['options'][counter]['value'];
    }

    //Save edited
    Map<String, dynamic> entryEdited = {};
    Map<String, dynamic> intermediateEdited = {};
    Map<String, dynamic> advancedEdited = {};
    for (int counter = 0;
        counter < _estimation['packs']['entry']['options'].length;
        counter++) {
      entryEdited[_estimation['packs']['entry']['options'][counter]
              ['component']] =
          _estimation['packs']['entry']['options'][counter]['edited'];
    }
    for (int counter = 0;
        counter < _estimation['packs']['intermediate']['options'].length;
        counter++) {
      intermediateEdited[_estimation['packs']['intermediate']['options']
              [counter]['component']] =
          _estimation['packs']['intermediate']['options'][counter]['edited'];
    }
    for (int counter = 0;
        counter < _estimation['packs']['advanced']['options'].length;
        counter++) {
      advancedEdited[_estimation['packs']['advanced']['options'][counter]
              ['component']] =
          _estimation['packs']['advanced']['options'][counter]['edited'];
    }

    _estimation = await orderService.getEstimate(_service.id, _locationId, {
      'size': _apartmentSize,
      'type': _serviceType,
      'isEmpty': _emptyProperty,
      'ceilingPaint': _paintCeiling,
      'wallRemainLight': _wallRemainLight,
      'options': options,
      'pack': package,
      'unit': _measure,
      'location_areas': _location_areas,
    });

    if (_estimation != null) {
      for (int counter = 0;
          counter < _estimation['packs']['entry']['options'].length;
          counter++) {
        _estimation['packs']['entry']['options'][counter]['openDialog'] = false;
        _estimation['packs']['entry']['options'][counter]['edited'] =
            entryEdited[_estimation['packs']['entry']['options'][counter]
                    ['component']]
                ? entryEdited[_estimation['packs']['entry']['options'][counter]
                    ['component']]
                : false;
      }
      for (int counter = 0;
          counter < _estimation['packs']['intermediate']['options'].length;
          counter++) {
        _estimation['packs']['intermediate']['options'][counter]['openDialog'] =
            false;
        _estimation['packs']['intermediate']['options'][counter]['edited'] =
            intermediateEdited[_estimation['packs']['intermediate']['options']
                    [counter]['component']]
                ? entryEdited[_estimation['packs']['intermediate']['options']
                    [counter]['component']]
                : false;
        ;
      }
      for (int counter = 0;
          counter < _estimation['packs']['advanced']['options'].length;
          counter++) {
        _estimation['packs']['advanced']['options'][counter]['openDialog'] =
            false;
        _estimation['packs']['advanced']['options'][counter]['edited'] =
            advancedEdited[_estimation['packs']['advanced']['options'][counter]
                    ['component']]
                ? entryEdited[_estimation['packs']['advanced']['options']
                    [counter]['component']]
                : false;
        ;
      }

      if (_estimation['packs'][package]['options'][index]['component'] ==
          'number-of-colors') {
        _estimation['packs'][package]['options'][index]['openDialog'] = false;
        setColors(package, value);
      } else {
        _estimation['packs'][package]['options'][index]['openDialog'] = true;
      }
    }
    notifyListeners();
  }

  void setColors(String package, String value) {
    if (package == 'entry') {
      if (value == 'One') {
        _entryColors = _entryColors.take(1).toList();
        _colorToTake = 1;
      }

      if (value == 'Two') {
        _entryColors = _entryColors.take(2).toList();
        _colorToTake = 2;
        if (_entryColors.length == 1) {
          _entryColors.add({'White': Colors.white});
        }
      }

      if (value == 'Multiple') {
        _entryColors = _entryColors.take(3).toList();
        _colorToTake = 4;
        if (_entryColors.length == 1) {
          _entryColors.add({'White': Colors.white});
          _entryColors.add({'White': Colors.white});
        }
      }
    }
    if (package == 'intermediate') {
      if (value == 'One') {
        _colorToTake = 1;
        _intermediateColors = _intermediateColors.take(1).toList();
      }

      if (value == 'Two') {
        _colorToTake = 2;
        _intermediateColors = _intermediateColors.take(2).toList();
        if (_intermediateColors.length == 1) {
          _intermediateColors.add({'White': Colors.white});
        }
      }

      if (value == 'Multiple') {
        _colorToTake = 4;
        _intermediateColors = _intermediateColors.take(3).toList();
        if (_intermediateColors.length == 1) {
          _intermediateColors.add({'White': Colors.white});
          _intermediateColors.add({'White': Colors.white});
        }
      }
    }
    if (package == 'advanced') {
      if (value == 'One') {
        _colorToTake = 1;
        _advancedColors = _advancedColors.take(1).toList();
      }

      if (value == 'Two') {
        _colorToTake = 2;
        _advancedColors = _advancedColors.take(2).toList();
        if (_advancedColors.length == 1) {
          _advancedColors.add({'White': Colors.white});
        }
      }

      if (value == 'Multiple') {
        _colorToTake = 4;
        _advancedColors = _advancedColors.take(3).toList();
        if (_advancedColors.length == 1) {
          _advancedColors.add({'White': Colors.white});
          _advancedColors.add({'White': Colors.white});
        }
      }
    }

    notifyListeners();
  }

  Future<void> setResume() async {
    final service = await preferenceService.getData('string', 'service');
    dynamic decodedService = jsonDecode(service);
    _service = Service.fromJson(decodedService);
    _apartmentSize = await preferenceService.getData('double', 'apartmentSize');
    _serviceType = await preferenceService.getData('string', 'serviceType');
    _emptyProperty = await preferenceService.getData('bool', 'isEmpty');
    _paintCeiling = await preferenceService.getData('bool', 'paintCeiling');
    _wallRemainLight =
        await preferenceService.getData('bool', 'wallRemainLight');
    _measure = await preferenceService.getData('string', 'unit');
    final areas = await preferenceService.getData('string', 'locationAreas');
    _location_areas = (jsonDecode(areas) as List<dynamic>).cast<String>();
    _startDate = await preferenceService.getData('string', 'startDate');
    _numberOfBedRooms =
        await preferenceService.getData('string', 'numberOfBedrooms');
    _projectLocation =
    await preferenceService.getData('string', 'projectLocation');
    final entryColorsString =
        await preferenceService.getData('string', 'entryColors');
    final intermediateColorsString =
        await preferenceService.getData('string', 'intermediateColors');
    final premiumColorsString =
        await preferenceService.getData('string', 'premiumColors');
    if (entryColorsString != null) {
      _entryColors = utils.loadColors(entryColorsString);
    }

    if (intermediateColorsString != null) {
      _intermediateColors = utils.loadColors(intermediateColorsString);
    }

    if (premiumColorsString != null) {
      _advancedColors = utils.loadColors(premiumColorsString);
    }
  }

  Future<Map<String, dynamic>> setInitialEstimate() async {
    _estimation = await orderService.getEstimate(_service.id, _locationId, {
      'size': _apartmentSize,
      'type': _serviceType,
      'isEmpty': _emptyProperty,
      'ceilingPaint': _paintCeiling,
      'wallRemainLight': _wallRemainLight,
      'unit': _measure,
      'location_areas': _location_areas,
    });

    if (_estimation != null) {
      if (_estimation['is_blocked_area'] == true) {
        return {
          'success': false,
          'message': 'Sorry we are not working in this area yet'
        };
      }
      for (int counter = 0;
          counter < _estimation['packs']['entry']['options'].length;
          counter++) {
        _estimation['packs']['entry']['options'][counter]['openDialog'] = false;
        _estimation['packs']['entry']['options'][counter]['edited'] = false;
      }
      for (int counter = 0;
          counter < _estimation['packs']['intermediate']['options'].length;
          counter++) {
        _estimation['packs']['intermediate']['options'][counter]['openDialog'] =
            false;
        _estimation['packs']['intermediate']['options'][counter]['edited'] =
            false;
      }
      for (int counter = 0;
          counter < _estimation['packs']['advanced']['options'].length;
          counter++) {
        _estimation['packs']['advanced']['options'][counter]['openDialog'] =
            false;
        _estimation['packs']['advanced']['options'][counter]['edited'] = false;
      }

      preferenceService.saveData(
          'string', 'service', jsonEncode(_service.toJson()));
      preferenceService.saveData('double', 'apartmentSize', _apartmentSize);
      preferenceService.saveData('string', 'serviceType', _serviceType);
      preferenceService.saveData('bool', 'isEmpty', _emptyProperty);
      preferenceService.saveData('bool', 'wallRemainLight', _wallRemainLight);
      preferenceService.saveData('string', 'unit', _measure);
      preferenceService.saveData(
          'string', 'locationAreas', jsonEncode(_location_areas));
      preferenceService.saveData(
          'string', 'estimation', jsonEncode(_estimation));
      preferenceService.saveData('string', 'startDate', _startDate);
      preferenceService.saveData(
          'string', 'numberOfBedrooms', _numberOfBedRooms.toString());
      preferenceService.saveData(
          'string', 'projectLocation', _projectLocation.toString());
      print('estimation: ${_estimation}');
      return {
        'success': true,
      };
    }
    return {'success': false, 'message': 'Failed to get service estimation'};
  }

  Future<void> createOrder(String paymentIntentId) async {
    logger.i('_entryColors....${_entryColors}...${_colorToTake}..${_serviceType}');
    DateTime dateTime = DateFormat('dd/MM/yyyy').parse(_startDate);
    final startDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);
    dynamic options = [];
    for (int counter = 0;
        counter < _estimation['packs'][_choosedPackage]['options'].length;
        counter++) {
      options.add({
        'component': _estimation['packs'][_choosedPackage]['options'][counter]
            ['component'],
        'value': _estimation['packs'][_choosedPackage]['options'][counter]
            ['value'],
        'price': _estimation['packs'][_choosedPackage]['options'][counter]
            ['price'],
      });
    }
    String getNumberOfColorsLabel(int count) {
      if (count == 1) return 'One';
      if (count == 2) return 'Two';
      return 'Multiple';
    }
    final colors = {
      'number-of-colors': getNumberOfColorsLabel(_entryColors.length),
      'selected': _entryColors.map((colorMap) {
        final entry = colorMap.entries.first;
        final name = entry.key;
        final color = entry.value;
        final hex = '#${color.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
        return {
          'name': name,
          'code': hex,
        };
      }).toList(),
    };
    await orderService.createOrder({
      'paymentIntentId': paymentIntentId,
      'source': Platform.isIOS ? 'iphone' : 'android',
      'services': {
        'id': service.id,
        'unit': _measure,
        'basePrice': _estimation['base_price'],
        'totalPrice': _estimation['packs'][_choosedPackage]['total_price_ht'],
        'projectStart': startDate,
        'size': _apartmentSize,
        'estimateOnly': false,
        'options': options,
        'rooms': _numberOfBedRooms,
        'type':_serviceType,
        'colors':colors,
      },
      'totalPaid': _estimation['packs'][_choosedPackage]['total_price_ttc'],
      'phone': _phoneNumber,
      'address': _projectLocation
    });
  }

  Future<void> getColorPalette() async {
    _colorPalette = await orderService.getColorPalette(_service.id);
  }

  Future<void> getRecommendedOptions(int numbers) async {
    _recommendedColors = await orderService.getRecommendedOptions(numbers);
  }

  Future<List<Map<String, dynamic>>> getColorSuggestions(
      String searchText) async {
    final lists = await apiService.getColorSuggestions(searchText);
    return (lists).map((list) => list as Map<String, dynamic>).toList();
  }
}
