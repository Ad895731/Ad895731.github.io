import 'package:portfolio/domain/models/portfolio_models.dart';

/// Single source of truth for portfolio content.
class PortfolioRepository {
  const PortfolioRepository();

  // ===========================================================================
  // CONTACT & PROFILE DETAILS
  // ===========================================================================
  static const String _fullName = 'Aditya Pandey';
  static const String _monogram = 'AP';
  static const String _email = 'adityaiiituse7800@gmail.com';
  static const String _secondaryEmail = 'aditya.240104294@iiitbh.ac.in';
  static const bool _isEmailPlaceholder = false;
  static const String _linkedInHandle = 'aditya-pandey-897077326';
  static const String _linkedInUrl =
      'https://www.linkedin.com/in/$_linkedInHandle';
  static const bool _isLinkedInPlaceholder = false;
  static const String _githubHandle = 'Ad895731';
  static const String _githubUrl = 'https://github.com/$_githubHandle';
  static const String _codolioUrl = 'https://codolio.com/profile/adityan7800';
  // ===========================================================================

  PortfolioData getPortfolioData() {
    return const PortfolioData(
      name: _fullName,
      monogram: _monogram,
      roleLine: 'B.Tech Mathematics & Computing · IIIT Bhagalpur',
      headline: 'Engineering fast,\nreliable systems\nend to end.',
      subheadline:
          'Undergraduate developer and former SDE Intern building full-stack '
          'FastAPI backends, responsive Flutter apps, and applied ML/RAG '
          'services with measurable performance gains.',
      availabilityText: 'Open to Software Engineering Internships',
      location: 'Bhagalpur & Ghazipur, India',
      email: _email,
      secondaryEmail: _secondaryEmail,
      isEmailPlaceholder: _isEmailPlaceholder,
      linkedInUrl: _linkedInUrl,
      isLinkedInPlaceholder: _isLinkedInPlaceholder,
      githubUrl: _githubUrl,
      codolioUrl: _codolioUrl,
      terminalSnapshot: {
        'focus': 'Backend · Flutter · Applied ML',
        'education': 'IIIT Bhagalpur · CGPA 8.99/10',
        'leetcode': '1770 rating · 400+ solved',
        'latest': 'SDE Intern @ AVS SEVA Tech',
        'stack': 'Python · Dart · C++ · SQL',
        'status': 'ready_to_ship',
      },
      metrics: [
        MetricHighlight(
          value: '400+',
          label: 'Problems Solved',
          detail: 'LeetCode & competitive programming',
        ),
        MetricHighlight(
          value: '1770',
          label: 'LeetCode Rating',
          detail: 'Consistent algorithmic problem solver',
        ),
        MetricHighlight(
          value: '94.2%',
          label: 'OCR Accuracy',
          detail: 'Two-pass Pillow + Tesseract pipeline',
        ),
        MetricHighlight(
          value: '128+',
          label: 'Automated Tests',
          detail: '92 Pytest + 36 Flutter in StudentStay',
        ),
      ],
      projects: [
        ProjectItem(
          id: 'studentstay',
          title: 'StudentStay',
          subtitle: 'Student Accommodation Platform',
          year: '2026',
          summary:
              'Full-stack housing marketplace with in-database Haversine '
              'proximity search, Redis cache invalidation, and role-based '
              'security — without paid map APIs.',
          bullets: [
            'Built a full-stack housing marketplace (Flutter, FastAPI, '
                'PostgreSQL) with in-database Haversine proximity search and '
                'Redis Cache-Aside (SCAN invalidation), computing radius '
                'distances without paid map APIs.',
            'Cut API response payload size by 40% by replacing '
                'duplicate-producing joins with correlated SQL EXISTS '
                'subqueries and selectinload eager loading across room, rent, '
                'and sharing filters.',
            'Secured APIs with JWT, Argon2, 3-role RBAC, phone-masked '
                'inquiries, and magic-byte Supabase uploads; containerized with '
                'Docker and backed by 128+ tests (92 Pytest + 36 Flutter).',
          ],
          techStack: [
            'Flutter',
            'FastAPI',
            'PostgreSQL',
            'SQLAlchemy',
            'Redis',
            'Docker',
            'Supabase',
          ],
          categories: {ProjectCategory.fullStack, ProjectCategory.mobile},
          primaryMetric: '−40% payload size',
          secondaryMetric: '128+ tests',
          linkUrl: 'https://ad895731.github.io/StudentStay-/',
          linkLabel: 'Live Demo',
          isLiveDemo: true,
          isFeatured: true,
        ),
        ProjectItem(
          id: 'stockboarding',
          title: 'StockBoarding',
          subtitle: 'OCR-Based Inventory Onboarding',
          year: '2026',
          summary:
              'Cross-platform Flutter and async FastAPI inventory system that '
              'replaces manual SKU typing with a tuned image-processing and '
              'two-pass OCR pipeline.',
          bullets: [
            'Built a cross-platform Flutter and async FastAPI inventory app '
                'with PostgreSQL/SQLAlchemy, cutting manual SKU entry from 90s '
                'to <8s (91% faster) via multipart uploads and Pydantic CRUD '
                'APIs.',
            'Engineered an OCR/image-processing pipeline using Pillow '
                '(grayscale, Lanczos 2× upscaling, 2.0× contrast) and '
                'Tesseract with two-pass fallback (PSM 11 → 3), reaching 94.2% '
                'character accuracy.',
          ],
          techStack: [
            'Flutter',
            'FastAPI',
            'PostgreSQL',
            'SQLAlchemy',
            'Tesseract OCR',
            'Pillow',
            'Python',
          ],
          categories: {
            ProjectCategory.fullStack,
            ProjectCategory.mobile,
            ProjectCategory.aiMl,
          },
          primaryMetric: '91% faster entry',
          secondaryMetric: '94.2% OCR accuracy',
          linkUrl: 'https://github.com/Ad895731/-StockBoarding',
          linkLabel: 'GitHub Repo',
          isLiveDemo: false,
          isFeatured: true,
        ),
        ProjectItem(
          id: 'changerisk',
          title: 'ChangeRisk Predictor',
          subtitle: 'Change-Risk & Defect Prediction with RAG',
          year: '2026',
          summary:
              'FastAPI service scoring pull requests with a calibrated Random '
              'Forest and TreeSHAP explanations, paired with a grounded RAG '
              'assistant over incident post-mortems.',
          bullets: [
            'Built a FastAPI change-risk service scoring PRs via a calibrated '
                'Random Forest on 106,674 ApacheJIT commits (2003–2016 vs. '
                '2017–2019 split), reaching 0.58 PR-AUC (2.23× lift) with '
                'TreeSHAP in <30ms.',
            'Developed a RAG assistant (LangChain, pgvector, 768-dim '
                'embeddings) over incident post-mortems with a 0.65 '
                'cosine-similarity abstention gate returning NO_EVIDENCE to '
                'prevent hallucinated rollbacks.',
          ],
          techStack: [
            'Python',
            'FastAPI',
            'Scikit-learn',
            'TreeSHAP',
            'LangChain',
            'pgvector',
          ],
          categories: {ProjectCategory.fullStack, ProjectCategory.aiMl},
          primaryMetric: '0.58 PR-AUC (2.23× lift)',
          secondaryMetric: '<30ms TreeSHAP',
          linkUrl: 'https://github.com/Ad895731/change_risk_prediction-system1',
          linkLabel: 'GitHub Repo',
          isLiveDemo: false,
        ),
      ],
      experience: [
        ExperienceItem(
          role: 'SDE Intern',
          organization: 'AVS SEVA Technologies',
          context: 'Apna Yatri Mobility Platform',
          period: 'Jan 2026 – Aug 2026',
          location: 'Remote',
          bullets: [
            'Shipped 3+ features (ride selection, auth, admin screens) for the '
                'Apna Yatri mobility app by integrating REST APIs with Flutter '
                'using Provider state management; added JWT auth and '
                'validation.',
            'Fixed 5+ RenderFlex overflow bugs and built responsive layouts '
                'across Android and iOS devices.',
            'Wrote 8 widget and unit test suites with 65–100% (avg. 78%) '
                'coverage across ride selection, authentication, and admin '
                'screens.',
          ],
          tags: ['Flutter', 'REST APIs', 'Provider', 'JWT', 'Widget Testing'],
          isLeadership: false,
        ),
        ExperienceItem(
          role: 'Training & Placement Cell Coordinator',
          organization: 'IIIT Bhagalpur',
          context: 'Campus Placement Coordination',
          period: 'Dec 2025 – Present',
          location: 'Bhagalpur',
          bullets: [
            'Coordinating training and placement cell activities at IIIT '
                'Bhagalpur alongside undergraduate studies.',
          ],
          tags: ['Leadership', 'Coordination'],
          isLeadership: true,
        ),
        ExperienceItem(
          role: 'Adhyaay Mentor',
          organization: 'IIIT Bhagalpur',
          context: 'Academics & Competitive Programming Mentorship',
          period: 'Aug 2025 – Aug 2026',
          location: 'Bhagalpur',
          bullets: [
            'Guided 30+ juniors in academics and competitive programming.',
          ],
          tags: ['Mentorship', 'DSA', 'Competitive Programming'],
          isLeadership: true,
        ),
      ],
      skillCategories: [
        SkillCategory(
          name: 'Languages',
          code: '01',
          skills: ['Python', 'C++', 'C', 'Dart', 'SQL'],
        ),
        SkillCategory(
          name: 'Backend & Systems',
          code: '02',
          skills: [
            'FastAPI',
            'RESTful APIs',
            'SQLAlchemy',
            'Pydantic',
            'Alembic',
            'JWT',
            'Argon2',
            'RBAC',
            'Redis',
            'System Design',
          ],
        ),
        SkillCategory(
          name: 'Frontend & Mobile',
          code: '03',
          skills: [
            'Flutter',
            'Material 3',
            'Provider State Management',
            'Responsive Layouts',
            'OpenStreetMap',
          ],
        ),
        SkillCategory(
          name: 'Databases & Tools',
          code: '04',
          skills: [
            'PostgreSQL',
            'Supabase',
            'Docker',
            'Git',
            'GitHub',
            'Render',
            'Postman',
            'Pytest',
          ],
        ),
        SkillCategory(
          name: 'AI / ML & Data',
          code: '05',
          skills: [
            'Scikit-learn',
            'LangChain',
            'pgvector (RAG)',
            'TreeSHAP',
            'Tesseract OCR',
            'Pillow',
            'Gemini API',
          ],
        ),
        SkillCategory(
          name: 'Core CS',
          code: '06',
          skills: [
            'Data Structures & Algorithms',
            'Object-Oriented Programming',
            'DBMS',
            'Operating Systems',
          ],
        ),
      ],
      education: [
        EducationItem(
          degree: 'B.Tech, Mathematics and Computing',
          institution: 'Indian Institute of Information Technology, Bhagalpur',
          period: '2024 – Expected Jun 2028',
          location: 'Bhagalpur, Bihar',
          highlight: 'CGPA: 8.99/10.0',
        ),
        EducationItem(
          degree: 'CBSE Class XII',
          institution: 'The Sun Shine Senior Secondary School',
          period: 'Mar 2023',
          location: 'Ghazipur, Uttar Pradesh',
          highlight: 'Score: 91.8%',
        ),
      ],
      achievements: [
        AchievementItem(
          title: 'Competitive Programming & Problem Solving',
          detail:
              'Solved 400+ coding problems across LeetCode and competitive '
              'programming platforms.',
          metric: 'LeetCode 1770',
          linkUrl: _codolioUrl,
          linkLabel: 'View Codolio',
        ),
        AchievementItem(
          title: 'Student Mentorship & Placement Leadership',
          detail:
              'Training & Placement Cell Coordinator (Dec 2025 – Present) and '
              'Adhyaay Mentor (Aug 2025 – Aug 2026) guiding 30+ juniors in '
              'academics and competitive programming.',
          metric: '30+ juniors',
        ),
      ],
      socialLinks: [
        SocialLink(
          label: 'GitHub',
          handle: '@$_githubHandle',
          url: _githubUrl,
          isPlaceholder: false,
        ),
        SocialLink(
          label: 'Codolio',
          handle: 'adityan7800',
          url: _codolioUrl,
          isPlaceholder: false,
        ),
        SocialLink(
          label: 'LinkedIn',
          handle: _linkedInHandle,
          url: _linkedInUrl,
          isPlaceholder: _isLinkedInPlaceholder,
        ),
        SocialLink(
          label: 'Email',
          handle: _email,
          url: 'mailto:$_email',
          isPlaceholder: _isEmailPlaceholder,
        ),
      ],
    );
  }
}
