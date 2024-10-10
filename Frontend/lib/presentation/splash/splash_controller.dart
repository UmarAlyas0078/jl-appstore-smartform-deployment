import 'dart:async';

import 'package:smart_form_deployment/di/client_module.dart';
import 'package:get/get.dart';

class SplashController extends GetxController with ClientModule {
  var lnProgressValue = RxDouble(0.0);

  @override
  void onInit() async {
    await setupAuthentication();
    startProgress();
    super.onInit();
  }

  void startProgress() {
    Timer.periodic(const Duration(milliseconds: 10), (timer) async {
      if (lnProgressValue.value < 1.0) {
        // Increment the progress value by 0.02 every 100
        lnProgressValue.value += 0.02;
      } else {
        timer.cancel();
        await oAuthClientManager.authenticate();
      }
    });
  }

  ///
  Future<void> setupAuthentication() async {
    const cookieString =
        'wisepops=%7B%22csd%22%3A1%2C%22popups%22%3A%7B%7D%2C%22sub%22%3A0%2C%22ucrn%22%3A24%2C%22cid%22%3A%2242327%22%2C%22v%22%3A4%2C%22bandit%22%3A%7B%22recos%22%3A%7B%7D%7D%7D; intercom-id-vtcsbf75=8e6f03b6-67b7-48c1-b190-4af8f03c8b95; intercom-device-id-vtcsbf75=2435ca4c-a9cd-4a83-8a0a-619f97e5be48; _lo_uid=38139-1689672871247-ff75c4ff866479e6; wisepops_props=%7B%22SubscriptionStatus%22%3A%22%22%2C%22SubscriptionEndDate%22%3A%220001-01-01%22%2C%22Industry%22%3A%22%22%2C%22CompanySize%22%3A%22%22%2C%22ActivationType%22%3A%22%22%2C%22JoblogicMode%22%3A%22%22%2C%22DemoStatus%22%3A%22%22%2C%22TypeOfCustomer%22%3A%22%22%7D; _hjSessionUser_2191050=eyJpZCI6IjJmMGVhYjdiLTg4ZjYtNTE4Zi1hMTRiLWZiNTEwODkyNDkwZCIsImNyZWF0ZWQiOjE2OTU5ODM3ODYyMzUsImV4aXN0aW5nIjp0cnVlfQ==; __stripe_mid=3436558f-0ece-4068-a307-c5db7b6ddb7d0589e4; wisepops_visits=%5B%222024-01-22T04%3A47%3A59.460Z%22%2C%222024-01-17T07%3A49%3A05.559Z%22%2C%222024-01-16T08%3A02%3A58.267Z%22%2C%222024-01-11T03%3A06%3A05.075Z%22%2C%222024-01-10T04%3A28%3A27.247Z%22%2C%222024-01-09T04%3A03%3A07.246Z%22%2C%222024-01-09T03%3A26%3A52.395Z%22%2C%222023-11-07T06%3A57%3A24.452Z%22%2C%222023-10-30T08%3A10%3A09.831Z%22%2C%222023-10-30T08%3A09%3A43.716Z%22%5D; _hjSessionUser_3663203=eyJpZCI6IjdhNzAwNGQwLTRjMzUtNWIzYi05OWYxLTBkMWY4OTM5ODI2MCIsImNyZWF0ZWQiOjE3MDg0MjIzODExMzgsImV4aXN0aW5nIjp0cnVlfQ==; _gcl_au=1.1.1680133556.1719918170; _fbp=fb.1.1719918170122.65920162535656421; intercom-id-a3nen6be=4f8bc80c-6e7f-4224-b087-61c787e470fc; intercom-device-id-a3nen6be=4696e3a6-d307-43c5-9b7c-2928653f5dd8; _tt_enable_cookie=1; _ttp=joXrrRaKbZ42O86AINUt3d-sz3z; intercom-session-vtcsbf75=; __lotl=https%3A%2F%2Fwww.joblogic.com%2Fpricing%2F; __hstc=178481339.ddad5ee782cbc8fa8f9230b52fd6e987.1723694302035.1723694302035.1723694302035.1; hubspotutk=ddad5ee782cbc8fa8f9230b52fd6e987; _uetvid=a5190d10237311eda2f11387d6e91525; __lotr=https%3A%2F%2Fwww.google.com%2F; _clck=fcde2%7C2%7Cfog%7C0%7C1282; _ga_1BXQBEPXB7=GS1.1.1724055535.9.0.1724055541.54.0.0; _ga_8TC05H7LVB=GS1.1.1724055535.7.0.1724055541.0.0.0; .AspNetCore.Cookies.JLWeb.V2.20240725=CfDJ8ITokbM-xflGq4kMgMMi7Kmn4xl92c9HuGwxXaTTwPqv8LXdEihBUGL_VnLpOavk_2Kg3e9kVVRGUt3PVKdn6k6wLdqpz6TGWHtE7lOnKRSccoFE9c15atbWt3kNcUEOqhmWx0LDRp7TOlLItcuLBM3T4BZuJNZloOdIj1N6FKhHNK4NxE4MNxxE4A_TGZnETxYFLNn4m-DB2rLqzmvvomkVL5AJQpiwE0Kf1iTuaKQlMTcRazRZeZbAzLwtcFtVxF3MLWrqif8ZmXrPHRuD1iZHByLGW9iEJc2YtZzc3B46xBVHyI0H4mK8t7PGzBd8_iqeNBr_vo9rNXKzSx25PG2aB5m_YYzt9zccXWgmgNH0qclMilddxvFNVAbdqb8Ku-KfGovGNzEy_Mt-oJEp3XpxBA144r4qJw-GKvegkNSXr_eawSA9_Ro8ZLz3yhPEsvRZ41Du1UEyYc_E2xmkGSL3leIJzQKnEWhrkS2jstk7xlUNDqh6Em--e6GN-2yY9tB1XjvtEIv_7gxSNZT8qY3w5FrlU3N4tDV5LepjJSuTxFyuX-3Y_3pEm0ZKVWa-SV0S4sGsrHrxq_Wiavpx8GSXkooc7bAMlxmvf2xsB4KjpakwIGJA6VuP05C1Oo5rmiAcqW6B55hbF_gdZ4G9ocnjf62PaDhQSkckNvfoOIywuB6jluVpgItWE0eCVkocWH2CViGuHIPWVq6ffWMh3HbiJSJbM9O1gte80k53zd6eovrGCourcLKNd98rimcRqWeUyVle06eLKCNhM7nQ3jCIgJ-RqwAbo-nwJhs993KOrIqzQH1Ly1s_scS6fKMIODy0TkEFoKVcSttmzkFsivF6xgnKNZVAdjNElk5J2yUxJPtItSnzxkRJgwBI8H0gZgutdhNcJnhZ6euRy_fwb6hT8OG8osuSgXgvlcIo-0NetrpLoKopfyGCJ5kp5S8mqCLgXE3c22mgj_m84rAWyiC9EgpSmpiK8Ht9r4TVidpmIJDLOjSF9aN1MSPZP1tGYwJpaV5Ml3RKKzEpBSkJNekTjeY-bXx_GARjR0Y63isAHr8GqVJZMsyPJlHhVFkQr5Hr250hUi5BgRAEtmmNNr9HvxDKBrj35a_2FYSJ1A2WHEyeNhKqiX6YXJmWemM0WcNutBM_CUvBMvHhayIAJdXuSnVq_udPYsxuIymAnu7ATF0Q0sSj7Ttle0PN_AtS0_297AXJTCQYD_nzQtgka4LXBo4wKqywntCzBonMhui3T-0b2Vsx_brMftFI7JEfZOKGqQ8hoy3E2FXXWmfw8VWkUac6pLHwVbI_8uXTot-PhQUNYXXdWe784Q5MPxv1PN6QZqhozzxMXzBAvUNmvqSChXXaOJII9QGHlWRCN89U1NeAVAlLV09lc91bwxoSvVuZsEFnIBTyEMDtuLFp3mjb4nUV2IZTfwDCo9uRMvBJ5nBfs1IA_O4KDNnc2Y8HgPPphASCyietRmY5TdCkuLhkI148gPFrK5UdNSKcZD1vddQBM_syueC8IFdXF8_3hNAqJWKGCW2GSV4wk5WRTndn84oBeTZyUo9xoEfjWiHUvpbJ7JvyENhvkA44dkNu8bc8eJS8YF3JI1X-6PlrWIXGxl4cgdeq3o6K_WQ3g2NmB7H_zv6wu17N2G34aeMOKFKbTKi4vtYDYWTEAe_qVUXglG7zaDyfHgUkJez58Yh1__mSk6_M3czHbKRwaYVmyNOyykGQYeK98HrTfSJp1qUks_Uio2OHhJuJnc6P202CsaHMyIypqM2oKqKDl8rJemq8wvhwxEXGIE0mIjPyW82GP72Eu_qdPVbEaakHYYCuS-gpYjbIA6orjrGgAP52v3IU5F_Kj__z3Glh3bme6eY198JephV5mimf_tPYTXYc0AdL3gMrbU8Te_SJ_Z2IX5FJ1VUSjLcKpSalRdH61azrfxFSEgikPnqokmrR4EDJ4AEYueF_jonua611GZOuFB5RAI2Gq9JNK0-Ss8pqywMZ5kyOH-t6FpvHf5QdtwEya1ydHQ_4vujAsJQFG4o_UOmGt7Y_oQRBqDcxbBCX8Cy1sdouuHbboSrltqJEKXX6cM2E_HoeaW1DHLMbsmnDU1YVAbxcSIZcQy1cGJZ9tTU; .AspNetCore.Culture=c%3Den-GB%7Cuic%3Den-GB; .AspNetCore.Antiforgery=CfDJ8ITokbM-xflGq4kMgMMi7KkLl4eOAOznn3l-R6vb8kMmIpF37xi_lo1CaSNImrYIqnOB36FJ6UDa8zAzhwzqz7aEDxmwTVFq0JN2KoKNeZq0-2jxivmm0FTa7O2tQAb6RQnrbV9euI_lrxhAotVFnzU; _hjSession_2191050=eyJpZCI6IjY2NmI4NzQ4LTFjMzUtNDY0Ni04Nzk4LTkyNzQ4ZDM2OTM4ZSIsImMiOjE3MjQ2NDI0MTYyODIsInMiOjAsInIiOjAsInNiIjowLCJzciI6MCwic2UiOjAsImZzIjowLCJzcCI6MX0=; _gid=GA1.2.230112470.1724642416; __stripe_sid=6bedb3fa-bdda-49ab-8c83-723c1cc3c29d0310ac; intercom-session-a3nen6be=dzZFSWhuT29wa1ExSzd1VkdXeHRlelV3NU1xVXVVT1dqZ0ZDK0NDWkpVVUJlT25LcDZlZ0pQeDRnYUFpOXp1Yi0tY3V4QW9vWlhGRWtxZzVlcjR5UWZodz09--9ea1d3779f672aaf518c835599ccce193ed53cdc; __cfruid=245d9037a705b23234ee9152f65d4fec2a5f423e-1724642477; _lo_v=6; _ga_9VNJKLDFM7=GS1.1.1724642416.182.1.1724643342.0.0.0; _gat=1; _ga_PQGMG8KSTM=GS1.1.1724642416.178.1.1724643342.0.0.0; _ga=GA1.1.339431144.1676963799; _ga_QJ8W38K3LP=GS1.2.1724642416.15.1.1724643342.0.0.0';
    final cookies = cookieString.split(';');
    // Iterate through each cookie and split by '=' to get key-value pairs
    final cookieMap = <String, String>{};
    for (var cookie in cookies) {
      final parts = cookie.split('=');
      if (parts.length == 2) {
        final key = parts[0].trim();
        final value =
            Uri.decodeComponent(parts[1].trim()); // Decode URL-encoded value
        cookieMap[key] = value;
      }
    }
// Print all cookies
//     cookieMap.forEach((key, value) {
//       print('$key: $value');
//     });
  }
}
