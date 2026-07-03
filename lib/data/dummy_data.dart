import 'package:flutter/material.dart';

class SalonServiceData {
  final int id;
  final String name;
  final String category;
  final String duration;
  final int price;
  final double rating;
  final String description;
  final IconData icon;
  final Color color;

  const SalonServiceData({
    required this.id,
    required this.name,
    required this.category,
    required this.duration,
    required this.price,
    required this.rating,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class SalonBookingData {
  final int id;
  final String customerName;
  final String serviceName;
  final String stylistName;
  final String date;
  final String time;
  final String status;
  final int price;
  final IconData icon;
  final Color color;

  const SalonBookingData({
    required this.id,
    required this.customerName,
    required this.serviceName,
    required this.stylistName,
    required this.date,
    required this.time,
    required this.status,
    required this.price,
    required this.icon,
    required this.color,
  });
}

class SalonCustomerData {
  final int id;
  final String name;
  final String phone;
  final String membership;
  final int totalVisit;
  final int totalSpent;
  final String lastTreatment;
  final IconData icon;
  final Color color;

  const SalonCustomerData({
    required this.id,
    required this.name,
    required this.phone,
    required this.membership,
    required this.totalVisit,
    required this.totalSpent,
    required this.lastTreatment,
    required this.icon,
    required this.color,
  });
}

class SalonHistoryData {
  final int id;
  final String customerName;
  final String treatment;
  final String date;
  final String stylistName;
  final int price;
  final String paymentStatus;
  final String note;
  final IconData icon;
  final Color color;

  const SalonHistoryData({
    required this.id,
    required this.customerName,
    required this.treatment,
    required this.date,
    required this.stylistName,
    required this.price,
    required this.paymentStatus,
    required this.note,
    required this.icon,
    required this.color,
  });
}

class DummyData {
  static const List<SalonServiceData> services = [
    SalonServiceData(
      id: 1,
      name: 'Hair Spa Premium',
      category: 'Hair Care',
      duration: '60 menit',
      price: 120000,
      rating: 4.8,
      description: 'Perawatan rambut dengan vitamin dan steam agar rambut lebih sehat.',
      icon: Icons.spa_rounded,
      color: Color(0xFFE85D9E),
    ),
    SalonServiceData(
      id: 2,
      name: 'Creambath Relaxing',
      category: 'Hair Care',
      duration: '45 menit',
      price: 85000,
      rating: 4.7,
      description: 'Creambath dengan pijatan kepala ringan untuk relaksasi.',
      icon: Icons.self_improvement_rounded,
      color: Color(0xFF35C486),
    ),
    SalonServiceData(
      id: 3,
      name: 'Hair Coloring Soft Brown',
      category: 'Coloring',
      duration: '120 menit',
      price: 250000,
      rating: 4.9,
      description: 'Pewarnaan rambut warna soft brown dengan hasil natural.',
      icon: Icons.palette_rounded,
      color: Color(0xFFFFB6D9),
    ),
    SalonServiceData(
      id: 4,
      name: 'Haircut Korean Style',
      category: 'Haircut',
      duration: '40 menit',
      price: 70000,
      rating: 4.6,
      description: 'Potongan rambut modern dengan gaya Korean look.',
      icon: Icons.content_cut_rounded,
      color: Color(0xFFFFD166),
    ),
    SalonServiceData(
      id: 5,
      name: 'Facial Glow Treatment',
      category: 'Face Care',
      duration: '75 menit',
      price: 160000,
      rating: 4.8,
      description: 'Facial untuk membantu wajah terlihat lebih fresh dan bersih.',
      icon: Icons.face_retouching_natural_rounded,
      color: Color(0xFFE8DDFF),
    ),
    SalonServiceData(
      id: 6,
      name: 'Manicure Basic',
      category: 'Nail Care',
      duration: '45 menit',
      price: 90000,
      rating: 4.5,
      description: 'Perawatan kuku tangan agar terlihat bersih dan rapi.',
      icon: Icons.back_hand_rounded,
      color: Color(0xFFFFD8C2),
    ),
    SalonServiceData(
      id: 7,
      name: 'Pedicure Spa',
      category: 'Nail Care',
      duration: '50 menit',
      price: 95000,
      rating: 4.6,
      description: 'Perawatan kaki dan kuku dengan scrub dan massage ringan.',
      icon: Icons.airline_seat_legroom_extra_rounded,
      color: Color(0xFFD9F7E8),
    ),
    SalonServiceData(
      id: 8,
      name: 'Makeup Graduation',
      category: 'Makeup',
      duration: '90 menit',
      price: 300000,
      rating: 4.9,
      description: 'Makeup untuk acara graduation, wisuda, atau foto formal.',
      icon: Icons.brush_rounded,
      color: Color(0xFFDDEEFF),
    ),
  ];

  static const List<SalonBookingData> bookings = [
    SalonBookingData(
      id: 1,
      customerName: 'Nadia Deldiana',
      serviceName: 'Hair Spa Premium',
      stylistName: 'Queen Stylist',
      date: '12 Mar 2026',
      time: '10:00',
      status: 'Confirmed',
      price: 120000,
      icon: Icons.verified_rounded,
      color: Color(0xFFE85D9E),
    ),
    SalonBookingData(
      id: 2,
      customerName: 'Siti Rahmah',
      serviceName: 'Facial Glow Treatment',
      stylistName: 'Maya Beauty',
      date: '12 Mar 2026',
      time: '13:30',
      status: 'Waiting',
      price: 160000,
      icon: Icons.schedule_rounded,
      color: Color(0xFFFFD166),
    ),
    SalonBookingData(
      id: 3,
      customerName: 'Aulia Putri',
      serviceName: 'Hair Coloring Soft Brown',
      stylistName: 'Lia Colorist',
      date: '13 Mar 2026',
      time: '09:00',
      status: 'Confirmed',
      price: 250000,
      icon: Icons.verified_rounded,
      color: Color(0xFF35C486),
    ),
    SalonBookingData(
      id: 4,
      customerName: 'Nur Qamari',
      serviceName: 'Makeup Graduation',
      stylistName: 'Queen Stylist',
      date: '13 Mar 2026',
      time: '15:00',
      status: 'Pending',
      price: 300000,
      icon: Icons.pending_rounded,
      color: Color(0xFFFF5C7A),
    ),
    SalonBookingData(
      id: 5,
      customerName: 'Cut Azzahra',
      serviceName: 'Manicure Basic',
      stylistName: 'Nail Artist',
      date: '14 Mar 2026',
      time: '11:00',
      status: 'Confirmed',
      price: 90000,
      icon: Icons.verified_rounded,
      color: Color(0xFFE8DDFF),
    ),
  ];

  static const List<SalonCustomerData> customers = [
    SalonCustomerData(
      id: 1,
      name: 'Nadia Deldiana',
      phone: '0822-1110-1002',
      membership: 'Gold Member',
      totalVisit: 8,
      totalSpent: 950000,
      lastTreatment: 'Hair Spa Premium',
      icon: Icons.person_rounded,
      color: Color(0xFFE85D9E),
    ),
    SalonCustomerData(
      id: 2,
      name: 'Siti Rahmah',
      phone: '0822-2233-4455',
      membership: 'Silver Member',
      totalVisit: 5,
      totalSpent: 620000,
      lastTreatment: 'Facial Glow Treatment',
      icon: Icons.person_rounded,
      color: Color(0xFF35C486),
    ),
    SalonCustomerData(
      id: 3,
      name: 'Aulia Putri',
      phone: '0823-7788-9900',
      membership: 'Regular',
      totalVisit: 3,
      totalSpent: 410000,
      lastTreatment: 'Hair Coloring Soft Brown',
      icon: Icons.person_rounded,
      color: Color(0xFFFFD166),
    ),
    SalonCustomerData(
      id: 4,
      name: 'Nur Qamari',
      phone: '0821-6677-8811',
      membership: 'Gold Member',
      totalVisit: 10,
      totalSpent: 1500000,
      lastTreatment: 'Makeup Graduation',
      icon: Icons.person_rounded,
      color: Color(0xFFFFB6D9),
    ),
    SalonCustomerData(
      id: 5,
      name: 'Cut Azzahra',
      phone: '0822-9911-2244',
      membership: 'Silver Member',
      totalVisit: 6,
      totalSpent: 730000,
      lastTreatment: 'Manicure Basic',
      icon: Icons.person_rounded,
      color: Color(0xFFE8DDFF),
    ),
  ];

  static const List<SalonHistoryData> histories = [
    SalonHistoryData(
      id: 1,
      customerName: 'Nadia Deldiana',
      treatment: 'Hair Spa Premium',
      date: '08 Mar 2026',
      stylistName: 'Queen Stylist',
      price: 120000,
      paymentStatus: 'Paid',
      note: 'Rambut lebih halus dan customer puas.',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFFE85D9E),
    ),
    SalonHistoryData(
      id: 2,
      customerName: 'Siti Rahmah',
      treatment: 'Facial Glow Treatment',
      date: '07 Mar 2026',
      stylistName: 'Maya Beauty',
      price: 160000,
      paymentStatus: 'Paid',
      note: 'Treatment berjalan lancar dan hasil terlihat fresh.',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFF35C486),
    ),
    SalonHistoryData(
      id: 3,
      customerName: 'Aulia Putri',
      treatment: 'Hair Coloring Soft Brown',
      date: '06 Mar 2026',
      stylistName: 'Lia Colorist',
      price: 250000,
      paymentStatus: 'Paid',
      note: 'Warna rambut sesuai request soft brown natural.',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFFFFD166),
    ),
    SalonHistoryData(
      id: 4,
      customerName: 'Nur Qamari',
      treatment: 'Makeup Graduation',
      date: '05 Mar 2026',
      stylistName: 'Queen Stylist',
      price: 300000,
      paymentStatus: 'Paid',
      note: 'Makeup tahan lama untuk acara graduation.',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFFFF5C7A),
    ),
    SalonHistoryData(
      id: 5,
      customerName: 'Cut Azzahra',
      treatment: 'Manicure Basic',
      date: '04 Mar 2026',
      stylistName: 'Nail Artist',
      price: 90000,
      paymentStatus: 'Paid',
      note: 'Kuku terlihat bersih dan rapi.',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFFE8DDFF),
    ),
  ];

  static int get totalService {
    return services.length;
  }

  static int get totalBooking {
    return bookings.length;
  }

  static int get totalCustomer {
    return customers.length;
  }

  static int get totalRevenue {
    return histories.fold(
      0,
      (previousValue, item) => previousValue + item.price,
    );
  }

  static int get confirmedBooking {
    return bookings.where((item) => item.status == 'Confirmed').length;
  }

  static int get waitingBooking {
    return bookings.where((item) => item.status == 'Waiting').length;
  }

  static String formatRupiah(int value) {
    final text = value.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < text.length; i++) {
      final reverseIndex = text.length - i;
      buffer.write(text[i]);

      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write('.');
      }
    }

    return 'Rp$buffer';
  }
}