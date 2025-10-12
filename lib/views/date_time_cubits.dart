// import 'package:bloc/bloc.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class DateTimeState {
//   final String pickupText;
//   final String dropText;
//   final DateTime? pickupDateTime;
//   final DateTime? dropDateTime;

//   DateTimeState({
//     this.pickupText = '',
//     this.dropText = '',
//     this.pickupDateTime,
//     this.dropDateTime,
//   });

//   DateTimeState copyWith({
//     String? pickupText,
//     String? dropText,
//     DateTime? pickupDateTime,
//     DateTime? dropDateTime,
//   }) {
//     return DateTimeState(
//       pickupText: pickupText ?? this.pickupText,
//       dropText: dropText ?? this.dropText,
//       pickupDateTime: pickupDateTime ?? this.pickupDateTime,
//       dropDateTime: dropDateTime ?? this.dropDateTime,
//     );
//   }
// }

// class DateTimeCubit extends Cubit<DateTimeState> {
//   DateTimeCubit() : super(DateTimeState());

//   /// Pick pickup datetime and auto trigger drop datetime
//   Future<void> pickPickupDateTime(BuildContext context) async {
//     final DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2100),
//     );

//     if (pickedDate == null) return;

//     final TimeOfDay? pickedTime = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );

//     if (pickedTime == null) return;

//     final DateTime pickupDateTime = DateTime(
//       pickedDate.year,
//       pickedDate.month,
//       pickedDate.day,
//       pickedTime.hour,
//       pickedTime.minute,
//     );

//     final String pickupText =
//         DateFormat('dd MMM yyyy, hh:mm a').format(pickupDateTime);

//     emit(state.copyWith(
//       pickupDateTime: pickupDateTime,
//       pickupText: pickupText,
//     ));

//     // Show snackbar message before opening drop picker
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text("Pickup selected! Opening drop date & time picker..."),
//         duration: Duration(seconds: 2),
//       ),
//     );

//     // Wait a bit before opening drop picker
//     await Future.delayed(const Duration(milliseconds: 800));
//     await pickDropDateTime(context);
//   }

//   /// Pick drop datetime (after pickup)
//   Future<void> pickDropDateTime(BuildContext context) async {
//     final DateTime initialDate = state.pickupDateTime ?? DateTime.now();

//     final DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: initialDate,
//       firstDate: initialDate,
//       lastDate: DateTime(2100),
//     );

//     if (pickedDate == null) return;

//     final TimeOfDay? pickedTime = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.fromDateTime(
//         initialDate.add(const Duration(hours: 1)),
//       ),
//     );

//     if (pickedTime == null) return;

//     final DateTime dropDateTime = DateTime(
//       pickedDate.year,
//       pickedDate.month,
//       pickedDate.day,
//       pickedTime.hour,
//       pickedTime.minute,
//     );

//     final String dropText =
//         DateFormat('dd MMM yyyy, hh:mm a').format(dropDateTime);

//     emit(state.copyWith(
//       dropDateTime: dropDateTime,
//       dropText: dropText,
//     ));

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text("Drop date & time selected successfully!"),
//         duration: Duration(seconds: 2),
//       ),
//     );
//   }
// }


import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateTimeState {
  final String pickupText;
  final String dropText;
  final DateTime? pickupDateTime;
  final DateTime? dropDate;

  DateTimeState({
    this.pickupText = '',
    this.dropText = '',
    this.pickupDateTime,
    this.dropDate,
  });

  DateTimeState copyWith({
    String? pickupText,
    String? dropText,
    DateTime? pickupDateTime,
    DateTime? dropDate,
  }) {
    return DateTimeState(
      pickupText: pickupText ?? this.pickupText,
      dropText: dropText ?? this.dropText,
      pickupDateTime: pickupDateTime ?? this.pickupDateTime,
      dropDate: dropDate ?? this.dropDate,
    );
  }
}

class DateTimeCubit extends Cubit<DateTimeState> {
  DateTimeCubit() : super(DateTimeState());

  /// Pick pickup date + time
  Future<void> pickPickupDateTime(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate == null) return;

    // ignore: use_build_context_synchronously
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime == null) return;

    final DateTime pickupDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    final String pickupText =
        DateFormat('dd MMM yyyy, hh:mm a').format(pickupDateTime);

    emit(state.copyWith(
      pickupDateTime: pickupDateTime,
      pickupText: pickupText,
    ));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Pickup selected! Opening drop date picker..."),
        duration: Duration(seconds: 2),
      ),
    );

    await Future.delayed(const Duration(milliseconds: 800));
    await pickDropDate(context);
  }

  /// Pick only drop date (no time)
  Future<void> pickDropDate(BuildContext context) async {
    final DateTime initialDate = state.pickupDateTime ?? DateTime.now();

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: initialDate,
      lastDate: DateTime(2100),
    );

    if (pickedDate == null) return;

    final String dropText = DateFormat('dd MMM yyyy').format(pickedDate);

    emit(state.copyWith(
      dropDate: pickedDate,
      dropText: dropText,
    ));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Drop date selected successfully!"),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
