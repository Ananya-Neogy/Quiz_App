
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:quiz_app/common/theme/style.dart';


class QuestionPage extends StatelessWidget {
  const QuestionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyle.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(child: _questionCard()),
            _bottomButtons(),
          ],
        ),
      ),
    );
  }

Widget _header() {
    return Container(
      height: 150,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F6D6A), Color(0xFF0A4F4D)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Question 19 of 25',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: Text(
              '87:43',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

Widget _questionCard() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// HEADER
        Row(
          children: [
            const Text(
              'QUESTION 19',
              style: AppStyle.questionStyle
            ),
            const Spacer(),
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'DIFFICULT',
                style: AppStyle.difficultStyle
              ),
            ),
          ],
        ),
  
        const SizedBox(height: 12),
  
        /// QUESTION (FIXED)
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'Which of the following scenarios best demonstrates a blend of essential professional skills (negotiation and ethical reasoning) and key legal aspects (fiduciary duty and confidentiality) in a corporate setting?',
            style: TextStyle(fontSize: 15),
          ),
        ),
  
        const SizedBox(height: 8),
  
        /// OPTIONS (SCROLLABLE)
        Expanded(
          child: ListView(
            children: [
              _optionTile(
                'A',
                'A manager withholds negative product information from a client during a negotiation, believing it will secure the sale and thus benefit the company\'s short-term profits.',
              ),
              _optionTile(
                'B',
                'An in-house counsel advises a project team to disclose a potential data breach to relevant authorities and affected individuals immediately, citing legal requirements while working to mitigate business impact.',
              ),
              _optionTile(
                'C',
                'A team leader shares a departing employee\'s salary information and performance reviews with all team members to justify a new departmental budget allocation.',
              ),
              _optionTile(
                'D',
                'A salesperson uses aggressive, high-pressure tactics to close a deal quickly, successfully meeting quarterly targets.',
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _optionTile(String label, String text) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label.',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.black87,
          ),
        ),

        const SizedBox(width: 8),

        /// Option text
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _bottomButtons() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
  onPressed: () {},
  style: OutlinedButton.styleFrom(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    minimumSize: Size.zero,
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    side: const BorderSide(color: Colors.black26, width: 1),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(6),
    ),
  ),
  child: Row(
    mainAxisSize: MainAxisSize.min,
    children: const [
      Icon(
        Icons.chevron_left,
        size: 20,
        color: Colors.black87,
      ),
      SizedBox(width: 4),
      Text(
        'PREVIOUS',
        style: AppStyle.textsize14
      ),
    ],
  ),
),

          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: AppStyle.saveButton,
              child: const Text('SAVE'),
              
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              label: const Text('NEXT'),
              style: AppStyle.nextButton
              
            ),
          ),
        ],
      ),
    );
  }
}