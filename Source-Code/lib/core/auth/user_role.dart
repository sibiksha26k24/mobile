/// User roles controlling navigation and privileged actions in VillageZone.
enum UserRole {
  user('Resident', 'Village Resident'),
  admin('Admin', 'Panchayat Admin');

  const UserRole(this.shortLabel, this.displayTitle);

  final String shortLabel;
  final String displayTitle;

  bool get isAdmin => this == UserRole.admin;
}
