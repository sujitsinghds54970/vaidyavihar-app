import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/localization/api_failure_localizer.dart';
import '../../../core/logging/app_logger.dart';
import '../../../core/network/json_contract.dart';
import '../../../core/security/secure_token_store.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/care_artwork.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../l10n/app_localizations.dart';
import '../../authentication/data/demo_access.dart';
import '../../bookings/data/mock_booking_repository.dart';
import '../../bookings/domain/booking_cart.dart';
import '../../bookings/domain/mock_booking.dart';
import '../../diagnostics/data/diagnostic_repositories.dart';
import '../../diagnostics/domain/diagnostic_test.dart';
import '../../home_collection/data/collection_providers.dart';
import '../../home_collection/domain/collection_models.dart';
import '../data/api_booking_repository.dart';
import '../domain/booking_status.dart';
import '../domain/booking_retry_draft.dart';
import 'booking_status_presentation.dart';
import 'booking_status_timeline.dart';

class BookingCartPage extends ConsumerWidget {
  const BookingCartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final cart = ref.watch(bookingCartProvider);
    final collectionFee = AppEnvironment.demoMode
        ? cart.collectionFeeRupees
        : 0;
    return Scaffold(
      appBar: AppBar(title: Text(strings.bookingCart)),
      body: cart.items.isEmpty
          ? ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (AppEnvironment.demoMode) const DemoBanner(),
                const SizedBox(height: 32),
                const Icon(Icons.shopping_bag_outlined, size: 52),
                const SizedBox(height: 12),
                Text(
                  strings.cartEmpty,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(strings.cartEmptyHint, textAlign: TextAlign.center),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => context.go('/explore'),
                  child: Text(strings.continueShopping),
                ),
              ],
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              children: [
                if (AppEnvironment.demoMode) const DemoBanner(),
                const SizedBox(height: 18),
                Text(
                  strings.selectedServices,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                for (final service in cart.items)
                  Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      title: Text(service.name),
                      subtitle: Text(
                        AppEnvironment.demoMode
                            ? '${service.category} · sample price'
                            : service.category,
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            formatRupees(service.priceRupees),
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          IconButton(
                            tooltip: strings.removeFromCart,
                            onPressed: () => ref
                                .read(bookingCartProvider.notifier)
                                .removeService(service.id),
                            icon: const Icon(Icons.delete_outline_rounded),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                _PriceBreakdown(
                  subtotalRupees: cart.items.fold<num>(
                    0,
                    (total, service) => total + service.priceRupees,
                  ),
                  collectionFeeRupees: collectionFee,
                  totalRupees: cart.subtotalRupees + collectionFee,
                ),
                const SizedBox(height: 18),
                OutlinedButton.icon(
                  onPressed: () => context.go('/explore'),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(strings.continueShopping),
                ),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: () =>
                      context.push('/booking/${cart.items.first.id}'),
                  child: Text(strings.continueToSchedule),
                ),
              ],
            ),
    );
  }
}

class BookingPage extends ConsumerStatefulWidget {
  const BookingPage({required this.testId, super.key});

  final String testId;

