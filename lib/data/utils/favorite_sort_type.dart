import 'package:flutter/material.dart';
import 'package:rickandmortycharacterslistsa/generated/l10n.dart';

enum FavoriteSortType {
  nameAsc,
  nameDesc,
  dateAddedNewest,
  dateAddedOldest,
  status;

  String getDisplayName(BuildContext context) {
    final l10n = S.of(context);
    switch (this) {
      case FavoriteSortType.nameAsc:
        return l10n.sortTypeNameAsc;
      case FavoriteSortType.nameDesc:
        return l10n.sortTypeNameDesc;
      case FavoriteSortType.dateAddedNewest:
        return l10n.sortTypeDateAddedNewest;
      case FavoriteSortType.dateAddedOldest:
        return l10n.sortTypeDateAddedOldest;
      case FavoriteSortType.status:
        return l10n.sortTypeStatus;
    }
  }
}
