import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../features/flights/models/flight_model.dart';

/// کارت خلاصه پرواز — در صفحات Passenger Info, Seat Selection, Payment
/// زیر Stepper نشون داده می‌شه
class FlightSummaryCard extends StatelessWidget {
  final FlightModel flight;
  final bool isDark;

  const FlightSummaryCard({super.key, required this.flight, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
            child: Text(flight.airlineCode,
                style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('${flight.fromCity} (${flight.fromCode})',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    Icon(Icons.arrow_forward,
                        size: 13, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                    Text(' ${flight.toCity} (${flight.toCode})',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '12 Jun, 2024  •  ${flight.departTime} – ${flight.arriveTime}  •  ${flight.flightNumber}',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5,
                    color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${flight.currency}${flight.price.toInt()}',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.blue,
                  )),
              Text('Per Passenger',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9,
                    color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                  )),
            ],
          ),
          Icon(Icons.keyboard_arrow_down,
              size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
        ],
      ),
    );
  }
}