  @override
  ConsumerState<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends ConsumerState<BookingPage> {
  late final TextEditingController _addressController;
  late final TextEditingController _pincodeController;
  Position? _userPosition;
  String _branchSearchQuery = '';
  bool _isLocating = false;

  @override
  void initState() {
    super.initState();
    final cart = ref.read(bookingCartProvider);
    _addressController = TextEditingController(text: cart.address);
    _pincodeController = TextEditingController(text: cart.pincode);
  }

  @override
  void dispose() {
    _addressController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  void _continueToReview(
    BookingCartState cart,
    List<DiagnosticBranch> branches,
    List<String> availableTimes,
  ) {
    final strings = AppLocalizations.of(context);
    if (cart.items.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(strings.addServiceFirst)));
      return;
    }
    if (!availableTimes.contains(cart.timeLabel)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(strings.chooseAvailableAppointmentTime)),
      );
      return;
    }
    final selectedBranch =
        branches.where((branch) => branch.id == cart.branchId).firstOrNull ??
        branches.firstOrNull;
    if (selectedBranch == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(strings.chooseEligibleDiagnosticBranch)),
      );
      return;
    }
    final selectedServices = _servicesForBranch(selectedBranch, cart.items);
    final homeCollectionAvailable = AppEnvironment.demoMode
        ? selectedBranch.supportsHomeCollection
        : selectedServices.every((service) => service.supportsHomeCollection);
    if (cart.collectionMode == CollectionMode.home &&
        !homeCollectionAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(strings.homeCollectionUnavailableAtBranch)),
      );
      return;
    }
    if (cart.collectionMode == CollectionMode.home) {
      if (cart.address.trim().isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(strings.addressRequired)));
        return;
      }
      if (!RegExp(r'^\d{6}$').hasMatch(cart.pincode.trim())) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(strings.pincodeInvalid)));
        return;
      }
    }
    final cartController = ref.read(bookingCartProvider.notifier);
    if (cart.branchId != selectedBranch.id) {
      cartController.selectBranch(selectedBranch.id);
    }
    if (cart.appointmentDate == null) {
      cartController.selectDate(DateTime.now().add(const Duration(days: 1)));
    }
    context.push('/booking-review');
  }

  Future<void> _useCurrentLocation() async {
    setState(() => _isLocating = true);
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw Exception('Location services are disabled.');
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('Location permission was not granted.');
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 10),
        ),
      );
      if (mounted) setState(() => _userPosition = position);
    } on Exception {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).locationUnavailableFallback,
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLocating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final cart = ref.watch(bookingCartProvider);
    final serviceIds = cart.items.map((service) => service.id).join(',');
    final branchesState = ref.watch(eligibleBranchesProvider(serviceIds));
    if (!branchesState.hasValue) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.continueToSchedule)),
        body: Center(
          child: branchesState.hasError
              ? const Text('Branches could not be loaded.')
              : const CircularProgressIndicator(),
        ),
      );
    }
    final branches = branchesState.requireValue;
    final query = _branchSearchQuery.trim().toLowerCase();
    final availableBranches = branches
        .where(
          (branch) =>
              AppEnvironment.demoMode ||
              cart.items.every(
                (service) => branch.serviceFor(service.id) != null,
              ),
        )
        .where(
          (branch) =>
              query.isEmpty ||
              [
                branch.name,
                branch.city,
                branch.pincode,
                branch.addressLabel,
              ].any((value) => value.toLowerCase().contains(query)),
        )
        .toList();
    if (_userPosition case final position?) {
      availableBranches.sort((left, right) {
        final leftDistance = _branchDistanceKm(left, position);
        final rightDistance = _branchDistanceKm(right, position);
        if (leftDistance == null) return rightDistance == null ? 0 : 1;
        if (rightDistance == null) return -1;
        return leftDistance.compareTo(rightDistance);
      });
    }
    if (cart.items.isEmpty || availableBranches.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.continueToSchedule)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              cart.items.isEmpty
                  ? strings.addServiceFirst
                  : strings.noEligibleBranches,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final branch = availableBranches.firstWhere(
      (item) => item.id == cart.branchId,
      orElse: () => availableBranches.first,
    );
    final selectedServices = _servicesForBranch(branch, cart.items);
    final collectionFee = AppEnvironment.demoMode
        ? cart.collectionFeeRupees
        : 0;
    final bookingSubtotal = selectedServices.fold<num>(
      0,
      (total, service) => total + service.priceRupees,
    );
    final bookingTotal = bookingSubtotal + collectionFee;
    final localizations = MaterialLocalizations.of(context);
    final today = DateTime.now();
    final dates = [
      for (var day = 1; day <= 4; day++)
        DateTime(today.year, today.month, today.day + day),
    ];
    final selectedDate = cart.appointmentDate ?? dates.first;
    final slotDate = DateFormat('yyyy-MM-dd').format(selectedDate);
    final bookingServiceIds = selectedServices
        .map((service) => service.id)
        .join(',');
    final slotQuery =
        '${branch.id}|$bookingServiceIds|$slotDate|'
        '${cart.collectionMode == CollectionMode.home ? 'home' : 'centre'}';
    final slotsState = AppEnvironment.liveApiEnabled
        ? ref.watch(bookingSlotsProvider(slotQuery))
        : null;
    final liveSlots = slotsState != null && slotsState.hasValue
        ? slotsState.requireValue.slots
        : const <BookingSlot>[];
    final availableTimes = AppEnvironment.demoMode
        ? const ['9:30 AM', '11:00 AM', '2:30 PM']
        : liveSlots.isNotEmpty
        ? liveSlots.map((slot) => slot.label).toList(growable: false)
        : const <String>['Branch confirmation required'];

    return Scaffold(
      appBar: AppBar(title: Text(strings.continueToSchedule)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          if (AppEnvironment.demoMode) const DemoBanner(),
          const SizedBox(height: 18),
          Text(
            strings.selectedServices,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          for (final service in cart.items)
            Card(
              child: ListTile(
                title: Text(service.name),
                subtitle: Text(
                  formatRupees(
                    branch.serviceFor(service.id)?.priceRupees ??
                        service.priceRupees,
                  ),
                ),
                trailing: IconButton(
                  tooltip: strings.removeFromCart,
                  onPressed: () => ref
                      .read(bookingCartProvider.notifier)
                      .removeService(service.id),
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
              ),
            ),
          const SizedBox(height: 14),
          TextField(
            onChanged: (value) => setState(() => _branchSearchQuery = value),
            decoration: InputDecoration(
              labelText: strings.branchSearchLabel,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                tooltip: strings.useMyLocation,
                onPressed: _isLocating || AppEnvironment.demoMode
                    ? null
                    : _useCurrentLocation,
                icon: _isLocating
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.my_location_rounded),
              ),
            ),
          ),
          if (_userPosition != null)
            Padding(
              padding: EdgeInsets.only(top: 6),
              child: Text(strings.branchLocationPrivacy),
            ),
          const SizedBox(height: 8),
          Text(
            strings.chooseAvailableBranch,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: branch.id,
            isExpanded: true,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.location_on_outlined),
              labelText: strings.branch,
            ),
            items: [
              for (final item in availableBranches)
                DropdownMenuItem(
                  value: item.id,
                  child: Text(item.name, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (value) {
              if (value != null) {
                ref.read(bookingCartProvider.notifier).selectBranch(value);
              }
            },
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  SizedBox(
                    width: 72,
                    height: 72,
                    child: Semantics(
                      label: strings.illustrativeDemoBranchArt,
                      child: CareArtwork(art: CareArt.lab),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          branch.addressLabel,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          branch.openingHours.isEmpty
                              ? branch.servicesLabel
                              : branch.openingHours,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        if (_branchDistanceKm(branch, _userPosition)
                            case final distance?)
                          Text(
                            strings.branchDistance(distance.toStringAsFixed(1)),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            strings.collectionMode,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: Text(strings.atCentre),
                selected: cart.collectionMode == CollectionMode.atCentre,
                onSelected: (_) => ref
                    .read(bookingCartProvider.notifier)
                    .selectCollectionMode(CollectionMode.atCentre),
              ),
              ChoiceChip(
                label: Text(strings.homeCollection),
                selected: cart.collectionMode == CollectionMode.home,
                onSelected: (_) => ref
                    .read(bookingCartProvider.notifier)
                    .selectCollectionMode(CollectionMode.home),
              ),
            ],
          ),
          if (cart.collectionMode == CollectionMode.home &&
              (AppEnvironment.demoMode
                  ? !branch.supportsHomeCollection
                  : selectedServices.any(
                      (service) => !service.supportsHomeCollection,
                    ))) ...[
            const SizedBox(height: 8),
            Text(
              strings.homeCollectionUnavailableAtBranch,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          if (cart.collectionMode == CollectionMode.home) ...[
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person_outline_rounded),
                ),
                title: Text(strings.collectionPatientTitle),
                subtitle: Text(strings.collectionCurrentPatientBody),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/home-collection/patient'),
              ),
            ),
            const SizedBox(height: 8),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('booking-address'),
              controller: _addressController,
              textCapitalization: TextCapitalization.sentences,
              onChanged: ref.read(bookingCartProvider.notifier).updateAddress,
              decoration: InputDecoration(
                labelText: strings.addressLine,
                prefixIcon: const Icon(Icons.home_outlined),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              key: const ValueKey('booking-pincode'),
              controller: _pincodeController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              onChanged: ref.read(bookingCartProvider.notifier).updatePincode,
              decoration: InputDecoration(
                labelText: strings.pincode,
                prefixIcon: const Icon(Icons.pin_drop_outlined),
                counterText: '',
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () async {
                  final address = await context.push<CollectionAddress>(
                    '/home-collection/addresses?select=true',
                  );
                  if (address == null || !mounted) return;
                  _addressController.text =
                      '${address.addressLine}, ${address.city}';
                  _pincodeController.text = address.pincode;
                  ref
                      .read(bookingCartProvider.notifier)
                      .updateAddress(_addressController.text);
                  ref
                      .read(bookingCartProvider.notifier)
                      .updatePincode(_pincodeController.text);
                },
                icon: const Icon(Icons.bookmark_border_rounded),
                label: Text(strings.collectionChooseSavedAddress),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppEnvironment.demoMode ? strings.serviceabilitySimulated : 'The selected branch confirms test availability; address serviceability is not verified.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 20),
          Text(
            strings.chooseDate,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final date in dates)
                ChoiceChip(
                  label: Text(localizations.formatMediumDate(date)),
                  selected:
                      DateUtils.dateOnly(selectedDate) ==
                      DateUtils.dateOnly(date),
                  onSelected: (_) =>
                      ref.read(bookingCartProvider.notifier).selectDate(date),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            AppEnvironment.demoMode
                ? strings.availableSlots
                : strings.liveAppointmentTimes,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (AppEnvironment.demoMode)
                for (final time in availableTimes)
                  ChoiceChip(
                    label: Text(time),
                    selected: cart.timeLabel == time,
                    onSelected: (_) =>
                        ref.read(bookingCartProvider.notifier).selectTime(time),
                  )
              else if (!AppEnvironment.liveApiEnabled)
                Text(strings.liveSlotsNotConfigured)
              else if (slotsState!.isLoading)
                const Center(child: CircularProgressIndicator())
              else if (slotsState.hasError)
                Text(strings.appointmentTimesUnavailable)
              else if (liveSlots.isEmpty)
                ChoiceChip(
                  label: const Text('Branch confirmation required'),
                  selected: cart.timeLabel == 'Branch confirmation required',
                  onSelected: (_) => ref
                      .read(bookingCartProvider.notifier)
                      .selectTime('Branch confirmation required'),
                )
              else
                for (final slot in liveSlots)
                  ChoiceChip(
                    label: Text(slot.label),
                    selected: cart.timeLabel == slot.label,
                    onSelected: (_) => ref
                        .read(bookingCartProvider.notifier)
                        .selectTime(slot.label),
                  ),
            ],
          ),
          if (slotsState?.hasValue == true &&
              slotsState!.requireValue.requestOnly)
            Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(strings.requestTimesOnly),
            ),
          const SizedBox(height: 20),
          _PriceBreakdown(
            subtotalRupees: bookingSubtotal,
            collectionFeeRupees: collectionFee,
            totalRupees: bookingTotal,
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () =>
                _continueToReview(cart, availableBranches, availableTimes),
            child: Text(strings.continueToReview),
          ),
          const SizedBox(height: 8),
          Text(
            strings.reviewDisclosure,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class BookingReviewPage extends ConsumerStatefulWidget {
  const BookingReviewPage({super.key});

  @override
  ConsumerState<BookingReviewPage> createState() => _BookingReviewPageState();
}

class _BookingReviewPageState extends ConsumerState<BookingReviewPage> {
  bool _isSubmitting = false;
  String? _errorMessage;

  Future<void> _submitBooking({
    required BookingCartState cart,
    required DiagnosticBranch branch,
    required String appointmentDate,
    required String modeLabel,
    required DateTime date,
  }) async {
    if (_isSubmitting) return;
    final strings = AppLocalizations.of(context);
    final selectedServices = _servicesForBranch(branch, cart.items);
    if (AppEnvironment.demoMode) {
      setState(() => _isSubmitting = true);
      final first = cart.items.first;
      final bookingId = ref
          .read(mockBookingsProvider.notifier)
          .addBooking(
            testId: first.id,
            testName: first.name,
            branchId: branch.id,
            branchName: branch.name,
            dateLabel: appointmentDate,
            timeLabel: cart.timeLabel,
            modeLabel: modeLabel,
            priceRupees: first.priceRupees,
            isGuestBooking:
                ref.read(demoAccessProvider) == DemoAccess.guestPreview,
            services: cart.items,
            collectionFeeRupees: cart.collectionFeeRupees,
            appointmentDate: date,
            address: cart.address.isEmpty ? null : cart.address,
            pincode: cart.pincode.isEmpty ? null : cart.pincode,
          );
      if (cart.collectionMode == CollectionMode.home) {
        ref
            .read(demoCollectionRepositoryProvider)
            .recordBooking(
              id: bookingId,
              serviceNames: [for (final service in cart.items) service.name],
              branchName: branch.name,
              address: cart.address.isEmpty ? null : cart.address,
              pincode: cart.pincode.isEmpty ? null : cart.pincode,
              preferredDate: date,
              preferredWindow: cart.timeLabel,
            );
        ref.invalidate(collectionAppointmentsProvider);
      }
      ref.read(bookingCartProvider.notifier).clear();
      context.go('/booking-confirmation/$bookingId');
      return;
    }
    if (!AppEnvironment.liveApiEnabled) {
      setState(
        () => _errorMessage = 'Live booking is disabled until the ERP API contract is configured.',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });
    try {
      final accessToken = await ref
          .read(secureTokenStoreProvider)
          .readAccessToken();
      if (!mounted) return;
      if (accessToken == null || accessToken.isEmpty) {
        context.go('/patient-login');
        return;
      }
      final booking = await ref
          .read(bookingRepositoryProvider)
          .createBooking(
            services: selectedServices,
            branchId: branch.id,
            preferredDate: date,
            preferredTime: formatBookingTimeForApi(cart.timeLabel),
            collectionMode: cart.collectionMode,
            address: cart.address,
            pincode: cart.pincode,
            idempotencyKey: await _prepareBookingIdempotencyKey(
              ref,
              cart,
              selectedServices,
              branch.id,
              date,
            ),
            attributionToken: cart.attributionToken,
          );
      ref.invalidate(liveBookingsProvider);
      await ref.read(secureTokenStoreProvider).clearPendingBookingRequest();
      ref.read(bookingCartProvider.notifier).clear();
      if (mounted) context.go('/booking-confirmation/${booking.id}');
    } on AppFailure catch (failure) {
      if (mounted) {
        setState(() => _errorMessage = localizeApiFailure(strings, failure));
      }
    } on JsonContractException {
      if (mounted) {
        setState(
          () => _errorMessage =
              'The booking response was incomplete. Please retry.',
        );
      }
    } on Exception catch (error) {
      ref.read(appLoggerProvider).error(AppLogEvent.apiRequestFailed, error);
      if (mounted) {
        setState(
          () => _errorMessage = 'The booking outcome could not be verified. Do not submit a new request until you have checked whether a saved recovery request is available.',
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final cart = ref.watch(bookingCartProvider);
    final serviceIds = cart.items.map((service) => service.id).join(',');
    final branchesState = ref.watch(eligibleBranchesProvider(serviceIds));
    if (!branchesState.hasValue) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            AppEnvironment.demoMode
                ? strings.bookingReview
                : 'Review booking request',
          ),
        ),
        body: Center(
          child: branchesState.hasError
              ? const Text('Branches could not be loaded.')
              : const CircularProgressIndicator(),
        ),
      );
    }
    final branches = branchesState.requireValue;
    final branch = branches
        .where((item) => item.id == cart.branchId)
        .firstOrNull;
    final date = cart.appointmentDate;
    if (cart.items.isEmpty || branch == null || date == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            AppEnvironment.demoMode
                ? strings.bookingReview
                : 'Review booking request',
          ),
        ),
        body: Center(child: Text(strings.addServiceFirst)),
      );
    }

    final modeLabel = cart.collectionMode == CollectionMode.home
        ? strings.homeCollection
        : strings.atCentre;
    final collectionFee = AppEnvironment.demoMode
        ? cart.collectionFeeRupees
        : 0;
    final appointmentDate = MaterialLocalizations.of(context)
        .formatMediumDate(date);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppEnvironment.demoMode
              ? strings.bookingReview
              : 'Review booking request',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          if (AppEnvironment.demoMode) const DemoBanner(),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.selectedServices,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  for (final service in cart.items)
                    _ReviewRow(
                      label: service.name,
                      value: formatRupees(
                        branch.serviceFor(service.id)?.priceRupees ??
                            service.priceRupees,
                      ),
                    ),
                  const Divider(height: 24),
                  _ReviewRow(label: strings.branch, value: branch.name),
                  _ReviewRow(
                    label: strings.dateAndTime,
                    value: '$appointmentDate · ${cart.timeLabel}',
                  ),
                  _ReviewRow(label: strings.collectionMode, value: modeLabel),
                  if (cart.collectionMode == CollectionMode.home) ...[
                    _ReviewRow(
                      label: strings.collectionAddress,
                      value: '${cart.address}, ${cart.pincode}',
                    ),
                  ],
                  if (AppEnvironment.demoMode)
                    _ReviewRow(
                      label: strings.demoIdentity,
                      value:
                          ref.read(demoAccessProvider) ==
                              DemoAccess.guestPreview
                          ? strings.continueAsGuest
                          : strings.patientSignIn,
                    ),
                  if (ref.read(demoAccessProvider) == DemoAccess.guestPreview)
                    const _ReviewRow(
                      label: 'Guest contact',
                      value: 'Unverified; no OTP was sent or checked.',
                    ),
                  const Divider(height: 24),
                  _PriceBreakdown(
                    subtotalRupees: cart.subtotalRupees,
                    collectionFeeRupees: collectionFee,
                    totalRupees: cart.subtotalRupees + collectionFee,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            AppEnvironment.demoMode ? strings.reviewDisclosure : 'This submits a pending booking request. Payment is not collected in the app.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 10),
            Text(
              _errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => context.pop(),
            child: Text(strings.editBooking),
          ),
          if (AppEnvironment.demoMode) ...[
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => context.push('/payments/checkout'),
              icon: const Icon(Icons.lock_outline_rounded),
              label: Text(strings.paymentsSecureCheckout),
            ),
          ],
          const SizedBox(height: 8),
          FilledButton(
            onPressed: _isSubmitting
                ? null
                : () => _submitBooking(
                    cart: cart,
                    branch: branch,
                    appointmentDate: appointmentDate,
                    modeLabel: modeLabel,
                    date: date,
                  ),
            child: _isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    AppEnvironment.demoMode
                        ? strings.confirmDemoBooking
                        : 'Submit booking request',
                  ),
          ),
        ],
      ),
    );
  }
}

