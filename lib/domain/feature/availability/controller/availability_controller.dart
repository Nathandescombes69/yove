import 'package:get_storage/get_storage.dart';
import 'package:yove/domain/feature/availability/entities/availability.dart';
import 'package:yove/domain/feature/check_availability/entities/check_availability.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/repositories/availability_repository.dart';

class AvailabilityController {
  final AvailabilityRepository availabilityRepository;

  AvailabilityController({
    required this.availabilityRepository,
  });

  final box = GetStorage();

  Future<String> createMassAvailabilities(List<Availability> availabilityList) {
    return availabilityRepository
        .createMassAvailabilities(availabilityList.toDto);
  }

  Future<List<User>> checkAvailability(CheckAvailability availability) async {
    return (await availabilityRepository.checkAvailability(availability.toDto))
        .toEntity;
  }

  Future<String> reattributeAvailabilities(
      List<Availability> availabilityList) {
    return availabilityRepository
        .reattributeAvailabilities(availabilityList.toDto);
  }
}
