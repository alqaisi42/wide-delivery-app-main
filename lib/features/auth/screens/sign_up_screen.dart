import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wide_delivery/common/basewidgets/custom_text_field_widget.dart';
import 'package:wide_delivery/common/controllers/localization_controller.dart';
import 'package:wide_delivery/utill/app_constants.dart';
import 'package:wide_delivery/utill/color_resources.dart';
import 'package:wide_delivery/utill/dimensions.dart';
import 'package:wide_delivery/utill/images.dart';
import 'package:wide_delivery/utill/styles.dart';
import 'package:wide_delivery/common/basewidgets/custom_button_widget.dart';
import 'package:wide_delivery/common/basewidgets/custom_snackbar_widget.dart';
import 'package:wide_delivery/features/dashboard/screens/dashboard_screen.dart';
import 'package:wide_delivery/features/auth/screens/login_screen.dart';

import '../../profile/controllers/profile_controller.dart';
import '../../splash/controllers/splash_controller.dart';
import '../controllers/auth_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignUpScreen(),
    );
  }
}

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();
  final FocusNode _firstNameFocus = FocusNode();
  final FocusNode _lastNameFocus = FocusNode();
  final FocusNode _identityNumberFocus = FocusNode();
  final FocusNode _addressFocus = FocusNode();

  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _identityNumberController;
  late TextEditingController _addressController;

  final GlobalKey<FormState> _formKeySignUp = GlobalKey<FormState>();
  String _countryDialCode = '880';
  String _identityType = 'Passport';
  List<File> _identityImages = [];
  File? _deliverymanImage;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _identityNumberController = TextEditingController();
    _addressController = TextEditingController();

    _countryDialCode = CountryCode.fromCountryCode(Get.find<SplashController>().configModel!.countryCode!).dialCode!;
    Get.find<AuthController>().updateCountryDialCode(_countryDialCode, isUpdate: false);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _identityNumberController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _pickIdentityImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _identityImages.add(File(pickedFile.path));
      });
    }
  }

  Future<void> _pickDeliverymanImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _deliverymanImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).canvasColor,
      body: Padding(
        padding: EdgeInsets.all(Dimensions.paddingSizeLarge),
        child: Form(
          key: _formKeySignUp,
          child: GetBuilder<AuthController>(
            builder: (authController) {
              return ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  SizedBox(height: Dimensions.topSpace),
                  Padding(
                    padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
                    child: Image.asset(
                      Images.splashLogo,
                      height: 50,
                      fit: BoxFit.scaleDown,
                      matchTextDirection: true,
                    ),
                  ),
                  Center(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(AppConstants.appName, style: rubikMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
                            Text(' APP', style: rubikMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Get.isDarkMode ? Theme.of(context).hintColor.withOpacity(.5) : Theme.of(context).primaryColor)),
                          ],
                        ),
                        SizedBox(height: Dimensions.paddingSizeDefault),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '${'welcome_to'.tr} ${AppConstants.companyName}',
                              style: rubikMedium.copyWith(fontSize: Dimensions.fontSizeExtraLarge, color: Get.isDarkMode ? Theme.of(context).hintColor.withOpacity(.5) : Theme.of(context).primaryColor),
                            ),
                            SizedBox(width: 40, child: Image.asset(Images.hand)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Dimensions.loginSpace),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('general_information'.tr, style: rubikMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Get.isDarkMode ? Theme.of(context).hintColor.withOpacity(.5) : Theme.of(context).primaryColor)),
                      SizedBox(height: Dimensions.fontSizeExtraSmall),
                      CustomTextFieldWidget(
                        hintText: 'first_name'.tr,
                        controller: _firstNameController,
                        focusNode: _firstNameFocus,
                        inputType: TextInputType.name,
                        inputAction: TextInputAction.next,
                        borderColor: Colors.grey,
                      ),
                      CustomTextFieldWidget(
                        hintText: 'last_name'.tr,
                        controller: _lastNameController,
                        focusNode: _lastNameFocus,
                        inputType: TextInputType.name,
                        inputAction: TextInputAction.next,
                        borderColor: Colors.grey,
                      ),
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: CountryCodePicker(
                              onChanged: (countryCode) {
                                setState(() {
                                  _countryDialCode = countryCode.dialCode!;
                                });
                              },
                              initialSelection: _countryDialCode,
                              favorite: [_countryDialCode],
                              showDropDownButton: true,
                            ),
                          ),
                          Expanded(
                            child: CustomTextFieldWidget(
                              hintText: 'phone'.tr,
                              controller: _emailController,
                              focusNode: _emailFocus,
                              inputType: TextInputType.phone,
                              inputAction: TextInputAction.next,
                              borderColor: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      DropdownButtonFormField<String>(
                        value: _identityType,
                        decoration: InputDecoration(
                          labelText: 'identity_type'.tr,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(Dimensions.topSpace),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                        ),
                        items: ['Passport', 'Driver\'s License', 'National ID'].map((type) => DropdownMenuItem<String>(
                          value: type,
                          child: Text(type),
                        )).toList(),
                        onChanged: (value) {
                          setState(() {
                            _identityType = value!;
                          });
                        },
                      ),
                      CustomTextFieldWidget(
                        hintText: 'identity_number'.tr,
                        controller: _identityNumberController,
                        focusNode: _identityNumberFocus,
                        inputType: TextInputType.text,
                        inputAction: TextInputAction.next,
                        borderColor: Colors.grey,
                      ),
                      CustomTextFieldWidget(
                        hintText: 'address'.tr,
                        controller: _addressController,
                        focusNode: _addressFocus,
                        inputType: TextInputType.text,
                        inputAction: TextInputAction.next,
                        borderColor: Colors.grey,
                      ),
                      SizedBox(height: Dimensions.paddingSizeDefault),
                      Text('identity_images'.tr),
                      SizedBox(height: Dimensions.paddingSizeSmall),
                      GestureDetector(
                        onTap: _pickIdentityImage,
                        child: Container(
                          height: 150,
                          width: 150,
                          decoration: BoxDecoration(
                            border: Border.all(color: Theme.of(context).primaryColor.withOpacity(.5)),
                            borderRadius: BorderRadius.circular(Dimensions.topSpace),
                          ),
                          child: _identityImages.isEmpty
                              ? Icon(Icons.add_a_photo, size: 100, color: Theme.of(context).hintColor)
                              : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _identityImages.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.file(_identityImages[index]),
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.paddingSizeDefault),
                      Text('deliveryman_image'.tr),
                      SizedBox(height: Dimensions.paddingSizeSmall),
                      GestureDetector(
                        onTap: _pickDeliverymanImage,
                        child: Container(
                          height: 150,
                          width: 150,
                          decoration: BoxDecoration(
                            border: Border.all(color: Theme.of(context).primaryColor.withOpacity(.5)),
                            borderRadius: BorderRadius.circular(Dimensions.topSpace),
                          ),
                          child: _deliverymanImage == null
                              ? Icon(Icons.add_a_photo, size: 100, color: Theme.of(context).hintColor)
                              : Image.file(_deliverymanImage!),
                        ),
                      ),
                      SizedBox(height: Dimensions.paddingSizeDefault),
                      Center(
                        child: Text('account_information'.tr, style: rubikMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Get.isDarkMode ? Theme.of(context).hintColor.withOpacity(.5) : Theme.of(context).primaryColor)),
                      ),
                      SizedBox(height: Dimensions.paddingSizeDefault),
                      CustomTextFieldWidget(
                        hintText: 'email'.tr,
                        controller: _emailController,
                        focusNode: _emailFocus,
                        inputType: TextInputType.emailAddress,
                        inputAction: TextInputAction.next,
                        borderColor: Colors.grey,
                      ),
                      CustomTextFieldWidget(
                        hintText: 'password'.tr,
                        controller: _passwordController,
                        focusNode: _passwordFocus,
                        isPassword: true,
                        isShowSuffixIcon: true,
                        inputAction: TextInputAction.next,
                        borderColor: Colors.grey,
                      ),
                      CustomTextFieldWidget(
                        hintText: 'confirm_password'.tr,
                        controller: _confirmPasswordController,
                        focusNode: _confirmPasswordFocus,
                        isPassword: true,
                        isShowSuffixIcon: true,
                        inputAction: TextInputAction.done,
                        borderColor: Colors.grey,
                      ),
                      SizedBox(height: Dimensions.paddingSizeDefault),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: CustomButtonWidget(
                              btnTxt: 'reset'.tr,
                              onTap: () {
                                // Reset form
                                _formKeySignUp.currentState!.reset();
                                _emailController.clear();
                                _passwordController.clear();
                                _confirmPasswordController.clear();
                                _firstNameController.clear();
                                _lastNameController.clear();
                                _identityNumberController.clear();
                                _addressController.clear();
                                setState(() {
                                  _identityImages.clear();
                                  _deliverymanImage = null;
                                  _identityType = 'Passport';
                                  _countryDialCode = '880';
                                });
                              },
                            ),
                          ),
                          SizedBox(width: Dimensions.paddingSizeDefault),
                          Expanded(
                            child: CustomButtonWidget(
                              btnTxt: 'submit'.tr,
                              onTap: () async {
                                if (_formKeySignUp.currentState!.validate()) {
                                  String countryCode = Get.find<AuthController>().countryCode.replaceAll('+', '');
                                  String phone = _emailController.text.trim();
                                  String password = _passwordController.text.trim();
                                  String confirmPassword = _confirmPasswordController.text.trim();
                                  String firstName = _firstNameController.text.trim();
                                  String lastName = _lastNameController.text.trim();
                                  String identityNumber = _identityNumberController.text.trim();
                                  String address = _addressController.text.trim();

                                  if (password != confirmPassword) {
                                    showCustomSnackBarWidget('passwords_do_not_match'.tr);
                                  } else {
                                    // Implement form submission
                                    // authController.register(
                                    //   firstName: firstName,
                                    //   lastName: lastName,
                                    //   phone: phone,
                                    //   password: password,
                                    //   identityType: _identityType,
                                    //   identityNumber: identityNumber,
                                    //   address: address,
                                    //   identityImages: _identityImages,
                                    //   deliverymanImage: _deliverymanImage,
                                    // ).then((status) async {
                                    //   if (status.isSuccess) {
                                    //     await Get.find<ProfileController>().getProfile();
                                    //     Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const DashboardScreen(pageIndex: 0,)));
                                    //   } else {
                                    //     showCustomSnackBarWidget(status.message);
                                    //   }
                                    // });
                                  }
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
