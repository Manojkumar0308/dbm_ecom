import 'package:dbm_ecom/views/date_time_cubits.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class DateTimePickerScreen extends StatelessWidget {
  const DateTimePickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DateTimeCubit, DateTimeState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Cab Booking"),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                TextField(
                  readOnly: true,
                  controller: TextEditingController(text: state.pickupText),
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    labelText: "Pickup Date & Time",
                    prefixIcon: const Icon(Icons.location_on_outlined),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onTap: () =>
                      context.read<DateTimeCubit>().pickPickupDateTime(context),
                ),
                const SizedBox(height: 20),
                TextField(
                  readOnly: true,
                  controller: TextEditingController(text: state.dropText),
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    labelText: "Drop Date & Time",
                    prefixIcon: const Icon(Icons.flag_outlined),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onTap: () {
                       context.read<DateTimeCubit>().pickDropDate(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
