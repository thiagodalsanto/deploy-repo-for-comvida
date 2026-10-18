class DateTimeIntervalString {
  const DateTimeIntervalString({
    this.today = 'Today',
    this.yesterday = 'Yesterday',
    this.lastWeek = 'Last week',
    this.lastMonth = 'Last month',
    this.custom = 'Custom',
    this.errorStartDateAfterEndDate = 'Start date later than end date',
  });

  final String today;
  final String yesterday;
  final String lastWeek;
  final String lastMonth;
  final String custom;

  final String errorStartDateAfterEndDate;
}
