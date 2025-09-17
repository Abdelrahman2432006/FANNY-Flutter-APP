import 'package:flutter/material.dart';
import 'confirm_add_product/confirm_add_product_screen.dart';
import 'package:get/get.dart';
import '../product_screen.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  bool _isImageUploaded = false;

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xff29496E);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: primaryColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "product_name_label".tr,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor),
              ),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _productNameController,
                hintText: "",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "product_name_error".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              Text(
                "product_image_label".tr,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor),
              ),
              const SizedBox(height: 8),
              _buildImageUploadBox(
                title: "product_image_upload".tr,
                isUploaded: _isImageUploaded,
                onTap: () {
                  setState(() => _isImageUploaded = true);
                  Get.snackbar(
                      "product_image_snackbar_title".tr,
                      "product_image_snackbar_message".tr);
                },
              ),

              const SizedBox(height: 20),
              Text(
                "product_description_label".tr,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor),
              ),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _descriptionController,
                hintText: "",
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "product_description_error".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              Text(
                "product_price_field_label".tr,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor),
              ),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _priceController,
                hintText: "product_price_hint".tr,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty || double.tryParse(value) == null) {
                    return "product_price_error".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: _saveProduct,
                  child:  Text(
                    "product_save_button".tr,
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    String? hintText,
    int? maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.green),
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(color: Color(0xff29496E)),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      ),
    );
  }

  Widget _buildImageUploadBox({
    required String title,
    required bool isUploaded,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              color: isUploaded ? Colors.green : Color(0xff29496E),
              width: isUploaded ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isUploaded ? Icons.check_circle_outline : Icons.upload_file,
                  size: 50,
                  color: isUploaded ? Colors.green : Color(0xff29496E),
                ),
                SizedBox(height: 8),
                Text(
                  isUploaded ? "product_image_uploaded_success".tr : title,
                  style: TextStyle(
                    color: isUploaded ? Colors.green : Color(0xff29496E),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  void _saveProduct() async {
    if (_formKey.currentState!.validate() && _isImageUploaded) {
      final newProduct = Product(
        name: _productNameController.text,
        price: "${_priceController.text}" + "product_price_currency".tr,
        imagePath: "assets/images/image_home/product.png", // replace with real image path
      );

      await Get.to(() => ConfirmAddProductScreen());

      Get.back(result: newProduct);
    } else {
      Get.snackbar("product_error_title".tr, "product_error_message".tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    }
  }
}