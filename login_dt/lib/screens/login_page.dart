import 'package:flutter/material.dart';
import 'package:login_dt/screens/signup_page.dart';
import 'package:login_dt/widgets/custom_button.dart';
import 'package:login_dt/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final frgtpswdColor = Color(0xffE86969);
  bool checkValue = false;

  bool isPassVisble = false;
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    const simpleHeight = SizedBox(
      height: 10,
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.amber,
        title: Text('My login age'),
      ),
      bottomNavigationBar: BottomNavigationBar(items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
        BottomNavigationBarItem(icon: Icon(Icons.abc), label: 'abc'),
      ]),
      body: Padding(
        padding:
            EdgeInsets.only(left: screenWidth * .05, right: screenWidth * .05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            simpleHeight,
            const Text(
              'Hi, Welcome Back! 👋',
              style: TextStyle(
                  color: Color(0xff000000),
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
            simpleHeight,
            const CustomTextField(
              title: 'Email',
              hint: 'example@gmail.com',
            ),
            simpleHeight,
            CustomTextField(
              suffixWidget: IconButton(
                  onPressed: () {
                    setState(() {
                      isPassVisble = !isPassVisble;
                    });
                  },
                  icon: Icon(
                    isPassVisble ? Icons.visibility_off : Icons.visibility,
                    color: Colors.black,
                  )),
              title: 'Password',
              hint: '123456',
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /////first item
                Row(
                  children: [
                    Checkbox(
                        value: checkValue,
                        onChanged: (value) {
                          setState(() {
                            checkValue = !checkValue;
                          });
                        }),
                    const Text(
                      'Remember Me',
                      style: TextStyle(
                          color: Color(0xff000C14),
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                /////second item
                Text(
                  'Forgot Password?',
                  style: TextStyle(
                      color: frgtpswdColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w400),
                ),
              ],
            ),
            simpleHeight,
            simpleHeight,
            CustomButton(
              text: 'Login',
              ontap: () {
                print('login tap');
              },
            ),
            simpleHeight,
            InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return SignupPage();
                }));
              },
              child: const Text(
                'Signup?',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w400),
              ),
            ),
            simpleHeight,
            simpleHeight,
            CustomButton(
              text: 'Login With facebook',
              icon: Icons.facebook,
              ontap: () {
                print('login tap');
              },
            ),
            simpleHeight,
            CustomButton(
              text: 'Login With facebook',
              icon: Icons.facebook,
              ontap: () {
                print('login tap');
              },
              borderColor: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
