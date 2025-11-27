extension StringExtension on String? {
  bool get isNullOrEmpty => this == null || (this?.trim().isEmpty ?? false);
  bool get isNotNullOrEmpty =>
      this != null && (this?.trim().isNotEmpty ?? false);
}
