import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Mirrors the `.role-grid` options from the registration page.
/// Renamed from the original music-app roles (Songwriter/Composer/...) to
/// roles that fit a Task Manager product.
enum CreatorRole { projectManager, teamLead, developer, designer, freelancer, client }

extension CreatorRoleX on CreatorRole {
  String get labelText {
    switch (this) {
      case CreatorRole.projectManager:
        return 'Project Manager';
      case CreatorRole.teamLead:
        return 'Team Lead';
      case CreatorRole.developer:
        return 'Developer';
      case CreatorRole.designer:
        return 'Designer';
      case CreatorRole.freelancer:
        return 'Freelancer';
      case CreatorRole.client:
        return 'Client';
    }
  }

  String get description {
    switch (this) {
      case CreatorRole.projectManager:
        return 'Plan & track projects';
      case CreatorRole.teamLead:
        return 'Guide the team & review work';
      case CreatorRole.developer:
        return 'Build & ship tasks';
      case CreatorRole.designer:
        return 'Design & polish the product';
      case CreatorRole.freelancer:
        return 'Work across projects solo';
      case CreatorRole.client:
        return 'Follow progress & give feedback';
    }
  }

  FaIconData get icon {
    switch (this) {
      case CreatorRole.projectManager:
        return FontAwesomeIcons.listCheck;
      case CreatorRole.teamLead:
        return FontAwesomeIcons.peopleGroup;
      case CreatorRole.developer:
        return FontAwesomeIcons.code;
      case CreatorRole.designer:
        return FontAwesomeIcons.penNib;
      case CreatorRole.freelancer:
        return FontAwesomeIcons.briefcase;
      case CreatorRole.client:
        return FontAwesomeIcons.user;
    }
  }
}
