import '../models/court_case.dart';

class MockData {
  static final List<CourtCase> cases = [
    const CourtCase(
      id: 1,
      caseNumber: 'Suit No. 412/2026',
      title: 'Ali Raza vs. State',
      courtName: 'Civil Court Room 4, Lahore',
      judgeName: 'Hon. Justice Tariq Mahmood',
      clientName: 'Ali Raza',
      clientPhone: '+92 300 1234567',
      status: 'Upcoming',
      nextHearingDate: '19 Dec 2026',
      purpose: 'Final Arguments',
    ),
    const CourtCase(
      id: 2,
      caseNumber: 'WP No. 891/2026',
      title: 'Kamran Traders vs. LESCO',
      courtName: 'Lahore High Court, Bench II',
      judgeName: 'Hon. Justice Saima Nawaz',
      clientName: 'Kamran Malik',
      clientPhone: '+92 321 9876543',
      status: 'Adjourned',
      nextHearingDate: '24 Dec 2026',
      purpose: 'Evidence Submission',
    ),
    const CourtCase(
      id: 3,
      caseNumber: 'CR No. 105/2025',
      title: 'Hina Fatima vs. City Housing',
      courtName: 'District Court, Model Town',
      judgeName: 'Hon. Judge Bilal Ahmed',
      clientName: 'Hina Fatima',
      clientPhone: '+92 333 4567890',
      status: 'Closed',
      nextHearingDate: 'Decided - 02 Dec 2026',
      purpose: 'Decree Granted',
    ),
  ];

  static const String sampleOcrText =
      'COURT NOTICE\nCase: Suit No. 508/2026\nTitle: Bilal Enterprises vs. ABC Corp\nCourt: Senior Civil Court, Lahore\nNext Date: 28-12-2026\nPurpose: Written Statement';
}

