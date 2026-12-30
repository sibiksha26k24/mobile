import '../../domain/entities/village_service.dart';
import '../models/village_service_model.dart';

/// Local seed datasource for the VillageZone service directory.
class ServiceLocalDataSource {
  Future<List<VillageServiceModel>> fetchServices() async {
    return const [
      VillageServiceModel(
        id: 'srv-1',
        name: 'Primary Health Centre (24x7)',
        category: ServiceCategory.health,
        contactName: 'Dr. Kavitha Nair',
        phoneNumber: '+91 98400 11201',
        location: 'Main Road, Ward 1',
        hours: 'Open 24 hours',
        description:
            'Emergency triage, maternal care, immunization drives, and essential medicine dispensary.',
        isEmergency: true,
      ),
      VillageServiceModel(
        id: 'srv-2',
        name: 'Village Ambulance Dispatch',
        category: ServiceCategory.health,
        contactName: 'Suresh Kumar',
        phoneNumber: '108',
        location: 'Stationed at PHC Gate',
        hours: 'Open 24 hours',
        description:
            'Rapid medical transport to the district hospital for emergencies and obstetric referrals.',
        isEmergency: true,
      ),
      VillageServiceModel(
        id: 'srv-3',
        name: 'Krishi Seva Agri Clinic',
        category: ServiceCategory.agriculture,
        contactName: 'Arvind Patel',
        phoneNumber: '+91 98400 11204',
        location: 'Market Yard, Ward 2',
        hours: 'Mon–Sat, 8:30 AM – 5:00 PM',
        description:
            'Seed advisory, soil health testing, crop disease diagnosis, and subsidy paperwork assistance.',
      ),
      VillageServiceModel(
        id: 'srv-4',
        name: 'Gram Panchayat Office',
        category: ServiceCategory.panchayat,
        contactName: 'Nalini Deshmukh',
        phoneNumber: '+91 98400 11209',
        location: 'Civic Square, Ward 1',
        hours: 'Mon–Fri, 9:30 AM – 4:30 PM',
        description:
            'Birth/death certificates, property tax payments, water connections, and welfare scheme applications.',
      ),
      VillageServiceModel(
        id: 'srv-5',
        name: 'Rural Power & Line Desk',
        category: ServiceCategory.utilities,
        contactName: 'Manoj Verma',
        phoneNumber: '+91 98400 11212',
        location: 'Substation Road, Ward 4',
        hours: 'Mon–Sun, 7:00 AM – 9:00 PM',
        description:
            'Streetlight faults, transformer tripping reports, and agricultural pump power schedules.',
      ),
      VillageServiceModel(
        id: 'srv-6',
        name: 'Government High School & Library',
        category: ServiceCategory.education,
        contactName: 'Principal R. Menon',
        phoneNumber: '+91 98400 11218',
        location: 'Temple Lane, Ward 5',
        hours: 'Mon–Sat, 8:30 AM – 3:30 PM',
        description:
            'Classes 1–12 plus a community reading room open after school hours for students and job seekers.',
      ),
      VillageServiceModel(
        id: 'srv-7',
        name: 'Town Shuttle & Bus Stand',
        category: ServiceCategory.transport,
        contactName: 'Depot Helpdesk',
        phoneNumber: '+91 98400 11225',
        location: 'East Junction, Ward 3',
        hours: 'Daily, 5:30 AM – 9:30 PM',
        description:
            'Hourly buses to the taluk market and railway station; morning express leaves at 6:15 AM.',
      ),
    ];
  }
}
