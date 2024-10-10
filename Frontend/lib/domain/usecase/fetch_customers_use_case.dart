import '../../domain/entity/customer_entity.dart';
import '../../domain/repositories/customer_repository.dart';
import '../entity/error_entity.dart';
import 'base_usecase.dart';

class FetchCustomersUseCase implements ParamUseCase<List<CustomerEntity?>, String> {
  final CustomerRepository repository;

  FetchCustomersUseCase({required this.repository});

  @override
  Future<List<CustomerEntity?>> execute(String searchTerm) async {
    try {
      final customers = await repository.getCustomers(searchTerm);
      return customers;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
