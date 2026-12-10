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
}

class UserProfile {
  const UserProfile({
    required this.name,
    required this.greeting,
    required this.subtitle,
    required this.avatarUrl,
  });

  final String name;
  final String greeting;
  final String subtitle;
  final String avatarUrl;
}

class AppointmentPreview {
  const AppointmentPreview({
    required this.title,
    required this.date,
    required this.time,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.doctorAvatarUrl,
  });

  final String title;
  final String date;
  final String time;
  final String doctorName;
  final String doctorSpecialty;
  final String doctorAvatarUrl;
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
}

class AppointmentDetails {
  const AppointmentDetails({
    required this.title,
    required this.doctorName,
    required this.clinic,
    required this.avatarUrl,
    required this.canMessage,
    required this.canCall,
    required this.canVideoCall,
    required this.paymentLabel,
    required this.payment,
    required this.detailsTitle,
    required this.description,
    required this.workingHoursTitle,
    required this.showAllHours,
    required this.timeSlots,
    required this.dateTitle,
    required this.showAllDates,
    required this.dateSlots,
    required this.bookLabel,
    required this.bookingEnabled,
  });

  final String title;
  final String doctorName;
  final String clinic;
  final String avatarUrl;
  final bool canMessage;
  final bool canCall;
  final bool canVideoCall;
  final String paymentLabel;
  final String payment;
  final String detailsTitle;
  final String description;
  final String workingHoursTitle;
  final bool showAllHours;
  final List<ChoiceSlot> timeSlots;
  final String dateTitle;
  final bool showAllDates;
  final List<ChoiceSlot> dateSlots;
  final String bookLabel;
  final bool bookingEnabled;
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
}
