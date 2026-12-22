import 'package:faxi/features/auth/pages/verify.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

class Login extends StatefulWidget {
  const new({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final controller = PhoneController(initialValue: PhoneNumber.parse('+98'));
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 15,
            
              children: [
                Image.asset("assets/images/Logo.png", height: 100),
                Text("Faxi", style: Theme.of(context).textTheme.headlineLarge),
                Text(
                  "ورود به حساب",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text("شماره موبایل خود را وارد کنید"),
                SizedBox(height: 20, width: 0),
                PhoneFormField(
                  controller: controller,
            
                  // how the country selector is presented, see "Country selector" below
                  countrySelectorNavigator:
                      const CountrySelectorNavigator.page(),
            
                  // validation, see "Validation" below. Omit it for no validation.
                  validator: PhoneValidator.required(context),
            
                  // country button
                  isCountrySelectionEnabled: true,
                  isCountryButtonPersistent: true,
                  countryButtonStyle: const CountryButtonStyle(
                    showDialCode: true,
                    showIsoCode: true,
                    showFlag: true,
                    flagSize: 16,
                  ),
            
                  onChanged: (phoneNumber) =>
                      print('changed into $phoneNumber'),
            
                  // + all the parameters of TextField
                  // + all the parameters of FormField
                ),
                SizedBox(height: 20, width: 0),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Verify(
                        phoneNumber: controller.value.international,
                      )),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 15,
                    children: [
                      Text(
                        "ارسال کد تایید",
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 14,
                            ),
                      ),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
