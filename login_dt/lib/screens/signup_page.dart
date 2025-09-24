import 'package:flutter/material.dart';
import 'package:login_dt/screens/login_page.dart';
import 'package:login_dt/widgets/custom_button.dart';
import 'package:login_dt/widgets/custom_text_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() {
    return _SignupPageState();
  }
}

class _SignupPageState extends State<SignupPage> {
  final frgtpswdColor = Color(0xffE86969);
  bool checkValue = false;

  bool isPassVisble = false;
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double screenHeight = size.height;
    final double screenWidth = size.width;

    const simpleHeight = SizedBox(
      height: 10,
    );
    const textStyle24 = TextStyle(
        color: Color(0xff000000), fontSize: 24, fontWeight: FontWeight.bold);

    return Scaffold(
      body: Padding(
        padding:
            EdgeInsets.only(left: screenWidth * .05, right: screenWidth * .05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            simpleHeight,
            const Text(
              'Signup',
              style: textStyle24,
            ),
            simpleHeight,
            const CustomTextField(
              hint: 'example@gmail.com',
            ),
            simpleHeight,
            const CustomTextField(
              hint: 'password',
            ),
            simpleHeight,
            const CustomTextField(
              hint: 'confrim pass',
            ),
            simpleHeight,
            const CustomTextField(
              hint: 'phone number',
            ),
            simpleHeight,
            simpleHeight,
            CustomButton(
              text: 'Signup',
              ontap: () {
                print('login tap');
              },
            ),
            
            simpleHeight,
                InkWell(
                  onTap:(){
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return LoginScreen();
                    }));
                  } ,
                  child: Text(
                    'Login?',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w400),
                  ),
                ),
            simpleHeight,



          ],
        ),
      ),
    );
  }
}
