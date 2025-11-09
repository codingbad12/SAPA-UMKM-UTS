import 'package:flutter/material.dart';
import 'auth/login.dart';
import 'auth/register.dart';
import 'dashboard/dashboard.dart';
import 'marketplace/products_list.dart';
import 'training/training_list.dart';
import 'training/training_detail.dart';
import 'training/e_learning_module.dart';
import 'umkm/profile_umkm.dart';
import 'faq/faq_list.dart';
import 'profile/edit_profile_page.dart';
import 'credit/credit_simulation.dart';
import 'permit/permit_list.dart';
import 'permit/permit_application.dart';
import 'permit/permit_detail.dart';
import 'program/program_list.dart';
import 'program/program_detail.dart';
import 'program/program_registration.dart';
import 'report/activity_report_list.dart';
import 'report/activity_report_form.dart';
import 'report/activity_report_detail.dart';
import 'forum/forum_list.dart';
import 'forum/forum_detail.dart';
import 'forum/forum_create_post.dart';
import 'community/community_training_list.dart';
import 'community/community_training_detail.dart';
import 'settings/services_menu_page.dart';
import 'settings/settings_page.dart';
import 'models/models.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Indonesian locale data for DateFormat
  await initializeDateFormatting('id_ID', null);
  runApp(const SapaUmkmApp());
}

class SapaUmkmApp extends StatelessWidget {
  const SapaUmkmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SAPA UMKM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        primaryColor: const Color.fromRGBO(168, 230, 207, 1),
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFA8E6CF),
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFA8E6CF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
      ),
      home: const LoginPage(),
      routes: {
        DashboardPage.routeName: (_) => const DashboardPage(),
        LoginPage.routeName: (_) => const LoginPage(),
        RegisterPage.routeName: (_) => const RegisterPage(),
        ProductsListPage.routeName: (_) => ProductsListPage(),
        TrainingListPage.routeName: (_) => TrainingListPage(),
        ProfileUmkmPage.routeName: (_) => ProfileUmkmPage(),
        FaqListPage.routeName: (_) => FaqListPage(),
        EditProfilePage.routeName: (_) => const EditProfilePage(),
        CreditSimulationPage.routeName: (_) => const CreditSimulationPage(),
        // Category A: Layanan Publik & Perizinan
        PermitListPage.routeName: (_) => const PermitListPage(),
        PermitApplicationPage.routeName: (_) => const PermitApplicationPage(),
        // Category B: Program Pemberdayaan Pemerintah
        ProgramListPage.routeName: (_) => const ProgramListPage(),
        // Category C: Pelaporan & Data Usaha
        ActivityReportListPage.routeName: (_) => const ActivityReportListPage(),
        ActivityReportFormPage.routeName: (_) => const ActivityReportFormPage(),
        // Category D: Komunitas & Jaringan
        ForumListPage.routeName: (_) => const ForumListPage(),
        ForumCreatePostPage.routeName: (_) => const ForumCreatePostPage(),
        // Settings & Services Menu
        ServicesMenuPage.routeName: (_) => const ServicesMenuPage(),
        '/services-menu': (_) => const ServicesMenuPage(),
        SettingsPage.routeName: (_) => const SettingsPage(),
        // Category E: Peningkatan Kompetensi
        ELearningModulePage.routeName: (context) {
          final args = ModalRoute.of(context)!.settings.arguments as Training;
          return ELearningModulePage(training: args);
        },
      },
      onGenerateRoute: (settings) {
        // Handle routes with arguments
        if (settings.name == '/permit-detail') {
          final permit = settings.arguments as PermitApplication;
          return MaterialPageRoute(
            builder: (_) => PermitDetailPage(permit: permit),
          );
        }
        if (settings.name == '/program-detail') {
          final program = settings.arguments as GovernmentProgram;
          return MaterialPageRoute(
            builder: (_) => ProgramDetailPage(program: program),
          );
        }
        if (settings.name == '/program-registration') {
          final program = settings.arguments as GovernmentProgram;
          return MaterialPageRoute(
            builder: (_) => ProgramRegistrationPage(program: program),
          );
        }
        if (settings.name == '/activity-report-detail') {
          final report = settings.arguments as ActivityReport;
          return MaterialPageRoute(
            builder: (_) => ActivityReportDetailPage(report: report),
          );
        }
        if (settings.name == '/forum-detail') {
          final post = settings.arguments as ForumPost;
          return MaterialPageRoute(
            builder: (_) => ForumDetailPage(post: post),
          );
        }
        if (settings.name == '/community-training-detail') {
          final training = settings.arguments as CommunityTraining;
          return MaterialPageRoute(
            builder: (_) => CommunityTrainingDetailPage(training: training),
          );
        }
        if (settings.name == '/training-detail') {
          final training = settings.arguments as Training;
          return MaterialPageRoute(
            builder: (_) => TrainingDetailPage(training: training),
          );
        }
        if (settings.name == '/e-learning') {
          final training = settings.arguments as Training;
          return MaterialPageRoute(
            builder: (_) => ELearningModulePage(training: training),
          );
        }
        return null;
      },
    );
  }
}
