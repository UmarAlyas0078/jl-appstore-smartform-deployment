import 'package:smart_form_deployment/data/api/response/user_detail_response.dart';
import 'package:smart_form_deployment/domain/entity/user_detail_entity.dart';

class UserDetailMapper {
  static UserDetailEntity toUserDetailEntity(UserDetailResponse userDetail) {
    return UserDetailEntity(
      id: userDetail.id,
      guidId: userDetail.guidId,
      tenantId: userDetail.tenantId,
      name: userDetail.name,
      emailAddress: userDetail.emailAddress,
      clientName: userDetail.clientName,
      lastLoginDate: userDetail.lastLoginDate,
      failedAttemptsCount: userDetail.failedAttemptsCount,
      clientId: userDetail.clientId,
      active: userDetail.active,
      primaryUserId: userDetail.primaryUserId,
      isPrimaryUser: userDetail.isPrimaryUser,
      country: userDetail.country,
      countryCode: userDetail.countryCode,
      groupId: userDetail.groupId,
    );
  }
}
