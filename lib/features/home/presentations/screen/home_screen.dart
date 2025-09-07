import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../core/common/custom_text.dart';
import '../../../../core/common/custom_textformfield.dart';
import '../../../../core/common/prymari_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../routes/app_routes.dart';
import '../../../api_get_profile/controllers/product_controller.dart';
import '../../../profile/controllers/image_picker_controller.dart';
import '../../../profile/controllers/profile_edit_controller.dart';
import '../../controllers/Carousel_Controller.dart';
import '../../controllers/home_card_controller.dart';
import '../widgets/custom_home_card.dart';
import 'attendence/attendence_screen.dart';

class HomeScreen extends StatelessWidget {
  final ProductController controller = Get.find<ProductController>();
   HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final ImagePickerController imagecontroller = Get.find<ImagePickerController>();
    final TextEditingController searchController = TextEditingController();
    final CarouselControllerX carasoulcontroller = Get.find<CarouselControllerX>();
    final HomeCardController homeCardController = Get.put(HomeCardController());
    final profileEditController = Get.find<ProfileEditController>();


    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 60.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PrymariText(text: 'ID:S12334'),
                    Obx(()=>customText(text: 'hello,${profileEditController.name.value}', fontSize: 18)),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.notifications_none),
                    SizedBox(width: 10.w),
                    Obx(() {
                      return GestureDetector(
                        onTap: (){
                          Get.toNamed(AppRoute.addProductPage);
                        },
                        child: CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.grey.shade300,
                          backgroundImage: imagecontroller.pickedImage.value != null
                              ? FileImage(imagecontroller.pickedImage.value!)
                              : null,
                          child: imagecontroller.pickedImage.value == null
                              ? const Icon(Icons.person, size: 50, color: Colors.white)
                              : null,
                        ),
                      );
                    }),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20.h),
            CustomTextFormField(
              controller: searchController,
              hintText: 'Search anithing',
              prefixIcon: Icon(Icons.search),
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    CarouselSlider(
                      items: carasoulcontroller.imgList.map((item) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            item,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        );
                      }).toList(),
                      options: CarouselOptions(
                        viewportFraction: 1.0,
                        height: 150.h,
                        autoPlay: true,
                        enlargeCenterPage: true,
                        onPageChanged: (index, reason) {
                          carasoulcontroller.changeIndex(index);
                        },
                      ),
                    ),
                    Obx(
                          () => GridView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 2,
                          mainAxisSpacing: 1,
                          childAspectRatio: 0.9,
                        ),
                        itemCount: homeCardController.gridItems.length,
                        itemBuilder: (context, index) {
                          final item = homeCardController.gridItems[index];
                          return GestureDetector(
                            onTap: () {
                              switch (index) {
                                case 0:
                                  Get.to(() => AttendenceScreen());
                                case 1:
                                  Get.to(() =>());
                                case 2:
                                  Get.to(() => ());
                                case 3:
                                  Get.to(() => ());

                                case 4:
                                  Get.to(() => ());
                                  break;
                                case 5:
                                  Get.to(() => ());

                                case 6:
                                  Get.to(() => ());
                                  break;
                                case 7:
                                  Get.to(() => ());
                                default:
                                  break;
                              }
                            },
                            child: CustomHomeCard(
                              text: item['text'],
                              bgColor:
                              homeCardController.selectedIndex.value ==
                                  index
                                  ? Colors.black12
                                  : item['color'],
                              child: Icon(
                                item['icon'],
                                size: 30,
                                color: item['color'],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        customText(text: 'All Product', fontSize: 18.sp),
                        GestureDetector(
                          onTap: (){
                            Get.toNamed(AppRoute.viewAllUpComingScreen);
                          },
                          child: customText(
                            text: 'view all',
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    Obx(() {
                      if (controller.isLoading.value) {
                        return Center(child: CircularProgressIndicator());
                      }

                      if (controller.productList.isEmpty) {
                        return Center(child: Text("No products found"));
                      }

                      return GridView.builder(
                        shrinkWrap: true, // ✅ gridview height adjust করবে
                        physics: NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.all(10),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: controller.productList.length,
                        itemBuilder: (context, index) {
                          final product = controller.productList[index];
                          return GestureDetector(
                            onTap: (){
                              Get.toNamed(
                                AppRoute.productDetailsScreen,
                                arguments: product,
                              );
                            },
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Image.network(
                                      product.thumbnail,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        Text(
                                          product.title,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold, fontSize: 18,),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          "\$${product.price}",
                                          style: TextStyle(
                                              fontSize: 18, color: Colors.green,fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}