import 'package:get/get.dart';
import 'package:wkb/data/api/api_client.dart';
import 'package:wkb/utils/app_constants.dart';

class PopularProductRepo extends GetxService{
  late final ApiClient apiClient;
  PopularProductRepo({required this.apiClient});

  Future<Response> getPopularProductList() async{
    return await apiClient.getData(AppConstants.POPULAR_PRODUCT_URI);

}
}