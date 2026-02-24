import 'package:flutter_bloc/flutter_bloc.dart';
import 'booking_event.dart';
import 'booking_state.dart';
import '../../../data/repositories/booking_repository.dart';
import '../../../data/models/booking_model.dart';
import '../../../core/utils/app_utils.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookingRepository _bookingRepository;

  BookingBloc({required BookingRepository bookingRepository})
      : _bookingRepository = bookingRepository,
        super(const BookingInitial()) {
    on<SetPickupEvent>(_onSetPickup);
    on<SetDropEvent>(_onSetDrop);
    on<SelectVehicleEvent>(_onSelectVehicle);
    on<SetScheduleEvent>(_onSetSchedule);
    on<ConfirmBookingEvent>(_onConfirmBooking);
    on<CancelBookingEvent>(_onCancelBooking);
    on<LoadBookingHistoryEvent>(_onLoadHistory);
    on<ResetBookingEvent>(_onReset);
  }

  BookingDraftState get _currentDraft {
    final s = state;
    return s is BookingDraftState ? s : const BookingDraftState();
  }

  void _recalculate(BookingDraftState draft, Emitter<BookingState> emit) {
    if (draft.pickupPosition == null || draft.dropPosition == null) {
      emit(draft);
      return;
    }
    final dist = AppUtils.calculateDistance(
      draft.pickupPosition!.latitude,
      draft.pickupPosition!.longitude,
      draft.dropPosition!.latitude,
      draft.dropPosition!.longitude,
    );
    final fare = draft.selectedVehicle != null
        ? AppUtils.calculateFare(draft.selectedVehicle!.id, dist)
        : 0.0;
    final eta = AppUtils.estimateEta(dist);
    emit(draft.copyWith(
      distanceKm: dist,
      estimatedFare: fare,
      etaMinutes: eta,
    ));
  }

  Future<void> _onSetPickup(
    SetPickupEvent event,
    Emitter<BookingState> emit,
  ) async {
    final draft = _currentDraft.copyWith(
      pickupPosition: event.position,
      pickupAddress: event.address,
    );
    _recalculate(draft, emit);
  }

  Future<void> _onSetDrop(
    SetDropEvent event,
    Emitter<BookingState> emit,
  ) async {
    final draft = _currentDraft.copyWith(
      dropPosition: event.position,
      dropAddress: event.address,
    );
    _recalculate(draft, emit);
  }

  Future<void> _onSelectVehicle(
    SelectVehicleEvent event,
    Emitter<BookingState> emit,
  ) async {
    final draft = _currentDraft.copyWith(selectedVehicle: event.vehicle);
    _recalculate(draft, emit);
  }

  Future<void> _onSetSchedule(
    SetScheduleEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(_currentDraft.copyWith(scheduledAt: event.scheduledAt));
  }

  Future<void> _onConfirmBooking(
    ConfirmBookingEvent event,
    Emitter<BookingState> emit,
  ) async {
    final draft = _currentDraft;
    if (!draft.isReadyToConfirm) {
      emit(const BookingError('Please select pickup, drop and vehicle.'));
      return;
    }
    emit(const BookingLoading());
    try {
      final baseFare = draft.estimatedFare;
      final gst = AppUtils.calculateGst(baseFare);
      final booking = BookingModel(
        id: AppUtils.generateId(),
        userId: event.userId,
        vehicleType: draft.selectedVehicle!.id,
        pickupLat: draft.pickupPosition!.latitude,
        pickupLng: draft.pickupPosition!.longitude,
        pickupAddress: draft.pickupAddress ?? '',
        dropLat: draft.dropPosition!.latitude,
        dropLng: draft.dropPosition!.longitude,
        dropAddress: draft.dropAddress ?? '',
        distanceKm: draft.distanceKm,
        baseFare: baseFare,
        gstAmount: gst,
        totalFare: baseFare + gst,
        status: 'pending',
        paymentMethod: event.paymentMethod,
        createdAt: DateTime.now(),
        scheduledAt: draft.scheduledAt,
        etaMinutes: draft.etaMinutes,
        goodsDescription: event.goodsDescription,
      );
      final created = await _bookingRepository.createBooking(booking);
      emit(BookingConfirmedState(created));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onCancelBooking(
    CancelBookingEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      await _bookingRepository.cancelBooking(event.bookingId);
      emit(const BookingInitial());
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onLoadHistory(
    LoadBookingHistoryEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      final bookings = await _bookingRepository.getBookingHistory(event.userId);
      emit(BookingHistoryLoaded(bookings));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onReset(
    ResetBookingEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingInitial());
  }
}
