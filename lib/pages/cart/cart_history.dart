import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:wkb/Models/cart_model.dart';
import 'package:wkb/base/no_data_page.dart';
import 'package:wkb/routes/route_helper.dart';
import 'package:wkb/utils/app_constants.dart';
import 'package:wkb/widgets/app_icon.dart';
import 'package:wkb/widgets/small_text.dart';

import '../../controllers/cart_controller.dart';
import '../../utils/colors.dart';
import '../../utils/dimensions.dart';
import '../../widgets/big_text.dart';
import 'package:get/get.dart';
class CartHistory extends StatelessWidget {
  const CartHistory({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var getCartHistoryList = Get.find<CartController>()
        .getCartHistoryList().reversed.toList();
    Map<String, int> cartItemsPerOrder = Map();
    for(int i = 0;i<getCartHistoryList.length;i++){
      if(cartItemsPerOrder.containsKey(getCartHistoryList[i].time)){
        cartItemsPerOrder.update(getCartHistoryList[i].time!, (value) => ++value);
      }else{
        cartItemsPerOrder.putIfAbsent(getCartHistoryList[i].time!, () => 1);
      }
    }

    List<int> cartItemsPerOrderToList(){
      return cartItemsPerOrder.entries.map((e) => e.value).toList();
    }

    List<String> cartOrderTimeToList(){
      return cartItemsPerOrder.entries.map((e) => e.key).toList();
    }

    List<int> itemsPerOrder = cartItemsPerOrderToList();

    var listCounter=0;

    Widget timeWidget(int index){
      var outputData =DateTime.now().toString();
      if(index<getCartHistoryList.length) {
        DateTime parseDate = DateFormat('yyy-mm-dd hh:mm:ss').parse(
            getCartHistoryList[listCounter].time!);
        var inputDate = DateTime.parse(parseDate.toString());
        var outputFormat = DateFormat("MM/dd/yyyy hh:mm a");
        outputData = outputFormat.format(inputDate);
      }
      return BigText(text:outputData);
    }

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: Dimensions.height10*10,
            color: AppColors.mainColor,
            width: double.maxFinite,
            padding: EdgeInsets.only(top:Dimensions.height45),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                BigText(text: "Cart History", color: Colors.white),
                AppIcon(icon: Icons.shopping_cart_outlined,
                  iconColor: AppColors.mainColor,
                  backgroundColor: AppColors.yellowColor,
                ),
              ],
            ),
          ),
          GetBuilder<CartController>(builder: (_cartController){
            return _cartController.getCartHistoryList().length>0?Expanded(
              child: Container(
                  margin: EdgeInsets.only(
                    top: Dimensions.height20,
                    left: Dimensions.height20,
                    right: Dimensions.width20,
                  ),
                  child: MediaQuery.removePadding(
                      removeTop: true,
                      context: context,
                      child: ListView(
                        children: [
                          for(int i  = 0;i<itemsPerOrder.length;i++)
                            Container(
                              height: Dimensions.height30*4,
                              margin: EdgeInsets.only(bottom: Dimensions.height20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  timeWidget(listCounter),
                                  SizedBox(height: Dimensions.height10,),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Wrap(
                                          direction: Axis.horizontal,
                                          children: List.generate(itemsPerOrder[i], (index) {
                                            if(listCounter<getCartHistoryList.length){
                                              listCounter++;
                                            }
                                            return index<=2?Container(
                                              height: Dimensions.height20*4,
                                              width: Dimensions.width20*4,
                                              margin: EdgeInsets.only(right: Dimensions.width10/2),
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(Dimensions.radius15/2),
                                                  image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: NetworkImage(
                                                          AppConstants.BASE_URl+AppConstants.UPLOAD_URL+getCartHistoryList[listCounter-1].img!
                                                      )
                                                  )
                                              ),
                                            ):Container();
                                          })
                                      ),
                                      Container(
                                        height: Dimensions.height20*4,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            SmallText(text: "Total ",color: AppColors.titleColor),
                                            BigText(text: itemsPerOrder[i].toString()+ " Items",color: AppColors.titleColor,),
                                            GestureDetector(
                                              onTap: (){
                                                var orderTime = cartOrderTimeToList();
                                                Map<int,CartModel> moreOrder = {};
                                                for(int j =0;j<getCartHistoryList.length;j++){
                                                  if(getCartHistoryList[j].time == orderTime[i]){
                                                    //print("The cart or product id is "+getCartHistoryList[j].product!.id.toString());
                                                    moreOrder.putIfAbsent(getCartHistoryList[j].id!, () =>
                                                        CartModel.fromJson(jsonDecode(jsonEncode(getCartHistoryList[j])))
                                                    );
                                                  }
                                                }
                                                Get.find<CartController>().setItems = moreOrder;
                                                Get.find<CartController>().addToCartList();
                                                Get.toNamed(RouteHelper.getCartPage());
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(horizontal: Dimensions.width10,
                                                    vertical: Dimensions.height10/2),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(Dimensions.radius15/3),
                                                  border: Border.all(width: 1,color: AppColors.mainColor),
                                                ),
                                                child: SmallText(text: "one more",color: AppColors.mainColor,),
                                              ),
                                            )
                                          ],
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            )
                        ],
                      )
                  )
              ),
            ):
            Container(
                height: MediaQuery.of(context).size.height/1.5,
                child: Center(
                  child: NoDataPage(text: "You did not buy anything so far",
                    imgPath: "assets/image/empty_box.png",
                  ),
                ));
          })
        ],
      ),
    );
  }
}