class BookingConfirmationPage extends ConsumerWidget {
  const BookingConfirmationPage({required this.bookingId, super.key});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final bookingState = ref.watch(liveBookingProvider(bookingId));
    final branches =
        ref.watch(diagnosticBranchesProvider).asData?.value ?? const [];
    if (!bookingState.hasValue) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.bookingCart)),
        body: Center(
          child: bookingState.hasError
              ? const Text('The booking could not be loaded.')
              : const CircularProgressIndicator(),
        ),
      );
    }
    final booking = bookingState.requireValue;
    if (booking == null) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.bookingCart)),
        body: Center(
          child: Text(
            AppEnvironment.demoMode
                ? strings.demoBookingUnavailable
                : 'This booking is unavailable.',
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppEnvironment.demoMode
              ? strings.demoBookingPrepared
              : 'Booking request received',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (AppEnvironment.demoMode) const DemoBanner(),
          const SizedBox(height: 24),
          Icon(
            Icons.event_note_rounded,
            size: 56,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 12),
          Text(
            AppEnvironment.demoMode
                ? strings.demoBookingPrepared
                : patientFacingBookingStatus(strings, booking),
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            '${AppEnvironment.demoMode ? strings.demoBookingReference : 'Booking reference'} ${booking.id.toUpperCase()}',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  for (final item in booking.items)
                    _ReviewRow(
                      label: item.testName,
                      value: formatRupees(item.priceRupees),
                    ),
                  _ReviewRow(
                    label: strings.branch,
                    value: patientFacingBookingBranch(
                      strings,
                      booking,
                      branches,
                    ),
                  ),
                  _ReviewRow(
                    label: strings.dateAndTime,
                    value: '${booking.dateLabel} · ${booking.timeLabel}',
                  ),
                  _ReviewRow(
                    label: strings.collectionMode,
                    value: booking.modeLabel,
                  ),
                  if (booking.address != null)
                    _ReviewRow(
                      label: strings.collectionAddress,
                      value: '${booking.address}, ${booking.pincode}',
                    ),
                  _PriceBreakdown(
                    subtotalRupees:
                        booking.totalRupees - booking.collectionFeeRupees,
                    collectionFeeRupees: booking.collectionFeeRupees,
                    totalRupees: booking.totalRupees,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (AppEnvironment.demoMode) ...[
                Text(
                  strings.notARealAppointment,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
              ],
              if (booking.modeLabel == strings.homeCollection)
                TextButton.icon(
                  onPressed: () =>
                      context.push('/home-collection/${booking.id}'),
                  icon: const Icon(Icons.track_changes_rounded),
                  label: Text(strings.collectionTrackingTitle),
                ),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => context.go('/home'),
                      child: Text(strings.home),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => context.go('/activity'),
                      icon: const Icon(Icons.calendar_month_outlined),
                      label: Text(strings.activity),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppointmentDetailsPage extends ConsumerStatefulWidget {
  const AppointmentDetailsPage({required this.bookingId, super.key});

  final String bookingId;

  @override
  ConsumerState<AppointmentDetailsPage> createState() =>
      _AppointmentDetailsPageState();
}

class _AppointmentDetailsPageState
    extends ConsumerState<AppointmentDetailsPage> {
  bool _isCancelling = false;
  bool _isRescheduling = false;
  String? _errorMessage;
  String? _statusMessage;

  Future<void> _rescheduleBooking(MockBooking booking) async {
    final strings = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.rescheduleBooking),
        content: Text(strings.rescheduleBookingConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.keepBooking),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.rescheduleBooking),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final today = DateTime.now();
    final selectedDate = await showDatePicker(
      context: context,
      firstDate: today,
      lastDate: today.add(const Duration(days: 90)),
      initialDate: booking.appointmentDate?.isAfter(today) == true
          ? booking.appointmentDate!
          : today.add(const Duration(days: 1)),
    );
    if (selectedDate == null || !mounted) return;

    setState(() {
      _isRescheduling = true;
      _errorMessage = null;
      _statusMessage = null;
    });
    try {
      final slots = await ref
          .read(bookingRepositoryProvider)
          .getSlots(
            branchId: booking.branchId,
            testIds: booking.items
                .map((item) => item.testId)
                .toList(growable: false),
            date: selectedDate,
            collectionMode: booking.modeLabel == strings.homeCollection
                ? 'home'
                : 'centre',
          );
      if (!mounted) return;
      if (slots.slots.isEmpty) {
        setState(() => _errorMessage = strings.noAvailableTimes);
        return;
      }
      final slot = await showModalBottomSheet<BookingSlot>(
        context: context,
        builder: (context) => SafeArea(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            children: [
              Text(
                strings.choosePreferredTime,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              for (final option in slots.slots)
                ListTile(
                  leading: const Icon(Icons.schedule_outlined),
                  title: Text(option.label),
                  subtitle: option.remainingCapacity == null
                      ? null
                      : Text('${option.remainingCapacity} preferred capacity'),
                  onTap: () => Navigator.pop(context, option),
                ),
            ],
          ),
        ),
      );
      if (slot == null || !mounted) return;
      final preferredTime = formatBookingTimeForApi(slot.label);
      if (preferredTime == null) {
        throw const JsonContractException(
          'The selected preferred time is invalid.',
        );
      }
      await ref
          .read(bookingRepositoryProvider)
          .rescheduleBooking(
            bookingId: booking.id,
            preferredDate: selectedDate,
            preferredTime: preferredTime,
          );
      ref.invalidate(liveBookingsProvider);
      if (mounted) {
        setState(() => _statusMessage = strings.bookingRescheduled);
      }
    } on AppFailure catch (failure) {
      if (mounted) {
        setState(() => _errorMessage = localizeApiFailure(strings, failure));
      }
    } on JsonContractException {
      if (mounted) {
        setState(() => _errorMessage = strings.rescheduleFailed);
      }
    } on Exception {
      if (mounted) {
        setState(() => _errorMessage = strings.rescheduleFailed);
      }
    } finally {
      if (mounted) setState(() => _isRescheduling = false);
    }
  }

  Future<void> _cancelBooking(MockBooking booking) async {
    final strings = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.cancelBooking),
        content: Text(strings.cancelBookingConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.keepBooking),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.cancelBooking),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    setState(() {
      _isCancelling = true;
      _errorMessage = null;
    });
    try {
      await ref.read(bookingRepositoryProvider).cancelBooking(booking.id);
      ref.invalidate(liveBookingsProvider);
      if (mounted) context.go('/activity');
    } on AppFailure catch (failure) {
      if (mounted) {
        setState(() => _errorMessage = localizeApiFailure(strings, failure));
      }
    } on JsonContractException {
      if (mounted) {
        setState(() => _errorMessage = strings.bookingCancellationFailed);
      }
    } on Exception {
      if (mounted) {
        setState(() => _errorMessage = strings.bookingCancellationFailed);
      }
    } finally {
      if (mounted) setState(() => _isCancelling = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final bookingsState = ref.watch(liveBookingsProvider);
    final branches =
        ref.watch(diagnosticBranchesProvider).asData?.value ?? const [];
    if (!bookingsState.hasValue) {
      return Scaffold(
        appBar: AppBar(title: const Text('Appointment details')),
        body: Center(
          child: bookingsState.hasError
              ? const Text('This appointment could not be loaded.')
              : const CircularProgressIndicator(),
        ),
      );
    }
    final bookings = bookingsState.requireValue;
    MockBooking? booking;
    for (final candidate in bookings) {
      if (candidate.id == widget.bookingId) {
        booking = candidate;
        break;
      }
    }

    if (booking == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Appointment')),
        body: Center(
          child: Text(
            AppEnvironment.demoMode
                ? 'This sample appointment is unavailable.'
                : 'This appointment is unavailable.',
          ),
        ),
      );
    }
    final branchName = patientFacingBookingBranch(strings, booking, branches);

    return Scaffold(
      appBar: AppBar(title: const Text('Appointment details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (AppEnvironment.demoMode) const DemoBanner(),
          const SizedBox(height: 18),
          Text(
            booking.items.length > 1
                ? strings.serviceCount(booking.items.length)
                : booking.testName,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 18),
          _ReviewRow(label: strings.reference, value: booking.id.toUpperCase()),
          _ReviewRow(label: strings.date, value: booking.dateLabel),
          _ReviewRow(label: strings.time, value: booking.timeLabel),
          _ReviewRow(label: strings.location, value: branchName),
          _ReviewRow(label: strings.collection, value: booking.modeLabel),
          _ReviewRow(
            label: strings.bookingStatus,
            value: patientFacingBookingStatus(strings, booking),
          ),
          _ReviewRow(
            label: AppEnvironment.demoMode ? strings.demoTotal : strings.total,
            value: formatRupees(booking.totalRupees),
          ),
          const SizedBox(height: 20),
          BookingStatusTimeline(booking: booking),
          const SizedBox(height: 12),
          if (_statusMessage != null)
            Text(
              _statusMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
          if (_errorMessage != null)
            Text(
              _errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          if (AppEnvironment.demoMode) ...[
            OutlinedButton(
              onPressed: null,
              child: Text(strings.reschedulingUnavailable),
            ),
            const SizedBox(height: 8),
            Text(
              strings.rescheduleCancelNotice,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ] else if (patientBookingState(booking) ==
                  BookingPatientState.awaitingBranchConfirmation ||
              patientBookingState(booking) ==
                  BookingPatientState.confirmed) ...[
            OutlinedButton.icon(
              onPressed: _isRescheduling
                  ? null
                  : () => _rescheduleBooking(booking!),
              icon: const Icon(Icons.event_repeat_outlined),
              label: _isRescheduling
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(strings.rescheduleBooking),
            ),
            const SizedBox(height: 8),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            OutlinedButton(
              onPressed: _isCancelling ? null : () => _cancelBooking(booking!),
              child: _isCancelling
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(strings.cancelBooking),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () => context.push('/payments/mock/${booking!.id}'),
              icon: const Icon(Icons.payments_outlined),
              label: const Text('Create mock payment order'),
            ),
          ],
        ],
      ),
    );
  }
}

List<DiagnosticTest> _servicesForBranch(
  DiagnosticBranch branch,
  List<DiagnosticTest> sourceServices,
) {
  return sourceServices
      .map((service) => branch.serviceFor(service.id) ?? service)
      .toList(growable: false);
}

double? _branchDistanceKm(DiagnosticBranch branch, Position? position) {
  if (position == null) return null;
  return verifiedDiagnosticBranchDistanceKm(
    coordinatesVerified: branch.coordinatesVerified,
    branchLatitude: branch.latitude,
    branchLongitude: branch.longitude,
    userLatitude: position.latitude,
    userLongitude: position.longitude,
  );
}

Future<String> _prepareBookingIdempotencyKey(
  WidgetRef ref,
  BookingCartState cart,
  List<DiagnosticTest> services,
  String branchId,
  DateTime date,
) async {
  final fingerprint = bookingRequestFingerprint(
    services: services,
    branchId: branchId,
    preferredDate: date,
    preferredTime: cart.timeLabel,
    collectionMode: cart.collectionMode,
    address: cart.address,
    pincode: cart.pincode,
  );
  final store = ref.read(secureTokenStoreProvider);
  final ownerScope = await store.readOwnerScope();
  if (ownerScope == null || ownerScope.isEmpty) {
    throw const AppFailure(
      code: 'authentication_required',
      message: 'Sign in again before submitting a booking request.',
    );
  }
  final storedFingerprint = await store.readPendingBookingFingerprint();
  final storedKey = await store.readPendingBookingKey();
  final storedPayload = await store.readPendingBookingPayload();
  final hasStoredRequest =
      storedFingerprint != null || (storedKey?.isNotEmpty ?? false);
  if (hasStoredRequest &&
      (storedFingerprint != fingerprint || storedKey?.isNotEmpty != true)) {
    throw const AppFailure(
      code: 'booking_outcome_uncertain',
      message: 'A previous booking may still be processing. Retry the exact same request before starting another booking.',
    );
  }
  if (hasStoredRequest) {
    if (storedPayload == null) {
      throw const AppFailure(
        code: 'booking_outcome_uncertain',
        message: 'A previous booking request cannot be safely reconstructed. Contact support before creating another booking.',
      );
    }
    final storedDraft = BookingRetryDraft.fromStored(
      idempotencyKey: storedKey!,
      fingerprint: storedFingerprint!,
      payload: storedPayload,
    );
    if (storedDraft.ownerScope != ownerScope) {
      throw const AppFailure(
        code: 'booking_outcome_uncertain',
        message: 'A previous booking belongs to another account. Recover it with the original account before creating another booking.',
      );
    }
  }
  final key = storedKey?.isNotEmpty == true
      ? storedKey!
      : cart.idempotencyKey?.isNotEmpty == true
      ? cart.idempotencyKey!
      : createBookingIdempotencyKey();
  final draft = BookingRetryDraft(
    idempotencyKey: key,
    fingerprint: fingerprint,
    ownerScope: ownerScope,
    branchId: branchId,
    testIds: services.map((service) => service.id).toList(growable: false),
    preferredDate: date,
    preferredTime: cart.timeLabel,
    collectionMode: cart.collectionMode,
    address: cart.address.trim(),
    pincode: cart.pincode.trim(),
  );
  final payload = draft.toStoredPayload();
  BookingRetryDraft.fromStored(
    idempotencyKey: key,
    fingerprint: fingerprint,
    payload: payload,
  );
  await store.writePendingBookingRequest(key, fingerprint, payload: payload);
  ref.read(bookingCartProvider.notifier).setIdempotencyKey(key);
  return key;
}

class _PriceBreakdown extends StatelessWidget {
  const _PriceBreakdown({
    required this.subtotalRupees,
    required this.collectionFeeRupees,
    required this.totalRupees,
  });

  final num subtotalRupees;
  final int collectionFeeRupees;
  final num totalRupees;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _ReviewRow(
              label: strings.subtotal,
              value: formatRupees(subtotalRupees),
            ),
            _ReviewRow(
              label: AppEnvironment.demoMode
                  ? strings.collectionFee
                  : 'Collection fee',
              value: formatRupees(collectionFeeRupees),
            ),
            const Divider(height: 20),
            _ReviewRow(
              label: AppEnvironment.demoMode ? strings.total : 'Total',
              value: formatRupees(totalRupees),
              isEmphasized: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({
    required this.label,
    required this.value,
    this.isEmphasized = false,
  });

  final String label;
  final String value;
  final bool isEmphasized;

  @override
  Widget build(BuildContext context) {
    final style = isEmphasized
        ? Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700)
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: style)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(value, textAlign: TextAlign.end, style: style),
          ),
        ],
      ),
    );
  }
}
