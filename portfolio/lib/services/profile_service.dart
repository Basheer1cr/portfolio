import '../models/user_profile.dart';
import '../repositories/profile_repository.dart';

class ProfileService {
  final ProfileRepository _repository;

  ProfileService({required ProfileRepository repository})
      : _repository = repository;

  Future<UserProfile> loadProfile(String email) async {
    final profile = await _repository.getProfile(email);
    return profile ?? UserProfile(email: email);
  }

  Future<void> saveProfile(UserProfile profile) async {
    await _repository.saveProfile(profile);
  }

  List<String> addSkill(List<String> current, String skill) {
    final trimmed = skill.trim();
    if (trimmed.isEmpty) return current;
    if (current.contains(trimmed)) return current;
    return [...current, trimmed];
  }

  List<String> removeSkill(List<String> current, String skill) {
    return current.where((s) => s != skill).toList();
  }

  List<ProjectItem> addProject(List<ProjectItem> current, ProjectItem item) {
    if (item.name.trim().isEmpty) return current;
    return [...current, item];
  }

  List<ProjectItem> removeProject(List<ProjectItem> current, int index) {
    final list = [...current];
    if (index >= 0 && index < list.length) list.removeAt(index);
    return list;
  }

  List<ExperienceItem> addExperience(
      List<ExperienceItem> current, ExperienceItem item) {
    if (item.company.trim().isEmpty || item.role.trim().isEmpty) {
      return current;
    }
    return [...current, item];
  }

  List<ExperienceItem> removeExperience(
      List<ExperienceItem> current, int index) {
    final list = [...current];
    if (index >= 0 && index < list.length) list.removeAt(index);
    return list;
  }

  List<EducationItem> addEducation(
      List<EducationItem> current, EducationItem item) {
    if (item.institution.trim().isEmpty || item.degree.trim().isEmpty) {
      return current;
    }
    return [...current, item];
  }

  List<EducationItem> removeEducation(
      List<EducationItem> current, int index) {
    final list = [...current];
    if (index >= 0 && index < list.length) list.removeAt(index);
    return list;
  }
}
