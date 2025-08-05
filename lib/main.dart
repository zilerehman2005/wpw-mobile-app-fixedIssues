import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Views/about_us.dart';
import 'package:wpw/Views/auth/forgot_password.dart';
import 'package:wpw/Views/auth/login.dart';
import 'package:wpw/Views/auth/profile.dart';
import 'package:wpw/Views/auth/register.dart';
import 'package:wpw/Views/contact_us.dart';
import 'package:wpw/Views/faq.dart';
import 'package:wpw/Views/getting_started.dart';
import 'package:wpw/Views/home.dart';
import 'package:wpw/Views/locations/location_map.dart';
import 'package:wpw/Views/locations/manual_location.dart';
import 'package:wpw/Views/order_tracking.dart';
import 'package:wpw/Views/orders/choose_package.dart';
import 'package:wpw/Views/orders/no_checkout/project_information.dart';
import 'package:wpw/Views/orders/no_checkout/thank_you.dart';
import 'package:wpw/Views/orders/no_checkout/user_information.dart';
import 'package:wpw/Views/orders/payment_confirmation.dart';
import 'package:wpw/Views/orders/payment_screen.dart';
import 'package:wpw/Views/orders/personal_informations.dart';
import 'package:wpw/Views/orders/price_breakdown.dart';
import 'package:wpw/Views/orders/setup.dart';
import 'package:wpw/Views/orders/summary.dart';
import 'package:wpw/Views/our_promise.dart';
import 'package:wpw/Views/palettes/choose_color.dart';
import 'package:wpw/Views/palettes/number_of_colors.dart';
import 'package:wpw/Views/privacy_policy.dart';
import 'package:wpw/Views/refund_policy.dart';
import 'package:wpw/Views/terms_of_use.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'generated/l10n.dart';
import 'Provider/Language.dart';
import 'globals.dart';
// import 'l10n/app_localizations.dart';
// import 'package:localization_i18n_arb/l10n/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Stripe.publishableKey =
      'pk_test_51QQ8VxFM2vWcdhavbL0UMfClIuEL4s8w877Zd63KvjWOsrTUZjtp9TN9f1kb5V1vskhNKc26UIqz7OKvOeCzcQxM00Uq0PILZL';
  Stripe.merchantIdentifier = 'merchant.com.wepaintwell.app';
  Stripe.urlScheme = 'com.wepaintwell.wpwapp';
  await Stripe.instance.applySettings();
  var status = await Permission.location.status;

  if (status.isDenied || status.isPermanentlyDenied) {
    await Permission.location.request();
    if (Platform.isIOS) {
      await Permission.locationWhenInUse.request();
    }
  }

  await Permission.camera.request();
  await Permission.mediaLibrary.request();
  await Permission.microphone.request();

  await cleanAppDirectory();

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => PackageController()),
      ChangeNotifierProvider(create: (context) => LanguageProvider()),
    ],
    child: const MyApp(),
  ));
}

Future<void> cleanAppDirectory() async {
  final directory = await getApplicationDocumentsDirectory();
  final files = directory.listSync();

  for (var file in files) {
    try {
      if (file is File) {
        await file.delete();
      }
    } catch (e) {}
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {
      AppGlobal.lang = languageProvider.locale.languageCode;

      return MaterialApp(
        theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xff65BCA4), surface: Colors.white),
            useMaterial3: true,
            fontFamily: Platform.isIOS ? 'SFPro' : 'Poppins',
            appBarTheme: Platform.isAndroid
                ? const AppBarTheme(
                    scrolledUnderElevation: 0,
                    backgroundColor: Colors.white,
                    titleTextStyle: TextStyle(
                        fontFamily: 'PoppinsBold',
                        color: Colors.black,
                        fontSize: 16))
                : const AppBarTheme(
                    scrolledUnderElevation: 0,
                    backgroundColor: Colors.white,
                    titleTextStyle:
                        TextStyle(color: Colors.black, fontSize: 16))),
        // locale: const Locale('en'), // Optional: to test a specific locale
        // supportedLocales: AppLocalizations.supportedLocales,
        // localizationsDelegates: const [
        //   AppLocalizations.delegate,
        //   GlobalMaterialLocalizations.delegate,
        //   GlobalWidgetsLocalizations.delegate,
        //   GlobalCupertinoLocalizations.delegate,
        // ],
        locale: languageProvider.locale, // Set the locale from the provider
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate, // Generated localization delegate
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        localeResolutionCallback: (locale, supportedLocales) {
          for (var supportedLocale in supportedLocales) {
            if (supportedLocale.languageCode == locale?.languageCode &&
                supportedLocale.countryCode == locale?.countryCode) {
              return supportedLocale;
            }
          }
          return supportedLocales.first;
        },
        builder: (BuildContext context, Widget? child) {
          return Directionality(
            textDirection:
                languageProvider.isRTL ? TextDirection.rtl : TextDirection.ltr,
            child: child!,
          );
        },
        routes: {
          '/getting-started': (context) => const GettingStarted(),
          '/login': (context) => const Login(),
          '/register': (context) => const Register(),
          '/forgot-password': (context) => const ForgotPassword(),
          '/set-location': (context) => const LocationMap(),
          '/manual-location': (context) => const ManualLocation(),
          '/home': (context) => const Home(),
          '/orders/no-checkout/project-information': (context) =>
              const ProjectInformation(),
          '/orders/no-checkout/user-information': (context) =>
              const UserInformation(),
          '/orders/no-checkout/thank-you': (context) => const ThankYou(),
          '/orders/setup': (context) => const Setup(),
          '/orders/choose-package': (context) => const ChoosePackage(),
          '/orders/payment-screen': (context) => PaymentScreen(),
          '/orders/palette': (context) => const ChooseColor(),
          '/orders/number-of-colors': (context) => const NumberOfColors(),
          '/orders/personal-informations': (context) =>
              const PersonalInformations(),
          '/orders/summary': (context) => const Summary(),
          '/orders/price-breakdown': (context) => const PriceBreakdown(),
          '/orders/payment-confirmation': (context) =>
              const PaymentConfirmation(),
          '/profile': (context) => const Profile(),
          '/about-us': (context) => const AboutUs(),
          '/our-promise': (context) => const OurPromise(),
          '/privacy-policy': (context) => const PrivacyPolicy(),
          '/terms-of-use': (context) => const TermsOfUse(),
          '/refund-policy': (context) => const RefundPolicy(),
          '/faq': (context) => const Faq(),
          '/contact-us': (context) => const ContactUs(),
          '/order-tracking': (context) => const OrderTracking(),
        },
        initialRoute: '/getting-started',
        debugShowCheckedModeBanner: false,
        // builder: EasyLoading.init(),
      );
    });
  }
}
