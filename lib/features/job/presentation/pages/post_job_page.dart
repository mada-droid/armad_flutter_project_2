// FILE: lib/features/job/presentation/pages/post_job_page.dart (ENHANCED)
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../domain/entities/job.dart';
import '../bloc/job_bloc.dart';

class PostJobPage extends StatefulWidget {
  const PostJobPage({Key? key}) : super(key: key);

  @override
  State<PostJobPage> createState() => _PostJobPageState();
}

class _PostJobPageState extends State<PostJobPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  
  String? _selectedCategory;
  DateTime? _scheduledDate;
  List<File> _images = [];
  File? _video;
  bool _isAnalyzing = false;

  final List<String> _categories = [
    'Plumbing',
    'Electrical',
    'HVAC',
    'Carpentry',
    'Painting',
    'Appliance Repair',
    'General Handyman',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _takePhoto() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1920,
      maxHeight: 1080,
      imageQuality: 85,
    );
    
    if (photo != null) {
      setState(() {
        _images.add(File(photo.path));
      });
      
      // Analyze with YOLOv8
      await _analyzeImage(File(photo.path));
    }
  }

  Future<void> _pickFromGallery() async {
    final List<XFile> photos = await _picker.pickMultiImage(
      maxWidth: 1920,
      maxHeight: 1080,
      imageQuality: 85,
    );
    
    if (photos.isNotEmpty) {
      setState(() {
        _images.addAll(photos.map((x) => File(x.path)));
      });
      
      // Analyze first image
      if (photos.isNotEmpty) {
        await _analyzeImage(File(photos.first.path));
      }
    }
  }

  Future<void> _recordVideo() async {
    final XFile? video = await _picker.pickVideo(
      source: ImageSource.camera,
      maxDuration: const Duration(seconds: 30),
    );
    
    if (video != null) {
      setState(() {
        _video = File(video.path);
      });
      
      // Analyze video with YOLOv8
      await _analyzeVideo(File(video.path));
    }
  }

  Future<void> _analyzeImage(File image) async {
    setState(() {
      _isAnalyzing = true;
    });

    try {
      // TODO: Call your backend YOLOv8 service
      // Example API call:
      /*
      final dio = Dio();
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(image.path),
      });
      
      final response = await dio.post(
        'http://YOUR_IP:8080/api/ai/analyze-image',
        data: formData,
      );
      
      // Auto-fill form based on AI response
      final result = response.data;
      _titleController.text = result['title'];
      _descriptionController.text = result['description'];
      _selectedCategory = result['category'];
      _priceController.text = result['estimatedPrice'].toString();
      */
      
      // Mock response for now
      await Future.delayed(const Duration(seconds: 2));
      
      setState(() {
        _titleController.text = 'Detected: Leaking Faucet';
        _descriptionController.text = 
            'AI detected a water leak from the kitchen faucet. '
            'The issue appears to be at the base connection. '
            'Recommended action: Tighten connections or replace washers.';
        _selectedCategory = 'Plumbing';
        _priceController.text = '75';
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✨ AI Analysis Complete! Form auto-filled.'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Analysis failed: ${e.toString()}')),
      );
    } finally {
      setState(() {
        _isAnalyzing = false;
      });
    }
  }

  Future<void> _analyzeVideo(File video) async {
    setState(() {
      _isAnalyzing = true;
    });

    try {
      // TODO: Call your backend YOLOv8 video analysis service
      await Future.delayed(const Duration(seconds: 3));
      
      setState(() {
        _titleController.text = 'Detected: HVAC Issue';
        _descriptionController.text = 
            'AI detected unusual noise from AC unit. '
            'Possible compressor or fan motor issue. '
            'Recommended immediate inspection.';
        _selectedCategory = 'HVAC';
        _priceController.text = '150';
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✨ Video Analysis Complete! Form auto-filled.'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Video analysis failed: ${e.toString()}')),
      );
    } finally {
      setState(() {
        _isAnalyzing = false;
      });
    }
  }

  void _removeImage(int index) {
    setState(() {
      _images.removeAt(index);
    });
  }

  void _submitJob() {
    if (_formKey.currentState!.validate()) {
      final job = Job(
        id: '',
        title: _titleController.text,
        description: _descriptionController.text,
        initialPrice: double.parse(_priceController.text),
        status: JobStatus.pending,
        userId: 'current_user_id',
        category: _selectedCategory,
        createdAt: DateTime.now(),
        scheduledDate: _scheduledDate,
        images: _images.map((f) => f.path).toList(),
      );

      context.read<JobBloc>().add(PostJobEvent(job));
    }
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _scheduledDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post a Job'),
        elevation: 0,
      ),
      body: BlocListener<JobBloc, JobState>(
        listener: (context, state) {
          if (state is JobPosted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Job posted successfully!')),
            );
            Navigator.pop(context);
          } else if (state is JobError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.message}')),
            );
          }
        },
        child: BlocBuilder<JobBloc, JobState>(
          builder: (context, state) {
            if (state is JobLoading || _isAnalyzing) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(
                      _isAnalyzing ? '🤖 AI Analyzing...' : 'Posting job...',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // AI-Powered Section
                    Card(
                      color: Colors.blue.shade50,
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.auto_awesome, color: Colors.blue.shade700),
                                const SizedBox(width: 8),
                                Text(
                                  'AI-Powered Job Creation',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade900,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Take a photo or video of the issue, and our AI will automatically fill in the details!',
                              style: TextStyle(fontSize: 14),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: _takePhoto,
                                    icon: const Icon(Icons.camera_alt),
                                    label: const Text('Take Photo'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: _recordVideo,
                                    icon: const Icon(Icons.videocam),
                                    label: const Text('Record Video'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            OutlinedButton.icon(
                              onPressed: _pickFromGallery,
                              icon: const Icon(Icons.photo_library),
                              label: const Text('Choose from Gallery'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.blue.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Image/Video Preview
                    if (_images.isNotEmpty || _video != null) ...[
                      const Text(
                        'Uploaded Media',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _images.length + (_video != null ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index < _images.length) {
                              return Stack(
                                children: [
                                  Container(
                                    width: 120,
                                    margin: const EdgeInsets.only(right: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      image: DecorationImage(
                                        image: FileImage(_images[index]),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 4,
                                    right: 12,
                                    child: CircleAvatar(
                                      radius: 12,
                                      backgroundColor: Colors.red,
                                      child: IconButton(
                                        padding: EdgeInsets.zero,
                                        icon: const Icon(
                                          Icons.close,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                        onPressed: () => _removeImage(index),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else {
                              return Container(
                                width: 120,
                                margin: const EdgeInsets.only(right: 8),
                                decoration: BoxDecoration(
                                  color: Colors.black87,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.play_circle_outline,
                                    color: Colors.white,
                                    size: 48,
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Form Fields
                    const Text(
                      'Job Details',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _isAnalyzing
                          ? 'AI is analyzing your media...'
                          : 'Or fill in manually',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 24),
                    
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Job Title *',
                        border: OutlineInputBorder(),
                        hintText: 'e.g., Fix leaking kitchen faucet',
                      ),
                      validator: (value) =>
                          value?.isEmpty ?? true ? 'Title required' : null,
                    ),
                    const SizedBox(height: 16),
                    
                    DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'Category *',
                        border: OutlineInputBorder(),
                      ),
                      items: _categories.map((category) {
                        return DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCategory = value;
                        });
                      },
                      validator: (value) =>
                          value == null ? 'Category required' : null,
                    ),
                    const SizedBox(height: 16),
                    
                    TextFormField(
                      controller: _descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Description *',
                        border: OutlineInputBorder(),
                        hintText: 'Describe the issue in detail...',
                      ),
                      maxLines: 5,
                      validator: (value) =>
                          value?.isEmpty ?? true ? 'Description required' : null,
                    ),
                    const SizedBox(height: 16),
                    
                    TextFormField(
                      controller: _priceController,
                      decoration: const InputDecoration(
                        labelText: 'Initial Budget (\$) *',
                        border: OutlineInputBorder(),
                        hintText: 'Your estimated budget',
                        prefixText: '\$ ',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Budget required';
                        if (double.tryParse(value!) == null) {
                          return 'Invalid amount';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    ListTile(
                      title: const Text('Preferred Date (Optional)'),
                      subtitle: Text(
                        _scheduledDate == null
                            ? 'No date selected'
                            : '${_scheduledDate!.day}/${_scheduledDate!.month}/${_scheduledDate!.year}',
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: _selectDate,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    ElevatedButton(
                      onPressed: _submitJob,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Post Job',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.info_outline, color: Colors.blue),
                                SizedBox(width: 8),
                                Text(
                                  'How it works',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            Text('1. Post your job with details or use AI'),
                            SizedBox(height: 4),
                            Text('2. Receive offers from nearby handymen'),
                            SizedBox(height: 4),
                            Text('3. Chat and negotiate the price'),
                            SizedBox(height: 4),
                            Text('4. Accept the best offer'),
                            SizedBox(height: 4),
                            Text('5. Get the job done!'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}