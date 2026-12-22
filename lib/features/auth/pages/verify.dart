
import 'package:flutter_otp_verification/flutter_otp_verification.dart' hide OtpResendTimer;
import 'package:material_ui/material_ui.dart';
import 'package:otp_resend_timer/otp_resend_timer.dart' ;
// import 'package:otp_resend_timer/otp_resend_timer.dart';

class Verify extends StatefulWidget {
  final String phoneNumber;

  const new({super.key, required this.phoneNumber});

  @override
  State<Verify> createState() => _VerifyState();
}

class _VerifyState extends State<Verify> {
  final controller = OtpResendTimerController(initialTime: 100);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.security_outlined, size: 100,color:const Color.fromARGB(255, 241, 186, 3),),
                Text("کد تایید",style:Theme.of(context).textTheme.headlineLarge),
                Text('کد ارسال شده به شماره ${widget.phoneNumber} وارد کنید',style:Theme.of(context).textTheme.bodyLarge),
                OtpVerificationField(
                  length: 6,
                  // Renders 123 - 456
                  // theme: OtpFieldTheme.outlined(
                  //   brightness: Brightness.dark,
                  //   accentColor: const Color(0xFF6366F1),
                  // ),
                  entryAnimation: OtpEntryAnimation.scale,
                  onCompleted: (code) {
                    // Verify the completed 6-digit OTP code
                  },
                ),
             OtpResendTimer(
                        controller: controller,
                        // onResendClicked: _onResendClicked,
                        autoStart: true,
                        timerMessage: 'Resend OTP in ',
                        readyMessage: 'You can now resend the code',
                        holdMessage: 'Start timer to enable resend',
                        resendMessage: 'Resend',
                        timerMessageStyle: TextStyle(
                          // color: theme.primaryColor,
                          fontSize: 12,
                        ),
                        resendMessageStyle: TextStyle(
                          // color: theme.primaryColor,
                          fontSize: 12,
                        ),
                      ),
                ElevatedButton(onPressed: () {}, child: Text("تایید")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
