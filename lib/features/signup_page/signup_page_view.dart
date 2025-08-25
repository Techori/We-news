import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:parichay/features/signup_page/signup_page_controller.dart';

class SignUpPageView extends GetView<SignUpPageController>
{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: _buildBody(),
    );
  }


  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 150),
          Text(
            "SignUp",
            style: TextStyle(fontSize: 52, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: TextFormField(
              maxLength: 10,
              keyboardType: TextInputType.number,
              controller: controller.phoneController,
              decoration: InputDecoration(

                counterText: "",
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                label: Text("Phone Number"),
                hintText: "9876543210",
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "+91",
                    style: TextStyle(
                      fontSize: 22,
                      height: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                border:  OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: TextFormField(
              keyboardType: TextInputType.emailAddress,
              controller: controller.emailController,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                label: Text("Email"),
                hintText: "abc@example.com",
                border:  OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              autovalidateMode: AutovalidateMode.onUnfocus,
              validator: (value){
                value = value?? '';
                if(value.isEmpty)
                  {
                    return "Please Provide valid Mail";
                  }
                if(!value.contains("@"))
                  {
                    return "Please Provide valid Mail";
                  }
                return null;

              },
            ),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Obx(
                  () => TextFormField(
                enabled: true,
                controller: controller.passwordController,
                obscureText: controller.isShowPassword.value,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  label: Text("Password"),
                  hintText: "Password here",
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Obx(
                          () =>
                      controller.isShowPassword.value
                          ? IconButton(
                        onPressed: () {
                          controller.toggle();
                        },
                        icon: Icon(Icons.remove_red_eye),
                      )
                          : IconButton(
                        onPressed: () {
                          controller.toggle();
                        },
                        icon: Icon(Icons.hide_source),
                      ),
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,

                        shape: ContinuousRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {controller.signUp();},
                      child: Text(
                        "SIGN UP",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Row(
            spacing: 0,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Already have an account? ",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              InkWell(
                onTap: (){controller.navigateToLogin();},
                child: Text(
                  "Login",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

}