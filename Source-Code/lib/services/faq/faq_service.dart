class FaqItem {
  final String category;
  final String question;
  final String answer;

  const FaqItem({
    required this.category,
    required this.question,
    required this.answer,
  });
}

/// Provides categorized Frequently Asked Questions and search filtering.
class FaqService {
  static const List<String> categories = [
    'All',
    'Registration',
    'Eligibility',
    'Voter ID',
    'Voting Day',
  ];

  static const List<FaqItem> items = [
    FaqItem(
      category: 'Registration',
      question: 'How do I register as a new voter?',
      answer: 'Submit Form 6 online at voters.eci.gov.in or through your local Booth Level Officer with your photo, age proof, and address proof.',
    ),
    FaqItem(
      category: 'Registration',
      question: 'How long does voter registration verification take?',
      answer: 'Verification typically takes 15 to 30 days depending on Booth Level Officer field verification.',
    ),
    FaqItem(
      category: 'Eligibility',
      question: 'What is the minimum age to vote?',
      answer: 'You must be at least 18 years old on or before the qualifying date to register and vote.',
    ),
    FaqItem(
      category: 'Eligibility',
      question: 'Can I register if I recently moved to a new city?',
      answer: 'Yes. Submit Form 8 for constituency transfer with proof of your new ordinary residence.',
    ),
    FaqItem(
      category: 'Voter ID',
      question: 'Can I vote without my physical EPIC card?',
      answer: 'Yes. If your name is on the electoral roll, you can carry your digital e-EPIC PDF or any approved government photo ID.',
    ),
    FaqItem(
      category: 'Voter ID',
      question: 'How do I correct a spelling mistake on my Voter ID?',
      answer: 'Submit Form 8 online on the National Voter Services Portal with supporting identity or address proof.',
    ),
    FaqItem(
      category: 'Voting Day',
      question: 'Are mobile phones allowed inside the polling booth?',
      answer: 'No. Mobile phones, cameras, and smartwatches are not permitted inside the voting compartment.',
    ),
    FaqItem(
      category: 'Voting Day',
      question: 'What is VVPAT?',
      answer: 'VVPAT (Voter Verifiable Paper Audit Trail) displays a printed slip for 7 seconds so you can verify your vote was recorded accurately.',
    ),
  ];

  List<FaqItem> search({required String query, required String category}) {
    final q = query.trim().toLowerCase();
    return items.where((item) {
      final matchesCategory = category == 'All' || item.category == category;
      final matchesQuery = q.isEmpty ||
          item.question.toLowerCase().contains(q) ||
          item.answer.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }
}
