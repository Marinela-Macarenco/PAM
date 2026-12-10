import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/entities/medical_data.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key, required this.details});

  final AppointmentDetails details;

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  late int selectedTime;
  late int selectedDate;
  bool booking = false;

  @override
  void initState() {
    super.initState();
    selectedTime = _initialSelection(widget.details.timeSlots);
    selectedDate = _initialSelection(widget.details.dateSlots);
  }

  int _initialSelection(List<ChoiceSlot> slots) {
    final index = slots.indexWhere((slot) => slot.selected);
    return index < 0 ? 0 : index;
  }

  Future<void> _book() async {
    setState(() => booking = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => booking = false);
    final date = widget.details.dateSlots[selectedDate].label;
    final time = widget.details.timeSlots[selectedTime].label;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Appointment booked: $date at $time')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final details = widget.details;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          details.title,
          style: const TextStyle(
            color: AppColors.tealDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(26, 18, 26, 28),
              children: [
                _DoctorSummary(details: details),
                const SizedBox(height: 38),
                Text(
                  details.detailsTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 12),
                Text(
                  details.description,
                  style: const TextStyle(color: AppColors.muted, height: 1.4),
                ),
                const SizedBox(height: 38),
                _SectionTitle(
                  title: details.workingHoursTitle,
                  showAll: details.showAllHours,
                ),
                const SizedBox(height: 14),
                _ChoiceRow(
                  slots: details.timeSlots,
                  selected: selectedTime,
                  keyPrefix: 'time',
                  onSelected: (value) => setState(() => selectedTime = value),
                ),
                const SizedBox(height: 26),
                _SectionTitle(
                  title: details.dateTitle,
                  showAll: details.showAllDates,
                ),
                const SizedBox(height: 14),
                _ChoiceRow(
                  slots: details.dateSlots,
                  selected: selectedDate,
                  keyPrefix: 'date',
                  onSelected: (value) => setState(() => selectedDate = value),
                ),
                const SizedBox(height: 60),
                SizedBox(
                  height: 60,
                  child: FilledButton(
                    key: const Key('bookButton'),
                    onPressed: booking || !details.bookingEnabled
                        ? null
                        : _book,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.tealDark,
                    ),
                    child: booking
                        ? const SizedBox.square(
                            dimension: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            details.bookLabel,
                            style: const TextStyle(
                              fontSize: 19,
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
    );
  }
}

class _DoctorSummary extends StatelessWidget {
  const _DoctorSummary({required this.details});

  final AppointmentDetails details;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Image.network(
            details.avatarUrl,
            width: 126,
            height: 126,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              width: 126,
              height: 126,
              color: AppColors.surface,
              alignment: Alignment.center,
              child: const Icon(Icons.person_rounded, size: 54),
            ),
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                details.doctorName,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 5),
              Text(
                details.clinic,
                style: const TextStyle(color: Color(0xFF7BC8BE), fontSize: 17),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _RoundAction(
                    icon: Icons.chat_bubble_outline_rounded,
                    enabled: details.canMessage,
                  ),
                  const SizedBox(width: 8),
                  _RoundAction(
                    icon: Icons.phone_outlined,
                    enabled: details.canCall,
                  ),
                  const SizedBox(width: 8),
                  _RoundAction(
                    icon: Icons.videocam_outlined,
                    enabled: details.canVideoCall,
                  ),
                ],
              ),
              const SizedBox(height: 13),
              Row(
                children: [
                  Text(
                    details.paymentLabel,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const Spacer(),
                  Text(
                    details.payment,
                    style: const TextStyle(
                      color: Color(0xFF7BC8BE),
                      fontWeight: FontWeight.w700,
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

class _RoundAction extends StatelessWidget {
  const _RoundAction({required this.icon, required this.enabled});

  final IconData icon;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: enabled ? AppColors.mint : AppColors.surface,
      child: Icon(
        icon,
        color: enabled ? AppColors.ink : AppColors.muted,
        size: 20,
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.showAll});

  final String title;
  final bool showAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        if (showAll) const Text('See All'),
      ],
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    required this.slots,
    required this.selected,
    required this.keyPrefix,
    required this.onSelected,
  });

  final List<ChoiceSlot> slots;
  final int selected;
  final String keyPrefix;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(slots.length, (index) {
        final isSelected = selected == index;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : 6,
              right: index == slots.length - 1 ? 0 : 6,
            ),
            child: SizedBox(
              height: 56,
              child: Material(
                color: isSelected
                    ? AppColors.tealDark
                    : const Color(0xFFF5F5F6),
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  key: Key('$keyPrefix-$index'),
                  onTap: () => onSelected(index),
                  borderRadius: BorderRadius.circular(10),
                  child: Center(
                    child: FittedBox(
                      child: Text(
                        slots[index].label,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontSize: 18,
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
