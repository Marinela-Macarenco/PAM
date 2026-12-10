import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MediCareApp());
}

class AppColors {
  static const ink = Color(0xFF191D31);
  static const muted = Color(0xFF92949E);
  static const teal = Color(0xFF2EABBC);
  static const tealDark = Color(0xFF0F98B1);
  static const mint = Color(0xFFDDF2EF);
  static const surface = Color(0xFFF8F8FA);
}

class MediCareApp extends StatelessWidget {
  const MediCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MediCare',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.tealDark,
          surface: Colors.white,
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            color: AppColors.ink,
            fontSize: 25,
            fontWeight: FontWeight.w700,
          ),
          titleLarge: TextStyle(
            color: AppColors.ink,
            fontSize: 21,
            fontWeight: FontWeight.w700,
          ),
          titleMedium: TextStyle(
            color: AppColors.ink,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
          bodyMedium: TextStyle(color: AppColors.ink, fontSize: 14),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openAppointment(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const AppointmentScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _HomeHeader(),
                  const SizedBox(height: 25),
                  const _SearchField(),
                  const SizedBox(height: 22),
                  _AppointmentCard(onTap: () => _openAppointment(context)),
                  const SizedBox(height: 72),
                  const _SectionHeading(title: 'Health Services'),
                  const SizedBox(height: 17),
                  const _HealthServices(),
                  const SizedBox(height: 30),
                  const _SectionHeading(title: 'Nearby Doctor'),
                  const SizedBox(height: 17),
                  const _DoctorTile(
                    color: Color(0xFFD8E8D8),
                    icon: Icons.person_rounded,
                    name: 'Dr. Emmly Lestiryno',
                    specialty: 'General Practitioner',
                    address: '3167 Durgan Shores - 500M from you',
                  ),
                  const SizedBox(height: 22),
                  const _DoctorTile(
                    color: Color(0xFFD5DDF2),
                    icon: Icons.medical_services_rounded,
                    name: 'Dr. Sonja Littel',
                    specialty: 'Dental Specialist',
                    address: '950 Sigrid Port - 753M from you',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _Avatar(
          radius: 22,
          background: Color(0xFFF0D0A9),
          icon: Icons.person_rounded,
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, Jonathan',
                style: TextStyle(
                  color: AppColors.ink,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'May you always be healthy',
                style: TextStyle(color: AppColors.muted, fontSize: 12),
              ),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              tooltip: 'Notifications',
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: AppColors.ink,
                size: 28,
              ),
            ),
            const Positioned(
              right: 9,
              top: 8,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Color(0xFFE00014),
                  shape: BoxShape.circle,
                ),
                child: SizedBox(width: 8, height: 8),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      textField: true,
      label: 'Search something',
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 17),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Row(
          children: [
            Icon(Icons.search_rounded, color: Color(0xFFAEB7CC), size: 30),
            SizedBox(width: 15),
            Expanded(
              child: Text(
                'Search something',
                style: TextStyle(color: Color(0xFFAEB7CC), fontSize: 17),
              ),
            ),
            Icon(Icons.tune_rounded, color: Color(0xFFAEB7CC), size: 27),
          ],
        ),
      ),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: AppColors.teal,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            key: const Key('homeAppointmentCard'),
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              height: 200,
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 22, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Appointment',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const _AppointmentLine(
                      icon: Icons.edit_calendar_outlined,
                      text: '22 October, 2023',
                    ),
                    const SizedBox(height: 14),
                    const _AppointmentLine(
                      icon: Icons.schedule_rounded,
                      text: '08:00 AM - 10.30 AM',
                    ),
                    const Spacer(),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.edit_outlined,
                          color: AppColors.teal,
                          size: 26,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 22,
          right: 22,
          bottom: -48,
          child: Material(
            color: Colors.white,
            elevation: 1,
            shadowColor: Colors.black12,
            borderRadius: BorderRadius.circular(13),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(13),
              child: const SizedBox(
                height: 80,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      _Avatar(
                        radius: 23,
                        background: Color(0xFFD4E1E9),
                        icon: Icons.medical_services_rounded,
                      ),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dr. Richar Kandowen',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.ink,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Child Specialist',
                              style: TextStyle(
                                color: AppColors.muted,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chat_bubble_outline_rounded,
                        color: AppColors.ink,
                        size: 29,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AppointmentLine extends StatelessWidget {
  const _AppointmentLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 23),
        const SizedBox(width: 12),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              text,
              maxLines: 1,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            foregroundColor: AppColors.tealDark,
            padding: EdgeInsets.zero,
            minimumSize: const Size(52, 32),
          ),
          child: const Text('See All', style: TextStyle(fontSize: 13)),
        ),
      ],
    );
  }
}

class _HealthServices extends StatelessWidget {
  const _HealthServices();

