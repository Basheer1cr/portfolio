import 'package:flutter/foundation.dart';
import '../models/user_profile.dart';
import '../services/profile_service.dart';

class ProfileProvider extends ChangeNotifier {
  final ProfileService _service;

  ProfileProvider({required ProfileService service}) : _service = service;

  UserProfile _profile = const UserProfile(email: '');
  UserProfile get profile => _profile;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isSaving = false;
  bool get isSaving => _isSaving;

  String? _message;
  String? get message => _message;

  Future<void> loadProfile(String email) async {
    _isLoading = true;
    notifyListeners();
    _profile = await _service.loadProfile(email);
    _isLoading = false;
    notifyListeners();
  }

  void updatePersonalDetails({
    String? fullName,
    String? title,
    String? bio,
    String? phone,
    String? location,
    String? website,
    String? linkedIn,
    String? github,
  }) {
    _profile = _profile.copyWith(
      fullName: fullName,
      title: title,
      bio: bio,
      phone: phone,
      location: location,
      website: website,
      linkedIn: linkedIn,
      github: github,
    );
    notifyListeners();
  }

  void setPhoto(String base64) {
    _profile = _profile.copyWith(photoBase64: base64);
    notifyListeners();
  }

  void addSkill(String skill) {
    _profile = _profile.copyWith(
      skills: _service.addSkill(_profile.skills, skill),
    );
    notifyListeners();
  }

  void removeSkill(String skill) {
    _profile = _profile.copyWith(
      skills: _service.removeSkill(_profile.skills, skill),
    );
    notifyListeners();
  }

  void addProject(ProjectItem item) {
    _profile = _profile.copyWith(
      projects: _service.addProject(_profile.projects, item),
    );
    notifyListeners();
  }

  void removeProject(int index) {
    _profile = _profile.copyWith(
      projects: _service.removeProject(_profile.projects, index),
    );
    notifyListeners();
  }

  void addExperience(ExperienceItem item) {
    _profile = _profile.copyWith(
      experience: _service.addExperience(_profile.experience, item),
    );
    notifyListeners();
  }

  void removeExperience(int index) {
    _profile = _profile.copyWith(
      experience: _service.removeExperience(_profile.experience, index),
    );
    notifyListeners();
  }

  void addEducation(EducationItem item) {
    _profile = _profile.copyWith(
      education: _service.addEducation(_profile.education, item),
    );
    notifyListeners();
  }

  void removeEducation(int index) {
    _profile = _profile.copyWith(
      education: _service.removeEducation(_profile.education, index),
    );
    notifyListeners();
  }

  Future<bool> saveProfile() async {
    _isSaving = true;
    _message = null;
    notifyListeners();
    try {
      await _service.saveProfile(_profile);
      _message = 'Profile saved successfully!';
      _isSaving = false;
      notifyListeners();
      return true;
    } catch (e) {
      _message = 'Failed to save profile';
      _isSaving = false;
      notifyListeners();
      return false;
    }
  }

  void clearMessage() {
    _message = null;
    notifyListeners();
  }
}
