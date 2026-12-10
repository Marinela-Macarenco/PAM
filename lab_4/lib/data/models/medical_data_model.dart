import '../../domain/entities/medical_data.dart';
import 'doctor_model.dart';

class MedicalDataModel {
  const MedicalDataModel(this._entity);

  final MedicalData _entity;

  factory MedicalDataModel.fromJson({
    required Map<String, dynamic> feedJson,
    required Map<String, dynamic> detailsJson,
  }) {
    final user = _object(feedJson['user'], 'user');
    final notifications = _object(feedJson['notifications'], 'notifications');
    final search = _object(feedJson['search'], 'search');
    final appointment = _object(feedJson['appointment'], 'appointment');
    final appointmentDoctor = _object(
      appointment['doctor'],
      'appointment.doctor',
    );

    final detailDoctor = _object(detailsJson['doctor'], 'details.doctor');
    final detailActions = _object(
      detailDoctor['actions'],
      'details.doctor.actions',
    );
    final payment = _object(detailsJson['payment'], 'details.payment');
    final details = _object(detailsJson['details'], 'details.details');
    final hours = _object(detailsJson['workingHours'], 'details.workingHours');
    final date = _object(detailsJson['date'], 'details.date');
    final actions = _object(detailsJson['actions'], 'details.actions');
    final book = _object(actions['bookAppointment'], 'bookAppointment');

    final entity = MedicalData(
      user: UserProfile(
        name: _string(user, 'name'),
        greeting: _string(user, 'greeting'),
        subtitle: _string(user, 'subtitle'),
        avatarUrl: _string(user, 'avatarUrl'),
      ),
      hasUnreadNotifications: _boolean(notifications, 'hasUnread'),
      searchHint: _string(search, 'hint'),
      appointment: AppointmentPreview(
        title: _string(appointment, 'title'),
        date: _string(appointment, 'date'),
        time: _string(appointment, 'time'),
        doctorName: _string(appointmentDoctor, 'name'),
        doctorSpecialty: _string(appointmentDoctor, 'specialty'),
        doctorAvatarUrl: _string(appointmentDoctor, 'avatarUrl'),
      ),
      services: _array(feedJson['healthServices'], 'healthServices')
          .map((value) {
            final json = _object(value, 'healthService');
            return HealthService(
              id: _string(json, 'id'),
              name: _string(json, 'name'),
              iconUrl: _string(json, 'iconUrl'),
            );
          })
          .toList(growable: false),
      doctors: _array(feedJson['nearbyDoctors'], 'nearbyDoctors')
          .map((value) => DoctorModel.fromJson(_object(value, 'doctor')))
          .map((model) => model.toEntity())
          .toList(growable: false),
      appointmentDetails: AppointmentDetails(
        title: _string(detailsJson, 'title'),
        doctorName: _string(detailDoctor, 'name'),
        clinic: _string(detailDoctor, 'clinic'),
        avatarUrl: _string(detailDoctor, 'avatarUrl'),
        canMessage: _boolean(detailActions, 'message'),
        canCall: _boolean(detailActions, 'call'),
        canVideoCall: _boolean(detailActions, 'videoCall'),
        paymentLabel: _string(payment, 'label'),
        payment: _string(payment, 'formatted'),
        detailsTitle: _string(details, 'title'),
        description: _string(details, 'description'),
        workingHoursTitle: _string(hours, 'title'),
        showAllHours: _boolean(hours, 'showAll'),
        timeSlots: _slots(hours['slots'], 'workingHours.slots'),
        dateTitle: _string(date, 'title'),
        showAllDates: _boolean(date, 'showAll'),
        dateSlots: _slots(date['slots'], 'date.slots'),
        bookLabel: _string(book, 'label'),
        bookingEnabled: _boolean(book, 'enabled'),
      ),
    );
    return MedicalDataModel(entity);
  }

  MedicalData toEntity() => _entity;

  Map<String, dynamic> toJson() {
    return {
      'user': {
        'name': _entity.user.name,
        'greeting': _entity.user.greeting,
        'subtitle': _entity.user.subtitle,
        'avatarUrl': _entity.user.avatarUrl,
      },
      'notifications': {'hasUnread': _entity.hasUnreadNotifications},
      'search': {'hint': _entity.searchHint},
      'appointment': {
        'title': _entity.appointment.title,
        'date': _entity.appointment.date,
        'time': _entity.appointment.time,
        'doctor': {
          'name': _entity.appointment.doctorName,
          'specialty': _entity.appointment.doctorSpecialty,
          'avatarUrl': _entity.appointment.doctorAvatarUrl,
        },
      },
      'healthServices': _entity.services
          .map(
            (service) => {
              'id': service.id,
              'name': service.name,
              'iconUrl': service.iconUrl,
            },
          )
          .toList(growable: false),
      'nearbyDoctors': _entity.doctors
          .map((doctor) => DoctorModel.fromEntity(doctor).toJson())
          .toList(growable: false),
    };
  }

  static List<ChoiceSlot> _slots(Object? value, String field) {
    return _array(value, field)
        .map((item) {
          final json = _object(item, field);
          return ChoiceSlot(
            id: _string(json, 'id'),
            label: _string(json, 'label'),
            selected: _boolean(json, 'selected'),
          );
        })
        .toList(growable: false);
  }

  static Map<String, dynamic> _object(Object? value, String field) {
    if (value is Map<String, dynamic>) return value;
    throw FormatException('Câmpul "$field" nu este un obiect JSON valid.');
  }

  static List<dynamic> _array(Object? value, String field) {
    if (value is List<dynamic>) return value;
    throw FormatException('Câmpul "$field" nu este o listă JSON validă.');
  }

  static String _string(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is String) return value;
    throw FormatException('Câmpul "$key" lipsește sau nu este text.');
  }

  static bool _boolean(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is bool) return value;
    throw FormatException('Câmpul "$key" lipsește sau nu este boolean.');
  }
}
