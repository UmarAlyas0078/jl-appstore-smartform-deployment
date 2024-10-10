import 'package:smart_form_deployment/app/environments/environment.dart';

extension DevelopmentEnv on Environment {
  static Environment env() {
    return Environment(
      envName: 'DEV',
      baseDomain:
          'https://jlstgappdirectsaleapi-beahebhkbnc7hmhm.uksouth-01.azurewebsites.net',
      urlAppOverview:
          'https://stgmarketplace.joblogic.com/Details/direct-sale-47',
      appTokenClientId: "TradeHero.DevClientCredential",
      oAuthClientId: 'joblogic',
      oAuthClientSecret: '29de2459-b8ec-41f6-b8ef-b78dfd1d5f34',
      googleApiKey: 'AIzaSyD1Ao54R0v6ht3q8AZPcxoRDsPoG3ZfID4',
    );
  }
}
