/// Payment methods supported in StayEase checkout.
enum PaymentMethod { payByCard, payAtHotel }

/// Booking lifecycle status.
enum BookingStatus { confirmed, completed, cancelled }

/// Sort options on the Search Results screen.
enum HotelSortOption {
  recommended,
  priceLowToHigh,
  priceHighToLow,
  ratingHighToLow,
}

/// Room type offered by a hotel.
class RoomType {
  final String id;
  final String name;
  final int maxGuests;
  final String bedType;
  final int areaSqm;
  final String perkLabel;
  final int roomPrice;
  final int taxesAndFees;

  const RoomType({
    required this.id,
    required this.name,
    required this.maxGuests,
    required this.bedType,
    required this.areaSqm,
    required this.perkLabel,
    required this.roomPrice,
    required this.taxesAndFees,
  });

  int get totalPrice => roomPrice + taxesAndFees;

  String get subtitle => '$maxGuests guests · $bedType · $areaSqm m²';
}

/// Hotel listing model independent of UI widgets.
class Hotel {
  final String id;
  final String name;
  final String city;
  final String country;
  final double rating;
  final String highlights;
  final String description;
  final List<String> amenities;
  final String cancellationPolicy;
  final bool freeCancellation;
  final int nightlyPrice;
  final int totalPriceForStay;
  final List<RoomType> rooms;

  const Hotel({
    required this.id,
    required this.name,
    required this.city,
    required this.country,
    required this.rating,
    required this.highlights,
    required this.description,
    required this.amenities,
    required this.cancellationPolicy,
    required this.freeCancellation,
    required this.nightlyPrice,
    required this.totalPriceForStay,
    required this.rooms,
  });

  String get locationLabel => '$city, $country';
}

/// Popular destination card data on Home Search screen.
class PopularDestination {
  final String name;
  final String country;
  final bool useWarmTint;

  const PopularDestination({
    required this.name,
    required this.country,
    required this.useWarmTint,
  });
}

/// Confirmed booking record.
class Booking {
  final String referenceCode;
  final Hotel hotel;
  final RoomType room;
  final String guestName;
  final String guestEmail;
  final String guestPhone;
  final String specialRequests;
  final String dateRangeLabel;
  final int nights;
  final PaymentMethod paymentMethod;
  final BookingStatus status;

  const Booking({
    required this.referenceCode,
    required this.hotel,
    required this.room,
    required this.guestName,
    required this.guestEmail,
    required this.guestPhone,
    required this.specialRequests,
    required this.dateRangeLabel,
    required this.nights,
    required this.paymentMethod,
    this.status = BookingStatus.confirmed,
  });

  Booking copyWith({BookingStatus? status}) {
    return Booking(
      referenceCode: referenceCode,
      hotel: hotel,
      room: room,
      guestName: guestName,
      guestEmail: guestEmail,
      guestPhone: guestPhone,
      specialRequests: specialRequests,
      dateRangeLabel: dateRangeLabel,
      nights: nights,
      paymentMethod: paymentMethod,
      status: status ?? this.status,
    );
  }
}

/// Authenticated / profile user model.
class UserProfile {
  final String fullName;
  final String email;
  final String phone;
  final String tierLabel;
  final String language;
  final String currency;
  final bool bookingUpdates;
  final bool priceDropAlerts;
  final bool offersAndPromotions;

  const UserProfile({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.tierLabel,
    required this.language,
    required this.currency,
    required this.bookingUpdates,
    required this.priceDropAlerts,
    required this.offersAndPromotions,
  });

  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return 'SE';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  UserProfile copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? tierLabel,
    String? language,
    String? currency,
    bool? bookingUpdates,
    bool? priceDropAlerts,
    bool? offersAndPromotions,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      tierLabel: tierLabel ?? this.tierLabel,
      language: language ?? this.language,
      currency: currency ?? this.currency,
      bookingUpdates: bookingUpdates ?? this.bookingUpdates,
      priceDropAlerts: priceDropAlerts ?? this.priceDropAlerts,
      offersAndPromotions: offersAndPromotions ?? this.offersAndPromotions,
    );
  }
}
