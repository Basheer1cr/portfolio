import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../models/user_profile.dart';
import '../providers/profile_provider.dart';
import '../theme/theme.dart';
import '../widgets/common/profile_avatar.dart';
import '../widgets/common/section_title.dart';
import '../widgets/portfolio/education_card.dart';
import '../widgets/portfolio/experience_card.dart';
import '../widgets/portfolio/project_card.dart';
import '../widgets/portfolio/skill_chip_list.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _titleCtrl;
  late TextEditingController _bioCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _locationCtrl;
  late TextEditingController _websiteCtrl;
  late TextEditingController _linkedInCtrl;
  late TextEditingController _githubCtrl;
  late TextEditingController _skillCtrl;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _titleCtrl = TextEditingController();
    _bioCtrl = TextEditingController();
    _phoneCtrl = TextEditingController();
    _locationCtrl = TextEditingController();
    _websiteCtrl = TextEditingController();
    _linkedInCtrl = TextEditingController();
    _githubCtrl = TextEditingController();
    _skillCtrl = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final profile = context.read<ProfileProvider>().profile;
      _nameCtrl.text = profile.fullName;
      _titleCtrl.text = profile.title;
      _bioCtrl.text = profile.bio;
      _phoneCtrl.text = profile.phone;
      _locationCtrl.text = profile.location;
      _websiteCtrl.text = profile.website;
      _linkedInCtrl.text = profile.linkedIn;
      _githubCtrl.text = profile.github;
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _titleCtrl.dispose();
    _bioCtrl.dispose();
    _phoneCtrl.dispose();
    _locationCtrl.dispose();
    _websiteCtrl.dispose();
    _linkedInCtrl.dispose();
    _githubCtrl.dispose();
    _skillCtrl.dispose();
    super.dispose();
  }

  void _syncPersonalDetails() {
    context.read<ProfileProvider>().updatePersonalDetails(
      fullName: _nameCtrl.text,
      title: _titleCtrl.text,
      bio: _bioCtrl.text,
      phone: _phoneCtrl.text,
      location: _locationCtrl.text,
      website: _websiteCtrl.text,
      linkedIn: _linkedInCtrl.text,
      github: _githubCtrl.text,
    );
  }

  Future<void> _pickPhoto() async {
    // On web, use file input approach
    if (kIsWeb) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Photo upload is available on mobile devices')),
      );
      return;
    }
    // Show a dialog explaining photo upload
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('To add a photo, install the image_picker package')),
    );
  }

  Future<void> _handleSave() async {
    _syncPersonalDetails();
    final provider = context.read<ProfileProvider>();
    final success = await provider.saveProfile();
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Profile saved successfully!'),
          backgroundColor: Theme.of(context).extension<AppColorsExtension>()!.success,
        ),
      );
      context.pop();
    }
  }

  void _showAddSkillDialog() {
    _skillCtrl.clear();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).extension<AppColorsExtension>()!.cardSurface,
        title: const Text('Add Skill'),
        content: TextField(
          controller: _skillCtrl,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'e.g. Flutter, React, Python'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              context.read<ProfileProvider>().addSkill(_skillCtrl.text);
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showAddProjectDialog() {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final techCtrl = TextEditingController();
    final linkCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).extension<AppColorsExtension>()!.cardSurface,
        title: const Text('Add Project'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Project Name')),
              const SizedBox(height: AppTheme.spacingSm),
              TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description'), maxLines: 2),
              const SizedBox(height: AppTheme.spacingSm),
              TextField(controller: techCtrl, decoration: const InputDecoration(labelText: 'Tech Stack')),
              const SizedBox(height: AppTheme.spacingSm),
              TextField(controller: linkCtrl, decoration: const InputDecoration(labelText: 'Link (optional)')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              context.read<ProfileProvider>().addProject(ProjectItem(
                name: nameCtrl.text,
                description: descCtrl.text,
                techStack: techCtrl.text,
                link: linkCtrl.text,
              ));
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showAddExperienceDialog() {
    final compCtrl = TextEditingController();
    final roleCtrl = TextEditingController();
    final durCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).extension<AppColorsExtension>()!.cardSurface,
        title: const Text('Add Experience'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: roleCtrl, decoration: const InputDecoration(labelText: 'Role')),
              const SizedBox(height: AppTheme.spacingSm),
              TextField(controller: compCtrl, decoration: const InputDecoration(labelText: 'Company')),
              const SizedBox(height: AppTheme.spacingSm),
              TextField(controller: durCtrl, decoration: const InputDecoration(labelText: 'Duration (e.g. 2022 - Present)')),
              const SizedBox(height: AppTheme.spacingSm),
              TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description'), maxLines: 2),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              context.read<ProfileProvider>().addExperience(ExperienceItem(
                company: compCtrl.text,
                role: roleCtrl.text,
                duration: durCtrl.text,
                description: descCtrl.text,
              ));
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showAddEducationDialog() {
    final instCtrl = TextEditingController();
    final degCtrl = TextEditingController();
    final yearCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).extension<AppColorsExtension>()!.cardSurface,
        title: const Text('Add Education'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: degCtrl, decoration: const InputDecoration(labelText: 'Degree')),
              const SizedBox(height: AppTheme.spacingSm),
              TextField(controller: instCtrl, decoration: const InputDecoration(labelText: 'Institution')),
              const SizedBox(height: AppTheme.spacingSm),
              TextField(controller: yearCtrl, decoration: const InputDecoration(labelText: 'Year (e.g. 2020 - 2024)')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              context.read<ProfileProvider>().addEducation(EducationItem(
                institution: instCtrl.text,
                degree: degCtrl.text,
                year: yearCtrl.text,
              ));
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    final profile = provider.profile;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Profile', style: text.titleLarge),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacingLg,
          vertical: AppTheme.spacingMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo
            Center(
              child: ProfileAvatar(
                photoBase64: profile.photoBase64,
                size: AppTheme.avatarLg,
                showEditIcon: true,
                onTap: _pickPhoto,
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: AppTheme.spacingSm),
                child: Text('Tap to upload photo', style: text.bodySmall),
              ),
            ),
            const SizedBox(height: AppTheme.spacingXl),

            // Personal Details
            Text('Personal Details', style: text.headlineSmall),
            const SizedBox(height: AppTheme.spacingMd),
            TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Full Name')),
            const SizedBox(height: AppTheme.spacingSm),
            TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Professional Title')),
            const SizedBox(height: AppTheme.spacingSm),
            TextField(controller: _bioCtrl, decoration: const InputDecoration(labelText: 'Bio / Summary'), maxLines: 3),
            const SizedBox(height: AppTheme.spacingSm),
            TextField(controller: _phoneCtrl, decoration: const InputDecoration(labelText: 'Phone'), keyboardType: TextInputType.phone),
            const SizedBox(height: AppTheme.spacingSm),
            TextField(controller: _locationCtrl, decoration: const InputDecoration(labelText: 'Location')),
            const SizedBox(height: AppTheme.spacingSm),
            TextField(controller: _websiteCtrl, decoration: const InputDecoration(labelText: 'Website')),
            const SizedBox(height: AppTheme.spacingSm),
            TextField(controller: _linkedInCtrl, decoration: const InputDecoration(labelText: 'LinkedIn URL')),
            const SizedBox(height: AppTheme.spacingSm),
            TextField(controller: _githubCtrl, decoration: const InputDecoration(labelText: 'GitHub URL')),

            const SizedBox(height: AppTheme.spacingXl),

            // Skills
            SectionTitle(
              title: 'Skills',
              trailing: IconButton(
                icon: Icon(Icons.add_circle, color: colors.primary),
                onPressed: _showAddSkillDialog,
              ),
            ),
            if (profile.skills.isNotEmpty)
              SkillChipList(
                skills: profile.skills,
                editable: true,
                onRemove: provider.removeSkill,
              )
            else
              Text('No skills added yet', style: text.bodySmall),

            const SizedBox(height: AppTheme.spacingXl),

            // Projects
            SectionTitle(
              title: 'Projects',
              trailing: IconButton(
                icon: Icon(Icons.add_circle, color: colors.primary),
                onPressed: _showAddProjectDialog,
              ),
            ),
            if (profile.projects.isNotEmpty)
              ...profile.projects.asMap().entries.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: AppTheme.spacingSm),
                child: ProjectCard(
                  project: entry.value,
                  index: entry.key,
                  editable: true,
                  onRemove: () => provider.removeProject(entry.key),
                ),
              ))
            else
              Text('No projects added yet', style: text.bodySmall),

            const SizedBox(height: AppTheme.spacingXl),

            // Experience
            SectionTitle(
              title: 'Experience',
              trailing: IconButton(
                icon: Icon(Icons.add_circle, color: colors.primary),
                onPressed: _showAddExperienceDialog,
              ),
            ),
            if (profile.experience.isNotEmpty)
              ...profile.experience.asMap().entries.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: AppTheme.spacingSm),
                child: ExperienceCard(
                  experience: entry.value,
                  editable: true,
                  onRemove: () => provider.removeExperience(entry.key),
                ),
              ))
            else
              Text('No experience added yet', style: text.bodySmall),

            const SizedBox(height: AppTheme.spacingXl),

            // Education
            SectionTitle(
              title: 'Education',
              trailing: IconButton(
                icon: Icon(Icons.add_circle, color: colors.primary),
                onPressed: _showAddEducationDialog,
              ),
            ),
            if (profile.education.isNotEmpty)
              ...profile.education.asMap().entries.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: AppTheme.spacingSm),
                child: EducationCard(
                  education: entry.value,
                  editable: true,
                  onRemove: () => provider.removeEducation(entry.key),
                ),
              ))
            else
              Text('No education added yet', style: text.bodySmall),

            const SizedBox(height: AppTheme.spacingXl),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: provider.isSaving ? null : _handleSave,
                child: provider.isSaving
                    ? SizedBox(
                  height: AppTheme.iconMd,
                  width: AppTheme.iconMd,
                  child: CircularProgressIndicator(strokeWidth: 2, color: colors.onPrimary),
                )
                    : const Text('Save Profile'),
              ),
            ),
            const SizedBox(height: AppTheme.spacingXl),
          ],
        ),
      ),
    );
  }
}
