import '../../../../infrastructure/dtos/service_dto.dart';

class Service {
  int? id;
  String? serviceName;
  double? price;
  Service({
    this.id,
    this.serviceName,
    this.price,
  });

  @override
  String toString() {
    return """
    id => $id
    serviceName => $serviceName
    price => $price
    """;
  }
}

extension OnService on Service {
  Service copyWith({
    int? id,
    String? serviceName,
    double? price,
  }) {
    return Service(
      id: id ?? this.id,
      serviceName: serviceName ?? this.serviceName,
      price: price ?? this.price,
    );
  }

  ServiceDto get toDto {
    return ServiceDto(
      id: id,
      serviceName: serviceName,
      price: price,
    );
  }
}

extension OnListService on List<Service> {
  List<ServiceDto> get toDto {
    List<ServiceDto> list = [];
    forEach((entity) => list.add(entity.toDto));
    return list;
  }
}

extension OnListServiceDto on List<ServiceDto> {
  List<Service> get toEntity {
    List<Service> list = [];
    forEach((dto) => list.add(dto.toEntity));
    return list;
  }
}

extension OnServiceDto on ServiceDto {
  Service get toEntity {
    return Service(
      id: id,
      serviceName: serviceName,
      price: price,
    );
  }
}
