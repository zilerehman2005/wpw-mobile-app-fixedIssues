import 'package:wpw/Models/Service.dart';
import 'package:wpw/Services/api_service.dart';

class ServiceController {
  ApiService apiService = ApiService();
  Future<List<Service>?> getAllServices() async {
    List<Service>? services = await apiService.getAllServices();
    if(services != null){
      return services;
    }

    return null;
  }
}