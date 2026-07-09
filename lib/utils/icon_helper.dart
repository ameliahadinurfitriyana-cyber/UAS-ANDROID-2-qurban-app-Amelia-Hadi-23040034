import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Helper class to map logical icon names to actual [IconData] instances.
/// Supports both Material icons and FontAwesome icons.
class IconHelper {
  /// Returns an [IconData] for a given [name].
  /// If the name is not recognized, a generic help icon is returned.
  static IconData getIcon(String name) {
    switch (name) {
      case 'home':
        return FontAwesomeIcons.house;
      case 'dashboard':
        return FontAwesomeIcons.gauge;
      case 'settings':
        return FontAwesomeIcons.gear;
      case 'profile':
        return FontAwesomeIcons.user;
      case 'logout':
        return FontAwesomeIcons.rightFromBracket;
      case 'email':
        return Icons.email_outlined;
      case 'password':
        return Icons.lock_outline;
      case 'announcement':
        return FontAwesomeIcons.bullhorn;
      case 'group':
        return FontAwesomeIcons.peopleGroup;
      case 'deposit':
        return FontAwesomeIcons.wallet;
      case 'history':
        return FontAwesomeIcons.clockRotateLeft;
      case 'rt':
        return FontAwesomeIcons.houseUser;
      case 'qurban':
        return FontAwesomeIcons.handHoldingHeart;
      case 'user_add':
        return FontAwesomeIcons.userPlus;
      case 'money':
        return FontAwesomeIcons.moneyBillWave;
      case 'info':
        return FontAwesomeIcons.circleInfo;
      case 'trash':
        return FontAwesomeIcons.trash;
      case 'edit':
        return FontAwesomeIcons.penToSquare;
      default:
        // Fallback to a few common Material icons.
        final material = _materialIcon(name);
        return material ?? Icons.help_outline;
    }
  }

  static IconData? _materialIcon(String name) {
    switch (name) {
      case 'person':
        return Icons.person;
      case 'info':
        return Icons.info;
      case 'search':
        return Icons.search;
      default:
        return null;
    }
  }
}
