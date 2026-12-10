import 'doctor.dart';

class MedicalData {
  const MedicalData({
    required this.user,
    required this.hasUnreadNotifications,
    required this.searchHint,
    required this.appointment,
    required this.services,
    required this.doctors,
    required this.appointmentDetails,
  });

  final UserProfile user;
  final bool hasUnreadNotifications;
  final String searchHint;
  final AppointmentPreview appointment;
  final List<HealthService> services;
  final List<Doctor> doctors;
  final AppointmentDetails appointmentDetails;

  factory MedicalData.fromJson(Map<String, dynamic> json) {
    final home = json['homeScreen'] as Map<String, dynamic>;
    return MedicalData(
      user: UserProfile.fromJson(home['user'] as Map<String, dynamic>),
      hasUnreadNotifications:
          (home['notifications'] as Map<String, dynamic>)['hasUnread'] as bool,
      searchHint: (home['search'] as Map<String, dynamic>)['hint'] as String,
      appointment: AppointmentPreview.fromJson(
        home['appointment'] as Map<String, dynamic>,
      ),
      services: (home['healthServices'] as List<dynamic>)
          .map((item) => HealthService.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
      doctors: (home['nearbyDoctors'] as List<dynamic>)
          .map((item) => Doctor.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
      appointmentDetails: AppointmentDetails.fromJson(
        json['appointmentDetails'] as Map<String, dynamic>,
      ),
    );
  }
}

class UserProfile {
  const UserProfile({
    required this.greeting,
    required this.subtitle,
    required this.avatarUrl,
    required this.avatarAsset,
  });

  final String greeting;
  final String subtitle;
  final String avatarUrl;
  final String avatarAsset;

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      greeting: json['greeting'] as String,
      subtitle: json['subtitle'] as String,
      avatarUrl: json['avatarUrl'] as String? ?? '',
      avatarAsset: json['avatarAsset'] as String? ?? '',
    );
  }
}

class AppointmentPreview {
  const AppointmentPreview({
    required this.title,
    required this.date,
    required this.time,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.doctorAvatarUrl,
    required this.doctorAvatarAsset,
  });

  final String title;
  final String date;
  final String time;
  final String doctorName;
  final String doctorSpecialty;
  final String doctorAvatarUrl;
  final String doctorAvatarAsset;

  factory AppointmentPreview.fromJson(Map<String, dynamic> json) {
    final doctor = json['doctor'] as Map<String, dynamic>;
    return AppointmentPreview(
      title: json['title'] as String,
      date: json['date'] as String,
      time: json['time'] as String,
      doctorName: doctor['name'] as String,
      doctorSpecialty: doctor['specialty'] as String,
      doctorAvatarUrl: doctor['avatarUrl'] as String? ?? '',
      doctorAvatarAsset: doctor['avatarAsset'] as String? ?? '',
    );
  }
}

class HealthService {
  const HealthService({
    required this.id,
    required this.name,
    required this.iconUrl,
  });

  final String id;
  final String name;
  final String iconUrl;

  factory HealthService.fromJson(Map<String, dynamic> json) {
    return HealthService(
      id: json['id'] as String,
      name: json['name'] as String,
      iconUrl: json['iconUrl'] as String? ?? '',
    );
  }
}

class AppointmentDetails {
  const AppointmentDetails({
    required this.title,
    required this.doctorName,
    required this.clinic,
    required this.avatarUrl,
    required this.avatarAsset,
    required this.payment,
    required this.detailsTitle,
    required this.description,
    required this.workingHoursTitle,
    required this.timeSlots,
    required this.dateTitle,
    required this.dateSlots,
    required this.bookLabel,
  });

  final String title;
  final String doctorName;
  final String clinic;
  final String avatarUrl;
  final String avatarAsset;
  final String payment;
  final String detailsTitle;
  final String description;
  final String workingHoursTitle;
  final List<ChoiceSlot> timeSlots;
  final String dateTitle;
  final List<ChoiceSlot> dateSlots;
  final String bookLabel;

  factory AppointmentDetails.fromJson(Map<String, dynamic> json) {
    final doctor = json['doctor'] as Map<String, dynamic>;
    final details = json['details'] as Map<String, dynamic>;
    final hours = json['workingHours'] as Map<String, dynamic>;
    final date = json['date'] as Map<String, dynamic>;
    final action =
        (json['actions'] as Map<String, dynamic>)['bookAppointment']
            as Map<String, dynamic>;
    return AppointmentDetails(
      title: json['title'] as String,
      doctorName: doctor['name'] as String,
      clinic: doctor['clinic'] as String,
      avatarUrl: doctor['avatarUrl'] as String? ?? '',
      avatarAsset: doctor['avatarAsset'] as String? ?? '',
      payment: (json['payment'] as Map<String, dynamic>)['formatted'] as String,
      detailsTitle: details['title'] as String,
      description: details['description'] as String,
      workingHoursTitle: hours['title'] as String,
      timeSlots: (hours['slots'] as List<dynamic>)
          .map((item) => ChoiceSlot.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
      dateTitle: date['title'] as String,
      dateSlots: (date['slots'] as List<dynamic>)
          .map((item) => ChoiceSlot.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
      bookLabel: action['label'] as String,
    );
  }
}

class ChoiceSlot {
  const ChoiceSlot({
    required this.id,
    required this.label,
    required this.selected,
  });

  final String id;
  final String label;
  final bool selected;

  factory ChoiceSlot.fromJson(Map<String, dynamic> json) {
    return ChoiceSlot(
      id: json['id'] as String,
      label: json['label'] as String,
      selected: json['selected'] as bool? ?? false,
    );
  }
}
