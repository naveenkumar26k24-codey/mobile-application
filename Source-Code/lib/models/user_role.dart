import 'package:flutter/material.dart';

enum UserRole {
  citizen,
  trafficAuthority,
  maintenanceTeam,
}

extension UserRoleDetails on UserRole {
  String get label => switch (this) {
        UserRole.citizen => 'Citizen',
        UserRole.trafficAuthority => 'Traffic Authority',
        UserRole.maintenanceTeam => 'Maintenance Team',
      };

  String get description => switch (this) {
        UserRole.citizen =>
          'Report damaged signals near you and follow their status.',
        UserRole.trafficAuthority =>
          'Review community reports and coordinate a response.',
        UserRole.maintenanceTeam =>
          'Review signal faults and track repair progress.',
      };

  String get loginTitle => switch (this) {
        UserRole.citizen => 'Citizen sign in',
        UserRole.trafficAuthority => 'Authority sign in',
        UserRole.maintenanceTeam => 'Maintenance sign in',
      };

  IconData get icon => switch (this) {
        UserRole.citizen => Icons.person_outline,
        UserRole.trafficAuthority => Icons.admin_panel_settings_outlined,
        UserRole.maintenanceTeam => Icons.build_circle_outlined,
      };
}
