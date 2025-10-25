import 'package:flutter/material.dart';

class JobDetailsPage extends StatelessWidget {
  final String jobId;

  const JobDetailsPage({Key? key, required this.jobId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Details'),
      ),
      body: const Center(
        child: Text('Job details will be shown here'),
      ),
    );
  }
}