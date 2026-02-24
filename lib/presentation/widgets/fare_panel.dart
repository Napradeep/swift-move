import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_utils.dart';
import '../../core/constants/app_strings.dart';
import '../../logic/blocs/booking/booking_bloc.dart';
import '../../logic/blocs/booking/booking_event.dart';
import '../../logic/blocs/booking/booking_state.dart';
import '../../logic/blocs/auth/auth_bloc.dart';
import '../../logic/blocs/auth/auth_state.dart';
import '../../data/models/vehicle_model.dart';
import 'vehicle_card.dart';

class FarePanel extends StatelessWidget {
  final BookingDraftState draft;

  const FarePanel({super.key, required this.draft});

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    final userId = authState is AuthAuthenticated ? authState.user.id : 'guest';

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text(
                AppStrings.selectVehicle,
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppTheme.textPrimary),
              ),
              const Spacer(),
              if (draft.distanceKm > 0)
                Text(
                  AppUtils.formatDistance(draft.distanceKm),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: VehicleModel.available.length,
              itemBuilder: (_, i) {
                final v = VehicleModel.available[i];
                return VehicleCard(
                  vehicle: v,
                  isSelected: draft.selectedVehicle?.id == v.id,
                  estimatedFare:
                      draft.pickupPosition != null && draft.dropPosition != null
                          ? AppUtils.calculateFare(v.id, draft.distanceKm)
                          : null,
                  onTap: () =>
                      context.read<BookingBloc>().add(SelectVehicleEvent(v)),
                );
              },
            ),
          ),
          if (draft.selectedVehicle != null && draft.estimatedFare > 0) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.surfaceLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  _FareStat(
                    label: 'Estimated',
                    value: AppUtils.formatCurrency(draft.estimatedFare),
                    color: AppTheme.primaryOrange,
                  ),
                  const SizedBox(width: 12),
                  _FareStat(
                    label: 'ETA',
                    value: AppUtils.formatEta(draft.etaMinutes),
                    color: AppTheme.accentBlue,
                  ),
                  const SizedBox(width: 12),
                  _FareStat(
                    label: 'GST',
                    value: AppUtils.formatCurrency(
                        AppUtils.calculateGst(draft.estimatedFare)),
                    color: AppTheme.textSecondary,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: draft.isReadyToConfirm
                ? () => context.read<BookingBloc>().add(
                      ConfirmBookingEvent(userId: userId),
                    )
                : null,
            child: Text(
              draft.isReadyToConfirm
                  ? 'Confirm Booking — ${AppUtils.formatCurrency(AppUtils.totalWithGst(draft.estimatedFare))}'
                  : 'Select pickup, drop & vehicle',
            ),
          ),
        ],
      ),
    );
  }
}

class _FareStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _FareStat(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 10, color: AppTheme.textHint)),
          Text(value,
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 13, color: color)),
        ],
      ),
    );
  }
}
