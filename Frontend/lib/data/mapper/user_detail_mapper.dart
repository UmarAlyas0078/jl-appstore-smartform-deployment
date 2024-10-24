import 'package:smart_form_deployment/data/api/response/user_detail_response.dart';
import 'package:smart_form_deployment/domain/entity/user_detail_entity.dart';

class UserDetailMapper {
  static UserDetailEntity toUserDetailEntity(UserDetailResponse userDetail) {
    return UserDetailEntity(
        emailAddress: userDetail.emailAddress,
        name: userDetail.name ?? '',
        tenantId: userDetail.tenantId,
        isActive: userDetail.isActive ?? false,
        country: userDetail.country ?? '',
        countryCode: userDetail.countryCode ?? '');
  }
}
