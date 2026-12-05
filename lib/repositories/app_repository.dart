import '../data/mock_data.dart';
import '../models/app_models.dart';

/// Repository contract so future REST/Firebase backends can be plugged in
/// without rewriting any UI screens.
abstract class StayEaseRepository {
  List<Hotel> getHotels({String? destination});
  List<PopularDestination> getPopularDestinations();
  List<Booking> getInitialBookings();
  UserProfile getDefaultUser();
}

/// In-memory mock repository serving local StayEase data.
class MockStayEaseRepository implements StayEaseRepository {
  const MockStayEaseRepository();

  @override
  List<Hotel> getHotels({String? destination}) {
    final query = destination?.trim().toLowerCase() ?? '';
    if (query.isEmpty) {
      return MockData.hotels;
    }
    final filtered = MockData.hotels
        .where((h) => h.city.toLowerCase().contains(query))
        .toList();
    return filtered.isEmpty ? MockData.hotels : filtered;
  }

  @override
  List<PopularDestination> getPopularDestinations() =>
      MockData.popularDestinations;

  @override
  List<Booking> getInitialBookings() => MockData.initialBookings;

  @override
  UserProfile getDefaultUser() => MockData.defaultUser;
}
