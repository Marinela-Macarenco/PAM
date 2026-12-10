import 'package:flutter_test/flutter_test.dart';
import 'package:medicare_lab4/data/models/medical_data_model.dart';

import 'helpers/test_data.dart';

void main() {
  test('deserializă JSON-ul API și îl poate serializa înapoi', () async {
    final model = MedicalDataModel.fromJson(
      feedJson: readFixture('feed.json'),
      detailsJson: readFixture('details.json'),
    );
    final entity = model.toEntity();

    expect(entity.user.name, 'Jonathan');
    expect(entity.doctors.first.distanceMeters, 500);
    expect(entity.appointmentDetails.payment, r'$120.00');
    expect(model.toJson()['nearbyDoctors'], hasLength(2));
  });
}
