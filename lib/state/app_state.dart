import 'package:flutter/material.dart';

import '../models/app_models.dart';
import '../repositories/app_repository.dart';

/// Centralized ChangeNotifier state for StayEase (auth, search, booking flow,
/// favorites, settings, and light/dark theme).
class AppState extends ChangeNotifier {
  final StayEaseRepository _repository;

  AppState({StayEaseRepository? repository})
    : _repository = repository ?? const MockStayEaseRepository() {
    _user = _repository.getDefaultUser();
    _bookings = List<Booking>.from(_repository.getInitialBookings());
    _searchResults = _repository.getHotels(destination: _destination);
    _selectedHotel = _searchResults.first;
    _selectedRoom = _selectedHotel.rooms.first;
    _latestBooking = _bookings.first;
  }

  // Theme
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleThemeMode() {
    _themeMode = _themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    notifyListeners();
  }

  // User & Auth
  late UserProfile _user;
  UserProfile get user => _user;
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;
  bool _rememberMe = false;
  bool get rememberMe => _rememberMe;

  void setRememberMe(bool value) {
    _rememberMe = value;
    notifyListeners();
  }

  void signIn({required String email}) {
    _isLoggedIn = true;
    if (email.trim().isNotEmpty) {
      _user = _user.copyWith(email: email.trim());
    }
    notifyListeners();
  }

  void signOut() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile({
    String? fullName,
    String? email,
    String? phone,
    String? language,
    String? currency,
    bool? bookingUpdates,
    bool? priceDropAlerts,
    bool? offersAndPromotions,
  }) {
    _user = _user.copyWith(
      fullName: fullName,
      email: email,
      phone: phone,
      language: language,
      currency: currency,
      bookingUpdates: bookingUpdates,
      priceDropAlerts: priceDropAlerts,
      offersAndPromotions: offersAndPromotions,
    );
    notifyListeners();
  }

  // Search & Filters
  String _destination = 'Hurghada';
  String get destination => _destination;

  String _checkInLabel = '12 Nov 2026';
  String get checkInLabel => _checkInLabel;

  String _checkOutLabel = '15 Nov 2026';
  String get checkOutLabel => _checkOutLabel;

  String _dateRangeShort = '12–15 Nov';
  String get dateRangeShort => _dateRangeShort;

  int _nights = 3;
  int get nights => _nights;

  int _guests = 2;
  int get guests => _guests;

  int _rooms = 1;
  int get rooms => _rooms;

  bool _freeCancellationOnly = false;
  bool get freeCancellationOnly => _freeCancellationOnly;

  HotelSortOption _sortOption = HotelSortOption.recommended;
  HotelSortOption get sortOption => _sortOption;

  bool _isLoadingSearch = false;
  bool get isLoadingSearch => _isLoadingSearch;

  late List<Hotel> _searchResults;
  List<Hotel> get searchResults {
    var list = List<Hotel>.from(_searchResults);
    if (_freeCancellationOnly) {
      list = list.where((h) => h.freeCancellation).toList();
    }
    switch (_sortOption) {
      case HotelSortOption.recommended:
        break;
      case HotelSortOption.priceLowToHigh:
        list.sort((a, b) => a.totalPriceForStay.compareTo(b.totalPriceForStay));
        break;
      case HotelSortOption.priceHighToLow:
        list.sort((a, b) => b.totalPriceForStay.compareTo(a.totalPriceForStay));
        break;
      case HotelSortOption.ratingHighToLow:
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }
    return list;
  }

  String get searchSummaryText =>
      '${_destination.isEmpty ? 'Hurghada' : _destination} · $_dateRangeShort · $_guests guests';

  List<PopularDestination> get popularDestinations =>
      _repository.getPopularDestinations();

  void updateSearchParams({
    String? destination,
    String? checkInLabel,
    String? checkOutLabel,
    String? dateRangeShort,
    int? nights,
    int? guests,
    int? rooms,
  }) {
    if (destination != null) _destination = destination;
    if (checkInLabel != null) _checkInLabel = checkInLabel;
    if (checkOutLabel != null) _checkOutLabel = checkOutLabel;
    if (dateRangeShort != null) _dateRangeShort = dateRangeShort;
    if (nights != null) _nights = nights;
    if (guests != null) _guests = guests;
    if (rooms != null) _rooms = rooms;
    _searchResults = _repository.getHotels(destination: _destination);
    notifyListeners();
  }

  Future<void> executeSearch({String? destination}) async {
    _isLoadingSearch = true;
    if (destination != null && destination.trim().isNotEmpty) {
      _destination = destination.trim();
    }
    notifyListeners();

    await Future<void>.delayed(const Duration(milliseconds: 220));
    _searchResults = _repository.getHotels(destination: _destination);
    _isLoadingSearch = false;
    notifyListeners();
  }

  void setFreeCancellationOnly(bool value) {
    _freeCancellationOnly = value;
    notifyListeners();
  }

  void setSortOption(HotelSortOption option) {
    _sortOption = option;
    notifyListeners();
  }

  // Selection & Booking Flow
  late Hotel _selectedHotel;
  Hotel get selectedHotel => _selectedHotel;

  late RoomType _selectedRoom;
  RoomType get selectedRoom => _selectedRoom;

  void selectHotel(Hotel hotel) {
    _selectedHotel = hotel;
    _selectedRoom = hotel.rooms.first;
    notifyListeners();
  }

  void selectRoom(RoomType room) {
    _selectedRoom = room;
    notifyListeners();
  }

  // Favorites / Saved
  final Set<String> _favoriteHotelIds = {'hotel_blue_bay'};
  Set<String> get favoriteHotelIds => _favoriteHotelIds;

  bool isFavorite(String hotelId) => _favoriteHotelIds.contains(hotelId);

  void toggleFavorite(String hotelId) {
    if (_favoriteHotelIds.contains(hotelId)) {
      _favoriteHotelIds.remove(hotelId);
    } else {
      _favoriteHotelIds.add(hotelId);
    }
    notifyListeners();
  }

  List<Hotel> get savedHotels => _repository
      .getHotels()
      .where((h) => _favoriteHotelIds.contains(h.id))
      .toList();

  // Bookings
  late List<Booking> _bookings;
  List<Booking> get bookings => List.unmodifiable(_bookings);

  late Booking _latestBooking;
  Booking get latestBooking => _latestBooking;

  Booking confirmBooking({
    required String guestName,
    required String guestEmail,
    required String guestPhone,
    required String specialRequests,
    required PaymentMethod paymentMethod,
  }) {
    final code = 'SE-2026-${10482 + _bookings.length}';
    final booking = Booking(
      referenceCode: code,
      hotel: _selectedHotel,
      room: _selectedRoom,
      guestName: guestName,
      guestEmail: guestEmail,
      guestPhone: guestPhone,
      specialRequests: specialRequests,
      dateRangeLabel: '$_checkInLabel – $_checkOutLabel',
      nights: _nights,
      paymentMethod: paymentMethod,
      status: BookingStatus.confirmed,
    );
    _bookings.insert(0, booking);
    _latestBooking = booking;
    notifyListeners();
    return booking;
  }

  void cancelBooking(String referenceCode) {
    final idx = _bookings.indexWhere((b) => b.referenceCode == referenceCode);
    if (idx != -1) {
      _bookings[idx] = _bookings[idx].copyWith(status: BookingStatus.cancelled);
      notifyListeners();
    }
  }
}
