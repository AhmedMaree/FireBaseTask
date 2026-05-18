import 'package:flutter/material.dart';
import 'package:iti_cu/core/common_widgets/app_button.dart';
import 'package:iti_cu/core/common_widgets/app_text_field.dart';
import 'package:iti_cu/core/utils/app_validator.dart';

import '../../../../core/services/ai_services.dart';

class UserStoryScreen extends StatefulWidget {
  const UserStoryScreen({super.key});

  @override
  State<UserStoryScreen> createState() => _UserStoryScreenState();
}

class _UserStoryScreenState extends State<UserStoryScreen> {
  final controller = TextEditingController();
  String? story;
  bool loading = false;
  final GlobalKey<FormState> _storyKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("AI Story Generator")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _storyKey,
          child: Column(
            children: [
              AppTextField(
                lines: 5,
                title: 'Enter story idea...',
                validator: (value) => AppValidator.isBlank(value!),
                controller: controller,
              ),

              SizedBox(height: 10),

              AppButton(
                label: loading ? 'Generating...' : 'Generate',
                onPressed: () async {
                  if (controller.text.isEmpty) return;

                  setState(() => loading = true);

                  final result = await generateStory(controller.text);

                  setState(() {
                    story = result;
                    loading = false;
                  });
                },
              ),

              SizedBox(height: 20),
              if (story != null)
                Expanded(child: SingleChildScrollView(child: Text(story!))),
            ],
          ),
        ),
      ),
    );
  }
}
