import 'dart:convert';

class UserProfile {
  final String email;
  final String fullName;
  final String title;
  final String bio;
  final String phone;
  final String location;
  final String website;
  final String linkedIn;
  final String github;
  final String? photoBase64;
  final List<String> skills;
  final List<ProjectItem> projects;
  final List<ExperienceItem> experience;
  final List<EducationItem> education;

  const UserProfile({
    required this.email,
    this.fullName = '',
    this.title = '',
    this.bio = '',
    this.phone = '',
    this.location = '',
    this.website = '',
    this.linkedIn = '',
    this.github = '',
    this.photoBase64,
    this.skills = const [],
    this.projects = const [],
    this.experience = const [],
    this.education = const [],
  });

  bool get isComplete =>
      fullName.isNotEmpty && title.isNotEmpty && skills.isNotEmpty;

  UserProfile copyWith({
    String? email,
    String? fullName,
    String? title,
    String? bio,
    String? phone,
    String? location,
    String? website,
    String? linkedIn,
    String? github,
    String? photoBase64,
    List<String>? skills,
    List<ProjectItem>? projects,
    List<ExperienceItem>? experience,
    List<EducationItem>? education,
  }) =>
      UserProfile(
        email: email ?? this.email,
        fullName: fullName ?? this.fullName,
        title: title ?? this.title,
        bio: bio ?? this.bio,
        phone: phone ?? this.phone,
        location: location ?? this.location,
        website: website ?? this.website,
        linkedIn: linkedIn ?? this.linkedIn,
        github: github ?? this.github,
        photoBase64: photoBase64 ?? this.photoBase64,
        skills: skills ?? this.skills,
        projects: projects ?? this.projects,
        experience: experience ?? this.experience,
        education: education ?? this.education,
      );

  Map<String, dynamic> toJson() => {
    'email': email,
    'fullName': fullName,
    'title': title,
    'bio': bio,
    'phone': phone,
    'location': location,
    'website': website,
    'linkedIn': linkedIn,
    'github': github,
    'photoBase64': photoBase64,
    'skills': skills,
    'projects': projects.map((p) => p.toJson()).toList(),
    'experience': experience.map((e) => e.toJson()).toList(),
    'education': education.map((e) => e.toJson()).toList(),
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    email: json['email'] as String? ?? '',
    fullName: json['fullName'] as String? ?? '',
    title: json['title'] as String? ?? '',
    bio: json['bio'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    location: json['location'] as String? ?? '',
    website: json['website'] as String? ?? '',
    linkedIn: json['linkedIn'] as String? ?? '',
    github: json['github'] as String? ?? '',
    photoBase64: json['photoBase64'] as String?,
    skills: (json['skills'] as List<dynamic>?)
        ?.map((s) => s as String)
        .toList() ??
        [],
    projects: (json['projects'] as List<dynamic>?)
        ?.map((p) => ProjectItem.fromJson(p as Map<String, dynamic>))
        .toList() ??
        [],
    experience: (json['experience'] as List<dynamic>?)
        ?.map(
            (e) => ExperienceItem.fromJson(e as Map<String, dynamic>))
        .toList() ??
        [],
    education: (json['education'] as List<dynamic>?)
        ?.map(
            (e) => EducationItem.fromJson(e as Map<String, dynamic>))
        .toList() ??
        [],
  );

  String toJsonString() => jsonEncode(toJson());

  factory UserProfile.fromJsonString(String source) =>
      UserProfile.fromJson(jsonDecode(source) as Map<String, dynamic>);
}

class ProjectItem {
  final String name;
  final String description;
  final String techStack;
  final String link;

  const ProjectItem({
    required this.name,
    this.description = '',
    this.techStack = '',
    this.link = '',
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'description': description,
    'techStack': techStack,
    'link': link,
  };

  factory ProjectItem.fromJson(Map<String, dynamic> json) => ProjectItem(
    name: json['name'] as String? ?? '',
    description: json['description'] as String? ?? '',
    techStack: json['techStack'] as String? ?? '',
    link: json['link'] as String? ?? '',
  );
}

class ExperienceItem {
  final String company;
  final String role;
  final String duration;
  final String description;

  const ExperienceItem({
    required this.company,
    required this.role,
    this.duration = '',
    this.description = '',
  });

  Map<String, dynamic> toJson() => {
    'company': company,
    'role': role,
    'duration': duration,
    'description': description,
  };

  factory ExperienceItem.fromJson(Map<String, dynamic> json) =>
      ExperienceItem(
        company: json['company'] as String? ?? '',
        role: json['role'] as String? ?? '',
        duration: json['duration'] as String? ?? '',
        description: json['description'] as String? ?? '',
      );
}

class EducationItem {
  final String institution;
  final String degree;
  final String year;

  const EducationItem({
    required this.institution,
    required this.degree,
    this.year = '',
  });

  Map<String, dynamic> toJson() => {
    'institution': institution,
    'degree': degree,
    'year': year,
  };

  factory EducationItem.fromJson(Map<String, dynamic> json) => EducationItem(
    institution: json['institution'] as String? ?? '',
    degree: json['degree'] as String? ?? '',
    year: json['year'] as String? ?? '',
  );
}
