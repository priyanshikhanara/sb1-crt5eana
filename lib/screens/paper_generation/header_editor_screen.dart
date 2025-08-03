import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../utils/theme.dart';

class HeaderEditorScreen extends StatefulWidget {
  const HeaderEditorScreen({super.key});

  @override
  State<HeaderEditorScreen> createState() => _HeaderEditorScreenState();
}

class _HeaderEditorScreenState extends State<HeaderEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subtitleController = TextEditingController();
  final _institutionController = TextEditingController();
  final _dateController = TextEditingController();
  final _durationController = TextEditingController();
  final _totalMarksController = TextEditingController();
  final _instructionsController = TextEditingController();

  String? _selectedLogoPath;
  bool _includeLogo = true;
  bool _includeInstitution = true;
  bool _includeDate = true;
  bool _includeDuration = true;
  bool _includeInstructions = true;

  @override
  void initState() {
    super.initState();
    // Set default values
    _dateController.text = DateTime.now().toString().split(' ')[0];
    _durationController.text = '90';
    _totalMarksController.text = '100';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    _institutionController.dispose();
    _dateController.dispose();
    _durationController.dispose();
    _totalMarksController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Header Details'),
        elevation: 0,
        actions: [
          TextButton(
            onPressed: _saveHeaderDetails,
            child: const Text(
              'Continue',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.primaryColor.withOpacity(0.1),
                    AppTheme.secondaryColor.withOpacity(0.1),
                  ],
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.header_outlined,
                    size: 48,
                    color: AppTheme.primaryColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Paper Header',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Customize the header details for your paper',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo Section
                    _buildSectionTitle('Logo'),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Checkbox(
                          value: _includeLogo,
                          onChanged: (value) {
                            setState(() {
                              _includeLogo = value ?? false;
                            });
                          },
                        ),
                        const Text('Include Logo'),
                      ],
                    ),
                    if (_includeLogo) ...[
                      const SizedBox(height: 12),
                      _buildLogoSection(),
                    ],

                    const SizedBox(height: 24),

                    // Basic Information
                    _buildSectionTitle('Basic Information'),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Paper Title *',
                        hintText: 'e.g., Unit Test - Mathematics',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a title';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _subtitleController,
                      decoration: const InputDecoration(
                        labelText: 'Subtitle',
                        hintText: 'e.g., Chapter 1 - Introduction',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Institution Details
                    _buildSectionTitle('Institution Details'),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Checkbox(
                          value: _includeInstitution,
                          onChanged: (value) {
                            setState(() {
                              _includeInstitution = value ?? false;
                            });
                          },
                        ),
                        const Text('Include Institution Name'),
                      ],
                    ),
                    if (_includeInstitution) ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _institutionController,
                        decoration: const InputDecoration(
                          labelText: 'Institution Name',
                          hintText: 'e.g., ABC School',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),

                    // Paper Details
                    _buildSectionTitle('Paper Details'),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _dateController,
                            decoration: const InputDecoration(
                              labelText: 'Date',
                              border: OutlineInputBorder(),
                            ),
                            readOnly: true,
                            onTap: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2020),
                                lastDate: DateTime(2030),
                              );
                              if (date != null) {
                                setState(() {
                                  _dateController.text = date.toString().split(' ')[0];
                                });
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _durationController,
                            decoration: const InputDecoration(
                              labelText: 'Duration (minutes)',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _totalMarksController,
                      decoration: const InputDecoration(
                        labelText: 'Total Marks',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),

                    const SizedBox(height: 24),

                    // Instructions
                    _buildSectionTitle('Instructions'),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Checkbox(
                          value: _includeInstructions,
                          onChanged: (value) {
                            setState(() {
                              _includeInstructions = value ?? false;
                            });
                          },
                        ),
                        const Text('Include Instructions'),
                      ],
                    ),
                    if (_includeInstructions) ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _instructionsController,
                        decoration: const InputDecoration(
                          labelText: 'Instructions',
                          hintText: 'e.g., All questions are compulsory. Write your answers clearly.',
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 3,
                      ),
                    ],

                    const SizedBox(height: 24),

                    // Preview Section
                    _buildSectionTitle('Preview'),
                    const SizedBox(height: 12),
                    _buildHeaderPreview(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildLogoSection() {
    return Column(
      children: [
        if (_selectedLogoPath != null) ...[
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.borderColor),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                _selectedLogoPath!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppTheme.backgroundColor,
                    child: const Icon(Icons.image, size: 40),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _pickLogo,
                icon: const Icon(Icons.upload),
                label: const Text('Upload Logo'),
              ),
            ),
            if (_selectedLogoPath != null) ...[
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _selectedLogoPath = null;
                    });
                  },
                  icon: const Icon(Icons.delete),
                  label: const Text('Remove'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.errorColor,
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildHeaderPreview() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(12),
        color: AppTheme.backgroundColor,
      ),
      child: Column(
        children: [
          if (_includeLogo && _selectedLogoPath != null) ...[
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.borderColor),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  _selectedLogoPath!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: AppTheme.backgroundColor,
                      child: const Icon(Icons.image, size: 30),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (_includeInstitution && _institutionController.text.isNotEmpty) ...[
            Text(
              _institutionController.text,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
          ],
          Text(
            _titleController.text.isNotEmpty ? _titleController.text : 'Paper Title',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          if (_subtitleController.text.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              _subtitleController.text,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.textSecondaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (_includeDate) ...[
                Column(
                  children: [
                    Text(
                      'Date',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondaryColor,
                      ),
                    ),
                    Text(
                      _dateController.text,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
              if (_includeDuration) ...[
                Column(
                  children: [
                    Text(
                      'Duration',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondaryColor,
                      ),
                    ),
                    Text(
                      '${_durationController.text} min',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
              Column(
                children: [
                  Text(
                    'Marks',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                  Text(
                    _totalMarksController.text,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (_includeInstructions && _instructionsController.text.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _instructionsController.text,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickLogo() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      setState(() {
        _selectedLogoPath = image.path;
      });
    }
  }

  void _saveHeaderDetails() {
    if (_formKey.currentState!.validate()) {
      // Save header details and navigate to preview
      context.go('/paper-generation/preview');
    }
  }
}