import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import '../theme/theme.dart';
import '../widgets/common/info_card.dart';
import '../widgets/common/profile_avatar.dart';
import '../widgets/common/section_title.dart';
import '../widgets/portfolio/education_card.dart';
import '../widgets/portfolio/experience_card.dart';
import '../widgets/portfolio/project_card.dart';
import '../widgets/portfolio/skill_chip_list.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    final profile = provider.profile;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    if (provider.isLoading) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator(color: colors.primary)),
      );
    }

    final hasContent = profile.fullName.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text('Portfolio', style: text.titleLarge),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => context.push('/edit-profile'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthProvider>().signOut();
              context.go('/sign-in');
            },
          ),
        ],
      ),
      body: !hasContent
          ? _EmptyPortfolioBody()
          : SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacingLg,
          vertical: AppTheme.spacingMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ProfileHeader(profile: profile),
            const SizedBox(height: AppTheme.spacingXl),
            if (profile.bio.isNotEmpty) ...[
              const SectionTitle(title: 'About'),
              Text(profile.bio, style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant, height: 1.6)),
              const SizedBox(height: AppTheme.spacingXl),
            ],
            if (profile.skills.isNotEmpty) ...[
              const SectionTitle(title: 'Skills'),
              SkillChipList(skills: profile.skills),
              const SizedBox(height: AppTheme.spacingXl),
            ],
            if (profile.phone.isNotEmpty || profile.location.isNotEmpty || profile.website.isNotEmpty || profile.linkedIn.isNotEmpty || profile.github.isNotEmpty) ...[
              const SectionTitle(title: 'Contact'),
              InfoCard(
                child: Column(
                  children: [
                    if (profile.phone.isNotEmpty)
                      _ContactRow(icon: Icons.phone, value: profile.phone),
                    if (profile.location.isNotEmpty)
                      _ContactRow(icon: Icons.location_on, value: profile.location),
                    if (profile.website.isNotEmpty)
                      _ContactRow(icon: Icons.language, value: profile.website),
                    if (profile.linkedIn.isNotEmpty)
                      _ContactRow(icon: Icons.link, value: profile.linkedIn),
                    if (profile.github.isNotEmpty)
                      _ContactRow(icon: Icons.code, value: profile.github),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.spacingXl),
            ],
            if (profile.projects.isNotEmpty) ...[
              const SectionTitle(title: 'Projects'),
              ...profile.projects.asMap().entries.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: AppTheme.spacingSm),
                child: ProjectCard(project: entry.value, index: entry.key),
              )),
              const SizedBox(height: AppTheme.spacingXl),
            ],
            if (profile.experience.isNotEmpty) ...[
              const SectionTitle(title: 'Experience'),
              ...profile.experience.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: AppTheme.spacingSm),
                child: ExperienceCard(experience: e),
              )),
              const SizedBox(height: AppTheme.spacingXl),
            ],
            if (profile.education.isNotEmpty) ...[
              const SectionTitle(title: 'Education'),
              ...profile.education.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: AppTheme.spacingSm),
                child: EducationCard(education: e),
              )),
              const SizedBox(height: AppTheme.spacingXl),
            ],
          ],
        ),
      ),
    );
  }
}

class _EmptyPortfolioBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.person_add, size: 64, color: colors.onSurfaceVariant),
            const SizedBox(height: AppTheme.spacingMd),
            Text('Your Portfolio is Empty', style: text.headlineSmall),
            const SizedBox(height: AppTheme.spacingSm),
            Text(
              'Tap the edit button to add your details, skills, projects, and more.',
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.spacingLg),
            ElevatedButton.icon(
              onPressed: () => context.push('/edit-profile'),
              icon: const Icon(Icons.edit),
              label: const Text('Edit Profile'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final dynamic profile;
  const _ProfileHeader({required this.profile});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        Center(child: ProfileAvatar(photoBase64: profile.photoBase64, size: AppTheme.avatarLg)),
        const SizedBox(height: AppTheme.spacingMd),
        Center(child: Text(profile.fullName, style: text.headlineMedium, textAlign: TextAlign.center)),
        if (profile.title.isNotEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: AppTheme.spacingXs),
              child: Text(profile.title, style: text.titleMedium?.copyWith(color: colors.primary)),
            ),
          ),
        Center(
          child: Padding(
            padding: const EdgeInsets.only(top: AppTheme.spacingXs),
            child: Text(profile.email, style: text.bodySmall),
          ),
        ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String value;
  const _ContactRow({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingXs),
      child: Row(
        children: [
          Icon(icon, size: AppTheme.iconMd, color: colors.primary),
          const SizedBox(width: AppTheme.spacingSm),
          Expanded(child: Text(value, style: text.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
