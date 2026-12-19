import 'package:flutter/foundation.dart';

/// Filter categories for the project showcase.
enum ProjectCategory {
  all('All'),
  fullStack('Full-Stack'),
  mobile('Mobile'),
  aiMl('AI / ML');

  const ProjectCategory(this.label);

  final String label;
}

/// Primary sections navigated from the header bar.
enum PortfolioSection {
  about('About', '00'),
  projects('Projects', '01'),
  experience('Experience', '02'),
  skills('Skills', '03'),
  education('Background', '04'),
  contact('Contact', '05');

  const PortfolioSection(this.label, this.indexCode);

  final String label;
  final String indexCode;
}

@immutable
class MetricHighlight {
  const MetricHighlight({
    required this.value,
    required this.label,
    required this.detail,
  });

  final String value;
  final String label;
  final String detail;
}

@immutable
class ProjectItem {
  const ProjectItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.year,
    required this.summary,
    required this.bullets,
    required this.techStack,
    required this.categories,
    required this.primaryMetric,
    required this.secondaryMetric,
    required this.linkUrl,
    required this.linkLabel,
    required this.isLiveDemo,
    this.isFeatured = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final String year;
  final String summary;
  final List<String> bullets;
  final List<String> techStack;
  final Set<ProjectCategory> categories;
  final String primaryMetric;
  final String secondaryMetric;
  final String linkUrl;
  final String linkLabel;
  final bool isLiveDemo;
  final bool isFeatured;

  bool matches(ProjectCategory filter) {
    if (filter == ProjectCategory.all) return true;
    return categories.contains(filter);
  }
}

@immutable
class ExperienceItem {
  const ExperienceItem({
    required this.role,
    required this.organization,
    required this.context,
    required this.period,
    required this.location,
    required this.bullets,
    required this.tags,
    required this.isLeadership,
  });

  final String role;
  final String organization;
  final String context;
  final String period;
  final String location;
  final List<String> bullets;
  final List<String> tags;
  final bool isLeadership;
}

@immutable
class SkillCategory {
  const SkillCategory({
    required this.name,
    required this.code,
    required this.skills,
  });

  final String name;
  final String code;
  final List<String> skills;
}

@immutable
class EducationItem {
  const EducationItem({
    required this.degree,
    required this.institution,
    required this.period,
    required this.location,
    this.highlight,
  });

  final String degree;
  final String institution;
  final String period;
  final String location;
  final String? highlight;
}

@immutable
class AchievementItem {
  const AchievementItem({
    required this.title,
    required this.detail,
    this.metric,
    this.linkUrl,
    this.linkLabel,
  });

  final String title;
  final String detail;
  final String? metric;
  final String? linkUrl;
  final String? linkLabel;
}

@immutable
class SocialLink {
  const SocialLink({
    required this.label,
    required this.handle,
    required this.url,
    required this.isPlaceholder,
  });

  final String label;
  final String handle;
  final String url;
  final bool isPlaceholder;
}

@immutable
class PortfolioData {
  const PortfolioData({
    required this.name,
    required this.monogram,
    required this.roleLine,
    required this.headline,
    required this.subheadline,
    required this.availabilityText,
    required this.location,
    required this.email,
    this.secondaryEmail,
    required this.isEmailPlaceholder,
    required this.linkedInUrl,
    required this.isLinkedInPlaceholder,
    required this.githubUrl,
    required this.codolioUrl,
    required this.terminalSnapshot,
    required this.metrics,
    required this.projects,
    required this.experience,
    required this.skillCategories,
    required this.education,
    required this.achievements,
    required this.socialLinks,
  });

  final String name;
  final String monogram;
  final String roleLine;
  final String headline;
  final String subheadline;
  final String availabilityText;
  final String location;
  final String email;
  final String? secondaryEmail;
  final bool isEmailPlaceholder;
  final String linkedInUrl;
  final bool isLinkedInPlaceholder;
  final String githubUrl;
  final String codolioUrl;
  final Map<String, String> terminalSnapshot;
  final List<MetricHighlight> metrics;
  final List<ProjectItem> projects;
  final List<ExperienceItem> experience;
  final List<SkillCategory> skillCategories;
  final List<EducationItem> education;
  final List<AchievementItem> achievements;
  final List<SocialLink> socialLinks;
}
