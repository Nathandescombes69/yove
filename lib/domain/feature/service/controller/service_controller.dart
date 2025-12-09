import 'package:get_storage/get_storage.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/infrastructure/repositories/Service_repository.dart';

class ServiceController {
  final ServiceRepository serviceRepository;

  ServiceController({
    required this.serviceRepository,
  });

  final box = GetStorage();

  Future<String> createMassService(List<Service> serviceList) {
    return serviceRepository.createMassService(serviceList.toDto);
  }

  Future<String> deleteService(int id) {
    return serviceRepository.deleteService(id);
  }

  Future<Service> getOneById(int id) async {
    return (await serviceRepository.getOneById(id)).toEntity;
  }

  Future<List<String>> getServicesNames(String search) async {
    return (await serviceRepository.getServicesNames(search));
  }
}
