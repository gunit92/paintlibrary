import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/provider/user_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../../provider/admin/login_provider.dart';
import '../../../provider/admin_provider.dart';
import '../../../provider/timer_provider.dart';
import '../../../utils/constants/custom_label_edittext.dart';
import '../../../utils/constants/font_size.dart';
import '../../../utils/constants/text_styles.dart';

class ActivityCustomerOtp extends HookConsumerWidget {
  ActivityCustomerOtp({super.key});

  final List<TextEditingController> _otpControllers =
  List.generate(4, (_) => TextEditingController());

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailProvider = ref.watch(authEmailProvider);
    final otpError = ref.watch(otpErrorProvider); // Watch the OTP error message
    final timerState = ref.watch(timerProvider);
    final timerNotifier = ref.read(timerProvider.notifier);
// Start the timer only if it is not running
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!timerState.isRunning) {
          timerNotifier.startTimer(120); // 2 minutes
        }
      });
    }, [
      timerState.isRunning
    ]); // Dependency array to run effect when timer state changes

    return Scaffold(
      backgroundColor: KConstantColors.backgroundColor,
      body: SizedBox(
        width: double.infinity,
        child: ResponsiveRowColumn(
          rowMainAxisAlignment: MainAxisAlignment.center,
          columnCrossAxisAlignment: CrossAxisAlignment.center,
          columnMainAxisAlignment: MainAxisAlignment.center,
          rowMainAxisSize: MainAxisSize.max,
          columnMainAxisSize: MainAxisSize.max,
          layout: ResponsiveRowColumnType.COLUMN,
          children: [
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: Image.asset(
                CustomAsset.splashLogo,
              ),
            ),
            ResponsiveRowColumnItem(rowFlex: 1, child: SizedBox(height: 30)),
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: Text(
                "Confirm Your Email Id",
                style: KCustomTextStyle.kBold(context, FontSize.kNormal,
                    KConstantColors.bgColorFaint, false, FontWeight.w700, 0.9),
                textAlign: TextAlign.center,
              ),
            ),
            ResponsiveRowColumnItem(rowFlex: 1, child: SizedBox(height: 50)),
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: Text(
                "Enter OTP",
                style: KCustomTextStyle.kBold(context, FontSize.kXLarge,
                    KConstantColors.grey, false, FontWeight.w600, 0.9),
                textAlign: TextAlign.start,
              ),
            ),
            ResponsiveRowColumnItem(rowFlex: 1, child: SizedBox(height: 20)),
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children:
                List.generate(4, (index) => _buildOtpField(index, ref)),
              ),
            ),
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 72.0, top: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Conditionally display timer icon only if remaining time is not 0
                      if (timerState.remainingTime != 0)
                        Icon(
                          Icons.timer,
                          size: 15,
                        ),
                      SizedBox(width: 5),
                      InkWell(
                        onTap: () {
                          if (!timerState.isExpired) {
                            ref.read(loginStateProvider.notifier).customerLogin(
                              emailProvider.email,
                              "",
                              context,
                              ref,
                            );
                          }
                        },
                        child: Text(
                          // Show remaining time or "Resend OTP" based on timer state
                          timerState.remainingTime != 0
                              ? '${(timerState.remainingTime ~/ 60).toString().padLeft(2, '0')}:${(timerState.remainingTime % 60).toString().padLeft(2, '0')}'
                              : 'Resend OTP',
                          style: KCustomTextStyle.kBold(
                            context,
                            FontSize.kReguler,
                            // Set text color based on whether the timer is running
                            timerState.remainingTime != 0
                                ? KConstantColors.greyColor
                                : KConstantColors.darkRedColor,
                            false,
                            FontWeight.w600,
                            0.9,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (otpError != null) // Display the error message if present
              ResponsiveRowColumnItem(
                rowFlex: 1,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: AlertLabel(label: otpError),
                ),
              ),
            ResponsiveRowColumnItem(rowFlex: 1, child: SizedBox(height: 35)),
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: Center(
                child: SizedBox(
                  height: 35,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_validateOtp(ref)) {
                        String otp = getOTP(); // Assuming getOTP() retrieves concatenated OTP
                        ref.read(loginStateProvider.notifier).verifyOTP(
                            emailProvider.email, otp, "customer", context, ref);
                        // Form is valid, perform signup
                        // context.goNamed(AppRouteCustomer.customerDashboard.name);
                      }
                    },
                    child: const Text("Verify OTP"),
                  ),
                ),
              ),
            ),
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: SizedBox(height: 50),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpField(int index, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: SizedBox(
        width: 50,
        child: TextFormField(
          controller: _otpControllers[index],
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          style: KCustomTextStyle.kSemiBold(ref.context, FontSize.kSmall14),
          maxLength: 1,
          decoration: const InputDecoration(
            counterText: '',
          ),
          validator: (value) {
            final otpValidator = ref.read(otpValidatorProvider);
            if (value == null || value.isEmpty) {
              return otpValidator;
            }
            if (!RegExp(r'^[0-9]$').hasMatch(value)) {
              return 'Enter a valid digit';
            }
            return null;
          },
          onChanged: (value) {
            if (value.length == 1 && index < 3) {
              FocusScope.of(ref.context).nextFocus();
            } else if (value.isEmpty && index > 0) {
              FocusScope.of(ref.context).previousFocus();
            }
          },
        ),
      ),
    );
  }

  bool _validateOtp(WidgetRef ref) {
    final otp = _otpControllers.map((controller) => controller.text).join();
    if (otp.length != 4 || !RegExp(r'^[0-9]{4}$').hasMatch(otp)) {
      ref.read(otpErrorProvider.notifier).state =
      'Please enter a valid 4-digit OTP.';
      return false;
    }
    return true;
  }

  String getOTP() {
    String otp = '';
    for (TextEditingController controller in _otpControllers) {
      otp += controller.text;
    }
    return otp;
  }
}
