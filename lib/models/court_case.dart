class CourtCase {
  final int id;
  final String caseNumber;
  final String title;
  final String courtName;
  final String judgeName;
  final String clientName;
  final String clientPhone;
  final String status; // 'Upcoming', 'Adjourned', 'Closed'
  final String nextHearingDate;
  final String purpose;

  const CourtCase({
    required this.id,
    required this.caseNumber,
    required this.title,
    required this.courtName,
    required this.judgeName,
    required this.clientName,
    required this.clientPhone,
    required this.status,
    required this.nextHearingDate,
    required this.purpose,
  });
}

