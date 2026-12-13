String getRemainingTime(DateTime dateTime) {
  final now = DateTime.now();
  final difference = dateTime.difference(now);

  if (difference.isNegative) {
    return 'Испитот веќе започнал';
  }

  final days = difference.inDays;
  final hours = difference.inHours % 24;

  return '$days дена, $hours часа.';
}