  @override
  Widget build(BuildContext context) {
    const services = [
      (Icons.medical_services_outlined, 'Tooth', Color(0xFFF17B83)),
      (Icons.visibility_outlined, 'Eye', Color(0xFF54A7D7)),
      (Icons.air_rounded, 'Lungs', Color(0xFFF17B83)),
      (Icons.hearing_rounded, 'Ear', Color(0xFFF1B37E)),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: services
          .map(
            (service) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        constraints: const BoxConstraints(maxWidth: 72),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(service.$1, color: service.$3, size: 36),
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      service.$2,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _DoctorTile extends StatelessWidget {
  const _DoctorTile({
    required this.color,
    required this.icon,
    required this.name,
    required this.specialty,
    required this.address,
  });

  final Color color;
  final IconData icon;
  final String name;
  final String specialty;
  final String address;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Avatar(radius: 25, background: color, icon: icon),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  const Icon(
                    Icons.favorite_border_rounded,
                    color: AppColors.muted,
                    size: 26,
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                specialty,
                style: const TextStyle(color: AppColors.muted, fontSize: 14),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AppColors.teal,
                    size: 20,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      address,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.radius,
    required this.background,
    required this.icon,
  });

  final double radius;
  final Color background;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: background,
      child: Icon(icon, size: radius * 1.25, color: const Color(0xFF263238)),
    );
  }
}

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  int selectedTime = 1;
  int selectedDate = 0;

  static const times = ['10.00 AM', '11.00 AM', '12.00 PM'];
  static const dates = ['Sun 4', 'Mon 5', 'Tue 6'];

  void _book() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        content: Text(
          'Appointment booked: ${dates[selectedDate]} at ${times[selectedTime]}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(26, 12, 26, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _AppointmentHeader(onBack: () => Navigator.of(context).pop()),
                  const SizedBox(height: 30),
                  const _DoctorSummary(),
                  const SizedBox(height: 40),
                  Text(
                    'Details',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Worem ipsum dolor sit amet, consectetur adipiscing elit. Nunc '
                    'vulputate libero et velit interdum, ac aliquet odio mattis. Class '
                    'aptent taciti sociosqu ad litora torquent per conubia nostra, per '
                    'inceptos himenaeos. Curabitur tempus urna at turpis condimentum '
                    'lobortis. Ut commodo efficitur neque. Ut diam quam, semper iaculis '
                    'condimentum ac, vestibulum eu nisl.',
                    style: TextStyle(
                      color: Color(0xFF929292),
                      fontSize: 15,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 46),
                  const _DetailSectionTitle(title: 'Working Hours'),
                  const SizedBox(height: 18),
                  _ChoiceRow(
                    values: times,
                    selected: selectedTime,
                    keyPrefix: 'time',
                    onSelected: (index) => setState(() => selectedTime = index),
                  ),
                  const SizedBox(height: 28),
                  const _DetailSectionTitle(title: 'Date'),
                  const SizedBox(height: 18),
                  _ChoiceRow(
                    values: dates,
                    selected: selectedDate,
                    keyPrefix: 'date',
                    onSelected: (index) => setState(() => selectedDate = index),
                  ),
                  const SizedBox(height: 74),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: FilledButton(
                      key: const Key('bookButton'),
                      onPressed: _book,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.tealDark,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(11),
                        ),
                      ),
                      child: const Text(
                        'Book an Appointment',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppointmentHeader extends StatelessWidget {
  const _AppointmentHeader({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              key: const Key('backButton'),
              tooltip: 'Back',
              onPressed: onBack,
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 28,
                color: Colors.black,
              ),
            ),
          ),
          const Text(
            'Appointment',
            style: TextStyle(
              color: AppColors.tealDark,
              fontSize: 27,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _DoctorSummary extends StatelessWidget {
  const _DoctorSummary();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 126,
          height: 126,
          decoration: BoxDecoration(
            color: const Color(0xFFD9DEDF),
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(
            Icons.medical_services_rounded,
            color: Color(0xFF2B3D45),
            size: 64,
          ),
        ),
        const SizedBox(width: 20),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Dr.Upul',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  ...[
                    _ContactCircle(icon: Icons.chat_bubble_outline_rounded),
                    SizedBox(width: 8),
                    _ContactCircle(icon: Icons.phone_outlined),
                    SizedBox(width: 8),
                    _ContactCircle(icon: Icons.videocam_outlined),
                  ],
                ],
              ),
              SizedBox(height: 9),
              Text(
                'Denteeth',
                style: TextStyle(
                  color: Color(0xFF7BC8BE),
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 29),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Payment',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '\$120.00',
                      style: TextStyle(
                        color: Color(0xFF7BC8BE),
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactCircle extends StatelessWidget {
  const _ContactCircle({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: AppColors.mint,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: const Color(0xFF172A2B), size: 21),
    );
  }
}

class _DetailSectionTitle extends StatelessWidget {
  const _DetailSectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(foregroundColor: Colors.black),
          child: const Text('See All', style: TextStyle(fontSize: 16)),
        ),
      ],
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    required this.values,
    required this.selected,
    required this.keyPrefix,
    required this.onSelected,
  });

  final List<String> values;
  final int selected;
  final String keyPrefix;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(values.length, (index) {
        final isSelected = index == selected;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : 7,
              right: index == 2 ? 0 : 7,
            ),
            child: SizedBox(
              height: 57,
              child: Material(
                color: isSelected
                    ? AppColors.tealDark
                    : const Color(0xFFF5F5F6),
                borderRadius: BorderRadius.circular(11),
                child: InkWell(
                  key: Key('$keyPrefix-$index'),
                  onTap: () => onSelected(index),
                  borderRadius: BorderRadius.circular(11),
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        values[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontSize: 19,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
