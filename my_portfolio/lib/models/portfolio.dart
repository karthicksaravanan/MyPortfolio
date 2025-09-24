class Portfolio {
  final String name;
  final String headline;
  final String summary;
  final List<Experience> experience;
  final List<Education> education;
  final List<String> skills;
  final List<Project> projects;
  final ContactInfo contactInfo;

  Portfolio({
    required this.name,
    required this.headline,
    required this.summary,
    required this.experience,
    required this.education,
    required this.skills,
    required this.projects,
    required this.contactInfo,
  });

  factory Portfolio.fromJson(Map<String, dynamic> json) {
    final record = json['record'];
    if (record == null) {
      throw Exception('Invalid data format: record is null');
    }
    return Portfolio(
      name: record['name'] ?? '',
      headline: record['headline'] ?? '',
      summary: record['summary'] ?? '',
      experience: (record['experience'] as List?)
              ?.map((i) => Experience.fromJson(i))
              .toList() ??
          [],
      education: (record['education'] as List?)
              ?.map((i) => Education.fromJson(i))
              .toList() ??
          [],
      skills: List<String>.from(record['skills'] ?? []),
      projects: (record['projects'] as List?)
              ?.map((i) => Project.fromJson(i))
              .toList() ??
          [],
      contactInfo: ContactInfo.fromJson(record['contact_info'] ?? {}),
    );
  }
}

class Experience {
  final String jobTitle;
  final String company;
  final String dates;
  final String description;

  Experience({
    required this.jobTitle,
    required this.company,
    required this.dates,
    required this.description,
  });

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      jobTitle: json['job_title'] ?? '',
      company: json['company'] ?? '',
      dates: json['dates'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

class Education {
  final String degree;
  final String university;
  final String dates;

  Education({
    required this.degree,
    required this.university,
    required this.dates,
  });

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      degree: json['degree'] ?? '',
      university: json['university'] ?? '',
      dates: json['dates'] ?? '',
    );
  }
}

class Project {
  final String projectName;
  final String description;
  final List<String> technologiesUsed;

  Project({
    required this.projectName,
    required this.description,
    required this.technologiesUsed,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      projectName: json['project_name'] ?? '',
      description: json['description'] ?? '',
      technologiesUsed: List<String>.from(json['technologies_used'] ?? []),
    );
  }
}

class ContactInfo {
  final String email;
  final String github;
  final String linkedin;
  final String website;
  final String? mobile;

  ContactInfo({
    required this.email,
    required this.github,
    required this.linkedin,
    required this.website,
    this.mobile,
  });

  factory ContactInfo.fromJson(Map<String, dynamic> json) {
    return ContactInfo(
      email: json['email'] ?? '',
      github: json['github'] ?? '',
      linkedin: json['linkedin'] ?? '',
      website: json['website'] ?? '',
      mobile: json['mobile'],
    );
  }
}
