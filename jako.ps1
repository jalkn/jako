# JAKO BIO — Canonical Generator
# Source: bio.ps1 | Output: index.html
# Architecture, Artistic Strategy, Data Model & Working Protocol
# Version: 3.1 | Updated: 2026-10-21

<#
================================================================
01. JAKO — CONCEPTUAL ARCHITECTURE
================================================================

                         JAKO
                           |
                        RESEARCH
                           |
                       JAKO.STUDIO
                           |
                          DROPS
                 +---------+---------+
                 |                   |
                PULL                PUSH
                 |                   |
          IMAGINE / INHALE     EXHALE / CREATE
                 |                   |
                 +---------+---------+
                           |
                         SPHERES
                           |
                BODY / SINERGIA / SUN
                            |
                            
                        IMAGE
                            |
                        MATTER
                            |
                            SPACE
                            |
                            BODY
                            |
                        NATURE
                            |
                        SYSTEM
                            |
                            TIME
                            |
                        MOVEMENT
                            |
                            CODE
                            |
                            ART
                            |
                +-----------+-----------+
                |                       |
            BIOKINETIC ART            LAND ART


JAKO is an evolving multidisciplinary artistic investigation
connecting research, projects, works, systems, documentation
and opportunities.

This diagram defines the conceptual architecture of the JAKO
ecosystem. Research informs JAKO.STUDIO; PULL and PUSH represent
complementary creative movements; SPHERE, DROPS and RELATIONS
describe how the ecosystem organizes entities and connections.

SPHERE and DROPS are internal conceptual terms. SPHERE
represents a major project, system or coherent field of work.
DROPS represent individual records or components, including
research records, works, publications, education and
professional experience. RELATIONS connect entities and make
the evolution of the ecosystem traceable.

These terms must not be confused with public-facing category
labels, entity classification, or the technical structure of
the frontend.


# ============================================================
# 02. ARTISTIC DIRECTION — CONCEPTUAL MAP
# ============================================================
<#
                         JAKO / BIO
                              |
                            IMAGE
                              |
                            MATTER
                              |
                             SPACE
                              |
                             BODY
                              |
                            NATURE
                              |
                            SYSTEM
                              |
                             TIME
                              |
                           MOVEMENT
                              |
                             CODE
                              |
                              ART
                              |
                  +-----------+-----------+
                  |                       |
             BIOKINETIC ART            LAND ART

RESEARCH ENGINE:
BIO MANIFESTO -> BIOKINETIC ENGINE -> ARTISTIC PRACTICE

PURPOSE:
Transform observations of body, nature, movement, material
and time into research, language, systems and physical works.

STRATEGY:
PROJECTS FIRST — ARTISTIC RESEARCH — MATERIALIZATION
DOCUMENTATION — EXHIBITION — SUSTAINABILITY

This map represents a conceptual trajectory, not a rigid
sequence or a claim that every stage is complete.



================================================================
02. FRONTEND ARCHITECTURE
================================================================

The public BIO interface preserves the SUN / BODY / SPIRIT
macro-architecture while evolving from a conventional CV and
portfolio into a living index of an artistic investigation.

The frontend prioritizes projects and research over
traditional professional credentials. Its purpose is to make
projects discoverable, communicate the artistic investigation,
document its evolution and provide access to relevant works
and publications.

SUN
Identity, navigation and primary actions.

BODY
Public-facing identity and biographical context.

SPIRIT
Projects, research, works and publications expressing the
conceptual, artistic and technological development of JAKO.

Expected public hierarchy:

SUN
└── site-header
    ├── site-brand-lockup
    └── header-controls
        ├── GitHub
        ├── PDF
        └── Theme Toggle

BODY
└── card-profile
    └── BIO / Artistic Identity

SPIRIT
├── card-projects
│   └── container-projects
├── card-research
│   └── container-research
├── card-books
│   └── container-books
└── card-background
    ├── card-experience
    │   └── container-experience
    └── card-education
        └── container-education


================================================================
03. PUBLIC TAXONOMY VS. INTERNAL DATA MODEL
================================================================

The public BIO interface uses descriptive, human-readable
categories according to the content being presented.

Public categories include Projects, Research, Works, Books,
Education and Job Experience.

SPHERE and DROPS remain internal conceptual terms. They must
not replace public section labels or become navigation
categories merely because they exist in the conceptual model.

The public category of an entity does not, by itself,
determine its internal conceptual role. A project or coherent
system may represent a SPHERE. A research record, work, book,
educational record or job experience may be represented as a
DROP, depending on the canonical entity model.

The distinction between conceptual role, entity CLASS,
entity TYPE and frontend presentation must remain explicit.

A visual section name is not an entity type. A container
named container-books does not imply that all research
content must be classified as a book. Moving a section in
the HTML does not change an entity's canonical classification,
identity or relations.


================================================================
04. INFORMATION HIERARCHY & STRATEGIC PRIORITIES
================================================================

The public BIO interface follows a project-first strategy.

Priority 1 — PROJECTS
Present projects and systems that embody the artistic,
conceptual and technological investigation. Projects must
be discoverable without requiring visitors to read the full
biography first.

Priority 2 — RESEARCH
Explain the theoretical, biokinetic and experimental
foundations connecting the projects. Research establishes
conceptual coherence without obscuring the projects.

Priority 3 — BOOKS & OTHER PUBLICATIONS
Present publications and documentation that extend or record
the investigation. Research, Books and Works remain distinct
public categories even if they share presentation components.

Priority 4 — BACKGROUND
Preserve education and job experience as context for the
practice rather than as the primary narrative.

This hierarchy reflects the evolution from a conventional
CV / portfolio toward BIO as a living index of an artistic
investigation. The commercial objective is to make projects
discoverable and viable while supporting the broader
artistic practice.


================================================================
05. ARCHITECTURAL BOUNDARIES
================================================================

The JAKO ecosystem has three distinct architectural levels:

1. CONCEPTUAL ARCHITECTURE
   JAKO, RESEARCH, JAKO.STUDIO, PULL, PUSH, SPHERE,
   DROPS and RELATIONS.

2. DATA ARCHITECTURE
   The canonical entity registry, including entity identity,
   CLASS, TYPE, attributes, metadata and relationships.

3. PRESENTATION ARCHITECTURE
   Public BIO sections, HTML containers, CSS components,
   JavaScript rendering functions and navigation behavior.

These levels are related but not interchangeable.

The conceptual model defines meaning.
The data model defines structured records.
The frontend determines how those records are presented.

A change in one level must not silently redefine the others.


================================================================
06. IMPLEMENTATION & MIGRATION RULES
================================================================

This document records the intended public hierarchy. It does
not assert that every listed category is already implemented
as a populated section.

The current entity-rendering containers are:

- container-projects
- container-research
- container-books
- container-experience
- container-education

Their IDs must remain stable while the HTML hierarchy and
CSS are refactored, unless the JavaScript renderer is updated
in the same approved change.

The intended presentation order is:

1. BIO / Artistic Identity
2. Projects
3. Research
4. Books
5. Background: Job Experience and Education

Background is a visual grouping, not a new entity TYPE.
Its child sections preserve the existing experience and
education containers.

Research, Books and Works remain conceptually distinct.
A dedicated Works section should only be added when its
rendering source and entity filter are explicitly defined.

VISION and the art opportunity registry may use the broader
JAKO ecosystem but remain a separate presentation concern
unless explicitly integrated into BIO.

Before changing CSS or JavaScript, verify selectors,
container references, event handlers and entity filters
against the canonical generator.

The canonical source remains bio.ps1. Generated frontend
files must not become independent sources of truth.
#>




# ============================================================
# CSS ARCHITECTURE — DOCUMENTATION
# ============================================================

# Source: src/global.css

<#
Responsibilities:
- Define design tokens, themes, typography and global resets.
- Style the SUN header and its primary controls.
- Style the main viewport and reusable vision-card component.
- Establish the project-first hierarchy for BIO, Projects,
  Research, Books and the grouped Background section.
- Keep .background-subsection visually subordinate to
  #card-background instead of styling it as a duplicate card.
- Preserve responsive behavior and accessible control states.
- Avoid coupling CSS to entity CLASS or TYPE values unless
  that relationship is explicitly part of the presentation API.

Planned structural selectors:
- #card-profile
- #card-projects
- #card-research
- #card-books
- #card-background
- #card-experience
- #card-education
- .background-subsection
- .section-heading
- .dropSphere-group


01. DESIGN TOKENS
    - Colors
    - Typography
    - Borders and surfaces
    - Spacing and transitions

02. THEMES
    - Dark (default)
    - Light

03. GLOBAL FOUNDATION
    - Reset and box-sizing
    - Body and viewport
    - Accessibility

04. SHARED COMPONENTS
    - Buttons
    - SVG icons
    - Glass surfaces
    - Reusable vision cards

05. SUN
    - Site header
    - Brand
    - Header controls

06. BODY
    - BIO / Artistic identity
    - Background
    - Job Experience
    - Education

07. SPIRIT
    - Projects
    - Research
    - Books

08. SHARED INTERACTIONS

09. RESPONSIVE AND PRINT

This is the intended organizational model. It is not permission
to rewrite the stylesheet or assume every category currently
exists as an independent section. Preserve working behavior,
identify duplication and dependencies, and refactor incrementally.

================================================================
JAKO — ARTISTIC STRATEGY & BIO MANIFESTO
================================================================

STRATEGIC TRANSITION

JAKO is evolving from a conventional CV / portfolio into BIO:
a living index of an artistic investigation.

BIO does not merely present professional experience, education,
skills or completed projects. It documents the evolution of a
multidisciplinary practice connecting visual arts, design,
physical production, software, data, movement, nature and
systems.

BIO makes the relationship between the artist, the research,
the works and the evolving JAKO ecosystem visible.

ARTISTIC DIRECTION

The central trajectory moves through:

IMAGE
  -> MATTER
  -> SPACE
  -> BODY
  -> NATURE
  -> SYSTEM
  -> TIME
  -> MOVEMENT
  -> CODE
  -> ART

The investigation develops toward BIOKINETIC ART and LAND ART,
exploring how movement, material, energy, territory, biological
processes and computational systems can become artistic
language.

The BIO MANIFESTO establishes the conceptual origin.
The BIOKINETIC ENGINE develops that origin through research,
notation, mathematical models, software and physical works.

JAKO is presented as an evolving artistic investigation,
not merely as a startup, software company or conventional
professional profile.


PROJECT-FIRST STRATEGY

The strategic priority is to develop, document, exhibit and
commercialize JAKO projects rather than organize the entire
practice around obtaining employment.

Projects are treated as active artistic and technological
entities within one interconnected ecosystem.

The objective is to turn research into tangible works,
demonstrable systems, exhibitions, commissions, products,
collaborations and sustainable sources of income.

Professional experience, education and technical skills remain
visible as evidence of the capacities supporting this practice.
They no longer define the primary narrative.

The commercial and artistic dimensions support one another.
Commercial activity can fund research and production; artistic
research gives the ecosystem its conceptual direction.


BIO AS AN ARTISTIC INTERFACE

BIO is both a public-facing identity and an interface for
navigating the JAKO ecosystem.

SUN:
Identity, navigation and primary actions.

BODY:
Biography, education, professional experience and the
biokinetic research engine.

SPIRIT:
Projects, works, publications and conceptual research.

The interface should prioritize clarity, visual coherence,
direct access to works and the relationships between entities.

BIO is not intended to imitate a conventional résumé. It should
function as a concise entry point into a larger investigation.


================================================================
PROJECT STATUS AND CHRONOLOGY
================================================================

ACTIVE describes the current strategic status of a JAKO project.

ACTIVE means that the project remains within the current
research, development, production, documentation, exhibition
or commercialization strategy.

ACTIVE does not automatically mean that the project is finished,
publicly available, funded, generating revenue or continuously
under development.

DATE and status represent different dimensions.

DATE must follow the documented meaning assigned to the
specific entity field. For project records, it should represent
the documented year or date of the first version, origin or
release when that is the defined convention.

DATE must not silently be repurposed to represent the latest
update, current status or completion date.

Chronology documents the evolution of the investigation.
Status documents its present operational condition.

Do not change existing dates, IDs or statuses merely to make
the registry look more uniform. Resolve ambiguity against
the original record or an explicit user decision.


================================================================
07. CANONICAL ENTITY MODEL
================================================================

JAKO_DATABASE is the canonical registry of the entities used
by the public BIO interface.

The documented model includes attributes such as:

ID
CLASS
TYPE
WORD
TITLE
DESCRIPTION
DATE
PLACE
MEDIA
TOOLS
AREA
LINKS
RELATIONS

This list documents the known model fields; it must not be
interpreted as permission to remove fields, rename attributes
or change their types.

CLASS and TYPE serve different purposes and must be interpreted
according to the existing data model.

Current documented combinations include:

- CLASS: DROP | TYPE: education
- CLASS: DROP | TYPE: experience
- CLASS: SPHERE | TYPE: project
- CLASS: DROP | TYPE: book

Verify the actual registry and validation logic before treating
these combinations as exhaustive.

AREA is part of the implemented entity model and must not be
omitted from documentation or validation merely because it was
absent from an earlier field list.

Data integrity rules:

- Every entity must preserve its stable ID.
- IDs must not be reused for unrelated entities.
- Attribute names and data types must remain consistent.
- Required fields must agree with the actual validator.
- Arrays must remain arrays where the implementation expects
  arrays, including applicable fields such as AREA, MEDIA,
  TOOLS, LINKS and RELATIONS.
- Relationships must reference the intended entities.
- Missing information must not be replaced with invented facts.
- Existing entities must not be silently deleted or merged.
- New attributes or changes to the schema require an explicit
  decision and corresponding implementation review.

Before editing JAKO_DATABASE, inspect the current registry,
rendering functions and validation rules together.


================================================================
08. ARTISTIC DOCUMENTATION
================================================================

Texts describing individual works should be autonomous and
suitable for exhibition contexts.

Whenever appropriate, the work itself should be the subject
of the text, written in the third person rather than framed
primarily as a personal résumé statement.

Documentation should distinguish:

- Conceptual intention.
- Research and development process.
- Material and technical decisions.
- Observable characteristics of the work.
- Relationships to movement, nature, space and time.
- Exhibition, publication or production history.

Claims about completed works, exhibitions, funding, awards
and institutional affiliations must be supported by evidence.

Distinguish clearly between a concept, a prototype, a work in
progress, a completed work and a publicly exhibited work.
Do not imply that an intended result has already been achieved.


================================================================
09. OPPORTUNITY REGISTRY AND VISION
================================================================

Artistic opportunities are external calls and programs tracked
separately from the canonical JAKO project entities.

Examples include:

- Exhibitions and open calls.
- Artist residencies.
- Commissions and public art.
- Publications.
- Grants and awards.
- Festivals and research programs.

The opportunity registry must not be merged into JAKO_DATABASE
as if every external call were a JAKO project.

VISION is intended to become a separate interface for browsing
and managing artistic opportunities. Its implementation and
data source must be defined explicitly; do not assume that
vision.html already exists or is operational.

Opportunity records may connect to relevant JAKO SPHERES or
works through explicit relationships. These links must use
real, existing entity identifiers rather than invented names
or implicit text matching.

OPPORTUNITY EVALUATION

Evaluate each opportunity according to:

- Eligibility and geographic restrictions.
- Artistic and conceptual affinity.
- Relevance to the biokinetic investigation.
- Production and travel feasibility.
- Funding, fees and material support.
- Potential for exhibition, documentation and future sales.
- Strategic value for the JAKO ecosystem.

VERIFICATION AND STATUS

An opportunity is not verified merely because it appears on
social media, in a screenshot or in a third-party listing.

Use official sources whenever possible. Distinguish the source
of a claim from an interpretation or recommendation.

Unknown conditions must remain explicitly marked UNKNOWN
or VERIFY until supported by a reliable source.

Use a clear status convention for opportunity records:

- OPEN: an active application period is supported by evidence.
- VERIFY: the deadline, eligibility, conditions or current
  availability has not been adequately confirmed.
- CLOSED: the application deadline has passed or the organizer
  confirms that applications are closed.
- CANCELLED: the organizer confirms cancellation.
- ARCHIVED: retained for historical reference, not presented
  as an active opportunity.

Do not classify a record as OPEN solely because its deadline
is unknown.

Do not present a past event date as an application deadline.
Distinguish application deadlines, event dates, residency
periods and announcement dates.

A dated opportunity snapshot describes the registry at that
point in time; it is not proof that every entry was verified
on that date.

Closed opportunities must be removed from the active shortlist.
If historical retention is required, preserve them in a
separate archive with their original IDs and status. Do not
reuse IDs after removing entries from the active view.

When updating the registry, reconcile all known entries against
the latest available records before declaring the list complete.


================================================================
10. WORKING PROTOCOL FOR FUTURE DEVELOPMENT
================================================================

These rules govern work on JAKO when continuing in this or
another chat.

SOURCE INSPECTION

- Inspect the current canonical source before proposing edits.
- Use the actual file contents as the basis for code changes.
- Do not assume that an earlier snippet matches the current
  repository.
- Distinguish verified implementation details from documented
  intentions and proposed future architecture.

INCREMENTAL CHANGES

- Identify the exact block or component to be changed.
- Explain the purpose and likely consequences of the change.
- Prefer minimal, coherent changes over unnecessary rewrites.
- Preserve working functionality unless removal is requested.
- Avoid introducing frameworks, dependencies or new files
  without explaining why they are needed.
- Do not silently alter IDs, schema, content or visual behavior.

APPROVAL AND EXECUTION

- Provide proposed changes for review when approval is needed.
- Do not modify files, commit, push, publish or deploy without
  the required authorization.
- A proposed commit message is a suggestion, not evidence
  that a commit has been made.
- Never claim to have executed tests, commands or deployments
  that were not actually run.

VALIDATION

Where applicable, verify separately:

1. PowerShell syntax.
2. Successful generator execution.
3. Existence and contents of generated files.
4. HTML, CSS and JavaScript consistency.
5. Entity schema, IDs and relationships.
6. Responsive, theme, interaction and print behavior.

Report what was tested, what passed, what failed and what
remains unverified. Do not treat a successful syntax check as
proof that the generated interface works correctly.

CONTEXT HANDOFF

When preparing context for a new chat, include:

- The current artistic strategy and objectives.
- The canonical source and generated-file contract.
- The actual entity schema and current naming conventions.
- Approved decisions and constraints.
- Outstanding problems and unresolved decisions.
- The current status of relevant tasks.
- The next recommended action.

Clearly distinguish APPROVED decisions, CURRENT IMPLEMENTATION,
PROPOSED changes and UNVERIFIED assumptions.

A new chat must not infer approval from a suggestion, confuse
a future plan with implemented functionality, or overwrite
established decisions without discussing the conflict.


================================================================
11. GOVERNING PRINCIPLE
================================================================

JAKO connects research, works, systems and opportunities
within a single evolving artistic practice.

BIO makes that practice legible.
The projects embody the investigation.
The works make it visible.
The documentation preserves its evolution.
The opportunity registry connects it to exhibitions,
commissions, residencies, audiences and potential income.

The objective is not simply to describe an artist's past,
but to make the ongoing investigation visible and actionable.

================================================================
END OF DOCUMENTATION BLOCK
================================================================
# ============================================================
# JAKO — ART OPPORTUNITY REGISTRY
# Snapshot: 2026-10-21
# Format: Unified Opportunity & Strategic Priority Table
# Source: User-provided screenshots and conversation records
# ============================================================

#>

# ============================================================
# JAKO BIO — CANONICAL OUTPUT PATHS
# ============================================================

$ErrorActionPreference = 'Stop'

$ProjectRoot = $PSScriptRoot

$OutputPath = Join-Path $ProjectRoot 'index.html'
$CssPath    = Join-Path $ProjectRoot 'src/global.css'
$JsPath     = Join-Path $ProjectRoot 'src/main.js'
$LogoPath   = Join-Path $ProjectRoot 'src/logos/jako.svg'

# ============================================================
# HTML — PUBLIC BIO INTERFACE
# ============================================================

$html = @'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JAKO // BIO — Artistic Investigation</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;600;700;900&family=Rajdhani:wght@500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="src/global.css">
</head>
<body>

    <div id="page-bg-overlay"></div>
    <div class="ambient-gradient"></div>

    <!-- MACRO-BLOCK 1: SUN — IDENTITY & GLOBAL NAVIGATION -->
    <header class="header-style-bar site-header" id="top">
        <a class="site-brand-lockup" href="#top" aria-label="JAKO home">
            <svg class="site-brand-mark" viewBox="0 0 100 100" aria-hidden="true">
                <g transform="rotate(180 50 50)">
                    <polygon points="80,20 20,20 30,35 70,35" />
                    <polygon points="50,42 58,50 50,58 42,50" />
                    <polygon points="30,65 70,65 80,80 20,80" />
                </g>
            </svg>
            <span class="site-brand"></span>
        </a>

        <nav class="header-controls" aria-label="Global controls">
            <a class="header-control" href="https://github.com/jalkn" target="_blank" rel="noopener noreferrer" aria-label="GitHub profile" title="GitHub">
                <svg class="header-icon" viewBox="0 0 24 24" aria-hidden="true">
                    <path fill="currentColor" d="M12 .297c-6.63 0-12 5.373-12 12 0 5.303 3.438 9.8 8.205 11.385.6.113.82-.258.82-.577 0-.285-.01-1.04-.015-2.04-3.338.724-4.042-1.61-4.042-1.61-.546-1.387-1.333-1.756-1.333-1.756-1.09-.745.083-.729.083-.729 1.205.085 1.84 1.237 1.84 1.237 1.07 1.834 2.807 1.304 3.492.997.108-.775.418-1.305.762-1.605-2.665-.3-5.467-1.334-5.467-5.93 0-1.31.468-2.38 1.235-3.22-.124-.303-.535-1.523.117-3.176 0 0 1.008-.322 3.3 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.29-1.552 3.295-1.23 3.295-1.23.655 1.653.244 2.873.12 3.176.77.84 1.233 1.91 1.233 3.22 0 4.61-2.807 5.625-5.48 5.92.43.372.823 1.102.823 2.222 0 1.604-.015 2.896-.015 3.286 0 .322.216.694.825.576C20.565 22.092 24 17.592 24 12.297c0-6.627-5.373-12-12-12"/>
                </svg>
            </a>

            <button class="header-control" id="download-pdf" type="button" aria-label="Download PDF" title="Download PDF">
                <svg class="header-icon icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
                    <polyline points="7 10 12 15 17 10"/>
                    <line x1="12" y1="15" x2="12" y2="3"/>
                </svg>
            </button>

            <button class="header-control" id="theme-toggle" type="button" aria-label="Switch to light theme" aria-pressed="true" title="Toggle theme">
                <svg class="header-icon theme-icon" viewBox="0 0 24 24" aria-hidden="true">
                    <circle class="theme-icon-sun" cx="12" cy="12" r="3.5" />
                    <path class="theme-icon-rays" d="M12 2v2m0 16v2M4.93 4.93l1.42 1.42m11.3 11.3 1.42 1.42M2 12h2m16 0h2M4.93 19.07l1.42-1.42m11.3-11.3 1.42-1.42" />
                </svg>
            </button>
        </nav>
    </header>

    <!-- MAIN VIEWPORT — PROJECT-FIRST PUBLIC HIERARCHY -->
    <main class="vision-scroll-viewport" id="main-viewport">

        <!-- 01. BIO — ARTISTIC IDENTITY | BODY -->
        <section class="vision-card" id="card-profile">
            <div class="engine-box" id="engine-box">
                <div>
                    <div class="engine-title-block">
                        <button class="profile-photo-btn" id="avatar-toggle" type="button" aria-label="Toggle profile photo" title="Toggle photo">
                            <svg class="site-brand-mark" viewBox="0 0 100 100" aria-hidden="true">
                                <g transform="rotate(90 50 50)">
                                    <polygon points="50,42 58,50 50,58 42,50" />
                                    <polygon points="30,65 70,65 80,80 20,80" />
                                </g>
                            </svg>
                        </button>
                        <span id="profile-name">BIO</span>
                    </div>

                    <p class="engine-text">
                        Multidisciplinary artist and software developer working across plastic arts, digital interfaces, visual systems, and biokinetic research. Translating human movement, code, and physical traction into computational systems. Experienced in full stack development, signage fabrication, and movement research. I speak Spanish, English, and Italian.
                    </p>
                </div>
            </div>
        </section>

        <!-- 02. PROJECTS | SPIRIT | PRIORITY 1 -->
        <section class="vision-card" id="card-projects">
            <div class="section-heading">
                <h2>Projects</h2>
            </div>
            <div class="dropSphere-group" id="container-projects"></div>
        </section>

        <!-- 03. RESEARCH | SPIRIT | PRIORITY 2 -->
        <section class="vision-card" id="card-research">
            <div class="section-heading">
                <h2>Research</h2>
            </div>
            <div class="dropSphere-group" id="container-research"></div>
        </section>

        <!-- 04. BOOKS | SPIRIT | PUBLICATIONS & REFERENCES -->
        <section class="vision-card" id="card-books">
            <div class="section-heading">
                <h2>Books</h2>
            </div>
            <div class="dropSphere-group" id="container-books"></div>
        </section>

        <!-- 05. BACKGROUND | BODY | PRIORITY 4 -->
        <section class="vision-card" id="card-background">

            <!-- Job Experience -->
            <section class="background-subsection" id="card-experience">
                <div class="section-heading">
                    <h2>Job Experience</h2>
                </div>
                <div class="dropSphere-group" id="container-experience"></div>
            </section>

            <!-- Education -->
            <section class="background-subsection" id="card-education">
                <div class="section-heading">
                    <h2>Education</h2>
                </div>
                <div class="dropSphere-group" id="container-education"></div>
            </section>

        </section>

    </main>

    <script src="src/main.js" defer></script>
</body>
</html>
'@

# ============================================================
# JAKO BRAND ASSET
# Output: src/logos/jako.svg
# ============================================================

$JAKO_LOGO_SVG = @'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100">
    <g transform="rotate(180 50 50)">
        <polygon points="80,20 20,20 30,35 70,35" />
        <polygon points="50,42 58,50 50,58 42,50" />
        <polygon points="30,65 70,65 80,80 20,80" />
    </g>
</svg>
'@

$css = @'
        /* =========================================================
           1. DESIGN TOKENS & GLOBAL RESETS (DEFAULT: DARK MODE)
           ========================================================= */
        :root {
            --jako-bg: #111315;
            --jako-text: #f4f5f7;
            --jako-border: rgba(255, 255, 255, 0.16);
            --jako-glass: rgba(25, 28, 31, 0.88);
            --gradient-start: rgba(255, 255, 255, 0.04);
            --gradient-mid: rgba(17, 19, 21, 0.86);
            --gradient-end: #111315;
            --icon-hover: #fff;
        }

        body.light-mode {
            --jako-bg: #f4f5f7;
            --jako-text: #0d0d0d;
            --jako-border: rgba(0, 0, 0, 0.12);
            --jako-glass: rgba(255, 255, 255, 0.88);
            --gradient-start: rgba(0, 0, 0, 0.02);
            --gradient-mid: rgba(244, 245, 247, 0.85);
            --gradient-end: #f4f5f7;
            --icon-hover: #000;
        }

        *, *::before, *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: inherit;
        }

        html, body {
            height: 100vh;
            max-height: 100vh;
            overflow: hidden;
        }

        body {
            font-family: 'Rajdhani', sans-serif;
            background-color: var(--jako-bg);
            color: var(--jako-text);
            width: 100vw;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
            align-items: center;
            user-select: none;
            position: relative;
            letter-spacing: 0.02em;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        ::selection {
            background-color: var(--jako-text);
            color: var(--jako-bg);
        }

        button, span, div {
            -webkit-tap-highlight-color: transparent;
        }

        /* Ambient Background Layers */
        #page-bg-overlay, .ambient-gradient {
            position: fixed;
            inset: 0;
        }

        #page-bg-overlay {
            background: radial-gradient(
                circle at 50% 30%,
                var(--gradient-start) 0%,
                var(--gradient-mid) 65%,
                var(--gradient-end) 100%
            );
            z-index: -1;
        }

        .ambient-gradient {
            background: linear-gradient(
                to bottom,
                rgba(0, 0, 0, 0.03),
                transparent,
                rgba(0, 0, 0, 0.03)
            );
            z-index: 0;
            pointer-events: none;
        }

        /* =========================================================
           2. MACRO-BLOCK 1: SUN — CONTINUOUS GLASS HEADER
           ========================================================= */
        .header-style-bar {
            flex-shrink: 0;
            display: flex;
            align-items: center;
            width: 100%;
            min-height: 42px;
            padding: 0 1rem;
            z-index: 100;
            background: var(--jako-glass);
            border-bottom: 1px solid var(--jako-border);
            backdrop-filter: blur(24px) saturate(125%);
            -webkit-backdrop-filter: blur(24px) saturate(125%);
        }

        .header-style-bar.site-header {
            justify-content: space-between;
            gap: 1rem;
            min-height: 46px;
            padding: 0 1rem;
            border-top: 0;
        }

        .site-brand-lockup {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            min-width: 0;
            color: var(--jako-text);
            text-decoration: none;
            white-space: nowrap;
        }

        .site-brand-mark {
            display: block;
            width: 21px;
            height: 21px;
            fill: currentColor;
            opacity: 0.92;
            flex: 0 0 auto;
        }

        .site-brand {
            font-family: 'Orbitron', sans-serif;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 0.2em;
        }

        .header-controls {
            display: flex;
            align-items: stretch;
            flex: 0 0 auto;
            min-height: 30px;
            overflow: hidden;
            color: var(--jako-text);
            background: var(--jako-glass);
            border: 1px solid var(--jako-border);
            border-radius: 3px;
            box-shadow:
                inset 0 1px 0 rgba(255, 255, 255, 0.08),
                0 2px 8px rgba(0, 0, 0, 0.035);
        }

        .header-control {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 38px;
            min-height: 30px;
            padding: 0;
            color: inherit;
            background: transparent;
            border: 0;
            border-radius: 0;
            cursor: pointer;
            text-decoration: none;
            transition: background-color 0.2s ease, color 0.2s ease;
        }

        .header-control + .header-control {
            border-left: 1px solid var(--jako-border);
        }

        .header-control:hover {
            background: var(--jako-border);
        }

        .header-control:active {
            background: var(--jako-border);
            box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.12);
        }

        .header-control:focus-visible,
        .site-brand-lockup:focus-visible {
            outline: 1px solid var(--jako-text);
            outline-offset: -3px;
        }

        .header-icon {
            display: block;
            width: 14px;
            height: 14px;
            color: currentColor;
            fill: currentColor;
            stroke: none;
            opacity: 0.76;
            transition: opacity 0.2s ease;
        }

        .icon-stroke {
            fill: none;
            stroke: currentColor;
            stroke-width: 1.8;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .theme-icon {
            fill: none;
            stroke: currentColor;
            stroke-width: 1.35;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .theme-icon-sun {
            fill: currentColor;
            stroke: none;
        }

        .header-control:hover .header-icon {
            opacity: 1;
        }

        /* =========================================================
           3. VIEWPORT & CARD SYSTEM
           ========================================================= */
        .vision-scroll-viewport {
            width: 100%;
            max-width: 580px;
            padding: 0.5rem 0.8rem 1rem 0.8rem;
            margin: 0 auto;
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
            flex-grow: 1;
            overflow-y: auto;
            overflow-x: hidden;
            scrollbar-width: thin;
        }

        .vision-card {
            background: var(--jako-glass);
            border: 1px solid var(--jako-border);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            padding: 0.6rem 0.8rem;
            border-radius: 4px;
            box-shadow: 0 1px 4px rgba(0, 0, 0, 0.2), inset 0 1px 0 rgba(255, 255, 255, 0.05);
            width: 100%;
        }

        body.light-mode .vision-card {
            box-shadow: 0 1px 4px rgba(0, 0, 0, 0.02), inset 0 1px 0 rgba(255, 255, 255, 0.4);
        }

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--jako-border);
            padding-bottom: 0.2rem;
            margin-bottom: 0.4rem;
        }

        .section-heading > span {
            font-family: 'Orbitron', sans-serif;
            font-size: 6px;
            font-weight: 700;
            letter-spacing: 0.1em;
            opacity: 0.5;
            text-transform: uppercase;
            text-align: left;
        }

        .section-heading h2 {
            font-family: 'Orbitron', sans-serif;
            font-size: 8.5px;
            font-weight: 700;
            letter-spacing: 0.15em;
            text-transform: uppercase;
            text-align: right;
        }

/* =========================================================
           4. MACRO-BLOCK 2: BODY (PROFILE, EDUCATION, EXPERIENCE)
           ========================================================= */
        .engine-box {
            display: flex;
            gap: 0.8rem;
            align-items: center;
        }

        .engine-avatar {
            width: 62px;
            height: 62px;
            border-radius: 4px;
            object-fit: cover;
            border: 1px solid var(--jako-border);
            flex-shrink: 0;
            cursor: pointer;
            transition: opacity 0.2s ease;
        }

        .engine-avatar:hover {
            opacity: 0.85;
        }

        /* Profile Title Block & Embedded SVG Button */
        .engine-title-block {
            font-family: 'Orbitron', sans-serif;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 0.15em;
            margin-bottom: 0.25rem;
            display: flex;
            align-items: center;
            gap: 0.4rem;
        }

        .profile-photo-btn {
            background: transparent;
            border: none;
            padding: 0;
            margin: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            color: var(--jako-text);
            opacity: 1;
            transition: color 0.2s ease, transform 0.15s ease;
        }

        .profile-photo-btn .site-brand-mark {
            display: block;
            width: 21px;
            height: 21px;
            fill: currentColor;
            transition: fill 0.2s ease;
        }

        .profile-photo-btn:hover {
            transform: scale(1.1);
        }

        .profile-photo-icon {
            width: 13px;
            height: 13px;
            fill: none;
            stroke: currentColor;
            stroke-width: 1.8;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .engine-text {
            line-height: 1.35;
            font-size: 11px;
            font-weight: 500;
            opacity: 0.9;
        }

        /* Entity Row Styles */
        .dropSphere-group {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }

        .dropSphere-row {
            display: flex;
            flex-direction: column;
            width: 100%;
            cursor: pointer;
            transition: opacity 0.15s ease;
        }

        .dropSphere-row:hover {
            opacity: 0.85;
        }

        .dropSphere-value {
            display: flex;
            flex-direction: column;
            gap: 0.15rem;
            width: 100%;
            font-size: 11px;
            line-height: 1.3;
        }

        .dropSphere-line-primary {
            display: flex;
            align-items: baseline;
            gap: 0.4rem;
            width: 100%;
            flex-wrap: wrap;
        }

        .dropSphere-line-secondary {
            display: flex;
            align-items: center;
            gap: 0.6rem;
            width: 100%;
            flex-wrap: wrap;
        }

        .dropSphere-label {
            flex-shrink: 0;
            font-family: monospace;
            font-size: 8px;
            font-weight: 500;
            letter-spacing: 0.02em;
            opacity: 0.55;
            line-height: 1;
            white-space: nowrap;
        }

        .experience-tools {
            display: inline-block;
            font-family: 'Orbitron', sans-serif;
            font-size: 6px;
            font-weight: 700;
            letter-spacing: 0.08em;
            opacity: 0.6;
        }

        .metadata {
            opacity: 0.55;
            font-size: 8.5px;
        }

        /* =========================================================
           5. MEDIA GALLERY & PREVIEWS
           ========================================================= */
        .media-preview {
            display: none;
            width: 100%;
            padding: 0.4rem 0 0.2rem 0;
        }

        .media-preview.is-open {
            display: flex;
        }

        .media-gallery {
            flex-direction: row;
            gap: 0.4rem;
            overflow-x: auto;
            scrollbar-width: thin;
        }

        .media-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 0.2rem;
            cursor: pointer;
            flex: 0 0 88px;
            background: transparent;
            border: none;
        }

        .media-item img {
            width: 100%;
            height: 64px;
            object-fit: contain;
            border: 1px solid var(--jako-border);
            border-radius: 4px;
            background: rgba(255, 255, 255, 0.8);
            transition: border-color 0.2s ease, transform 0.15s ease;
        }

        .media-item:hover img {
            transform: scale(1.02);
        }

        .media-item.is-selected img {
            border-color: var(--jako-text);
            box-shadow: 0 0 0 1px var(--jako-text);
        }

        .media-item span {
            font-family: 'Orbitron', sans-serif;
            font-size: 6px;
            font-weight: 700;
            letter-spacing: 0.08em;
            text-transform: uppercase;
            opacity: 0.6;
        }

        .selected-media-preview {
            width: 100%;
        }

        .selected-media-preview img {
            width: 100%;
            height: auto;
            max-height: 480px;
            object-fit: contain;
            border-radius: 4px;
            border: 1px solid var(--jako-border);
            margin-top: 0.3rem;
            background: rgba(0, 0, 0, 0.02);
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        /* =========================================================
           6. PRINT / PDF STYLES
           ========================================================= */
        @media print {
            html, body {
                height: auto !important;
                max-height: none !important;
                overflow: visible !important;
                background: #fff !important;
                color: #000 !important;
            }

            #page-bg-overlay, .ambient-gradient, .header-style-bar {
                display: none !important;
            }

            .vision-scroll-viewport {
                overflow: visible !important;
                height: auto !important;
                max-height: none !important;
                padding: 0 !important;
                max-width: 100% !important;
            }

            .vision-card {
                box-shadow: none !important;
                border: 1px solid #ddd !important;
                background: #fff !important;
                backdrop-filter: none !important;
                margin-bottom: 0.5rem;
                page-break-inside: avoid;
            }

            .media-preview.is-open {
                display: flex !important;
            }

            .selected-media-preview img {
                max-height: none !important;
                page-break-inside: avoid;
            }

            * {
                -webkit-print-color-adjust: exact !important;
                print-color-adjust: exact !important;
            }
        }

        @media (max-width: 360px) {
            .site-header {
                min-height: 42px;
                padding-inline: 0.65rem;
                gap: 0.5rem;
            }

            .site-brand-mark {
                width: 19px;
                height: 19px;
            }

            .site-brand {
                font-size: 10px;
                letter-spacing: 0.16em;
            }

            .header-control {
                width: 34px;
                min-height: 28px;
            }

            .header-controls {
                min-height: 28px;
            }
        }
'@

$js = @'
/**
 * JAKO DATABASE — Centralized Entity Registry
 */
const JAKO_DATABASE = {
    metadata: {
        name: "JAKO",
        model: "MASTER_ENTITY_MODEL",
        version: "1.0",
        architecture: "SUN_BODY_SPIRIT"
    },

    entities: [
        // =====================================================
        // EDUCATION
        // =====================================================
        {
            ID: "drop-edu-01",
            CLASS: "DROP",
            TYPE: "education",
            WORD: "Full Stack Development",
            DESCRIPTION: "Certifications",
            DATE: "ACTIVE",
            PLACE: "W3Schools, Online",
            MEDIA: [
                { src: "src/drop/certify/sqlQ.png", label: "SQL" },
                { src: "src/drop/certify/pythonQ.png", label: "Python" },
                { src: "src/drop/certify/pandasQ.png", label: "Pandas" },
                { src: "src/drop/certify/djangoQ.png", label: "Django" },
                { src: "src/drop/certify/AWScloudQ.png", label: "AWS Cloud" },
                { src: "src/drop/certify/htmlQ.png", label: "HTML" },
                { src: "src/drop/certify/phpQ.png", label: "PHP" }
            ],
            TOOLS: [
                "SQL", "Python", "Pandas", "Django",
                "AWS", "HTML", "PHP", "JavaScript"
            ],
            AREA: [
                "Software Development",
                "Web Development",
                "Data Science",
                "Automation"
            ],
            LINKS: [],
            RELATIONS: []
        },
        {
            ID: "drop-edu-02",
            CLASS: "DROP",
            TYPE: "education",
            WORD: "Bachelor in Fine Arts",
            DESCRIPTION: "Recognition Level 7",
            DATE: "12/22",
            PLACE: "NZQA, Auckland, New Zealand",
            MEDIA: [
                { src: "src/drop/certify/NZQA.png", label: "Degree" }
            ],
            TOOLS: [],
            AREA: [
                "Fine Arts",
                "Media Art",
                "Generative Art",
                "Land Art",
                "Biokinetic Art"
            ],
            LINKS: [],
            RELATIONS: []
        },
        {
            ID: "drop-edu-03",
            CLASS: "DROP",
            TYPE: "education",
            WORD: "Plastic Arts Educator",
            DESCRIPTION: "Degree",
            DATE: "03/15",
            PLACE: "University of Antioquia, Medellín, Colombia",
            MEDIA: [
                { src: "src/drop/certify/degreeQ.png", label: "English" },
                { src: "src/drop/certify/certificadoGrado.png", label: "Spanish" }
            ],
            TOOLS: [],
            AREA: [
                "Art Education",
                "Artistic Pedagogy",
                "Painting",
                "Drawing",
                "Performance Art",
                "Video Art",
                "Photography"
            ],
            LINKS: [],
            RELATIONS: []
        },

        // =====================================================
        // PROFESSIONAL EXPERIENCE
        // =====================================================
        {
            ID: "drop-exp-01",
            CLASS: "DROP",
            TYPE: "experience",
            WORD: "jako.studio",
            DESCRIPTION: "Media Art",
            DATE: "03/25 - ACTIVE",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: ["Python", "SQL", "Pandas", "Git"],
            AREA: [
                "Media Art",
                "Artistic Research",
                "Software Development",
                "Creative Coding",
                "Biokinetic Art"
            ],
            LINKS: [],
            RELATIONS: []
        },
        {
            ID: "drop-exp-02",
            CLASS: "DROP",
            TYPE: "experience",
            WORD: "Synthesis Consulting S.A.S.",
            DESCRIPTION: "RPA Developer",
            DATE: "10/24 - 02/25",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: ["Python", "PowerShell", "Bash"],
            AREA: [
                "Software Development",
                "Robotic Process Automation",
                "Workflow Automation"
            ],
            LINKS: [],
            RELATIONS: []
        },
        {
            ID: "drop-exp-03",
            CLASS: "DROP",
            TYPE: "experience",
            WORD: "Sharp Signs",
            DESCRIPTION: "Graphic Designer & Installer",
            DATE: "06/22 - 09/23",
            PLACE: "Auckland, New Zealand",
            MEDIA: [],
            TOOLS: [
                "CNC Router",
                "Vinyl Cutting Plotter",
                "Lamination Equipment",
                "Wrapping Tools"
            ],
            AREA: [
                "Graphic Design",
                "Signage",
                "Visual Communication",
                "Digital Fabrication"
            ],
            LINKS: [],
            RELATIONS: []
        },
        {
            ID: "drop-exp-04",
            CLASS: "DROP",
            TYPE: "experience",
            WORD: "Sign Creations NZ",
            DESCRIPTION: "Signs Installer",
            DATE: "04/21 - 05/22",
            PLACE: "Mount Maunganui, New Zealand",
            MEDIA: [],
            TOOLS: [
                "CNC Router",
                "Vinyl Cutting Plotter",
                "Inkjet Printer",
                "Lamination Equipment"
            ],
            AREA: [
                "Signage",
                "Large-Format Printing",
                "Digital Fabrication",
                "Installation"
            ],
            LINKS: [],
            RELATIONS: []
        },
        {
            ID: "drop-exp-09",
            CLASS: "DROP",
            TYPE: "experience",
            WORD: "ediciones&formas",
            DESCRIPTION: "Graphic Designer",
            DATE: "05/06 - 07/17",
            PLACE: "Medellín, Colombia",
            MEDIA: [
                { src: "src/drop/eyf/1.JPG", label: "Digital Printing" },
                { src: "src/drop/eyf/2.JPG", label: "Digital Printing" },
                { src: "src/drop/eyf/3.JPG", label: "Digital Printing" },
                { src: "src/drop/eyf/4.JPG", label: "Graphic Design" },
                { src: "src/drop/eyf/5.JPG", label: "Graphic Design" }
            ],
            TOOLS: [
                "CorelDRAW",
                "Adobe Illustrator",
                "Adobe Photoshop",
                "Adobe InDesign"
            ],
            AREA: [
                "Graphic Design",
                "Visual Communication",
                "Print Design",
                "Publishing",
                "Image Making"
            ],
            LINKS: [],
            RELATIONS: []
        },

        // =====================================================
        // PROJECTS
        // =====================================================
        {
            ID: "sphere-proj-02",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "NZ Trip",
            DESCRIPTION: "A visual documentation project exploring travel, landscape, aerial imagery, drawing, performance, and artistic encounters throughout New Zealand.",
            DATE: "09/23",
            PLACE: "New Zealand",
            MEDIA: [
                { src: "src/sphere/nzTrip/1.png", label: "1" },
                { src: "src/sphere/nzTrip/4.png", label: "4" },
                { src: "src/sphere/nzTrip/5.png", label: "5" },
                { src: "src/sphere/nzTrip/7.png", label: "7" },
                { src: "src/sphere/nzTrip/8.png", label: "8" },
                { src: "src/sphere/nzTrip/9.png", label: "9" },
                { src: "src/sphere/nzTrip/10.png", label: "10" },
                { src: "src/sphere/nzTrip/12.png", label: "12" },
                { src: "src/sphere/nzTrip/16.png", label: "16" },
                { src: "src/sphere/nzTrip/19.png", label: "19" },
                { src: "src/sphere/nzTrip/20.png", label: "20" },
                { src: "src/sphere/nzTrip/21.png", label: "21" },
                { src: "src/sphere/nzTrip/22.png", label: "22" },
                { src: "src/sphere/nzTrip/23.png", label: "23" },
                { src: "src/sphere/nzTrip/24.png", label: "24" },
                { src: "src/sphere/nzTrip/25.png", label: "25" },
                { src: "src/sphere/nzTrip/26.png", label: "26" },
                { src: "src/sphere/nzTrip/27.png", label: "27" },
                { src: "src/sphere/nzTrip/30.png", label: "30" }
            ],
            TOOLS: [],
            AREA: [
                "Visual Arts",
                "Aerial Photography",
                "Motion Graphics",
                "Drawing",
                "Performance Art",
                "Land Art"
            ],
            LINKS: [],
            RELATIONS: []
        },
        {
            ID: "sphere-proj-06",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "fotopanel.art",
            DESCRIPTION: "A mobile and web application for visualizing images on physical panels, exploring the relationship between digital imagery, material production, and spatial presentation.",
            DATE: "11/23",
            PLACE: "",
            MEDIA: [],
            TOOLS: [],
            AREA: [
                "Digital Art",
                "Visual Systems",
                "Creative Coding",
                "Product Design",
                "Physical Computing"
            ],
            LINKS: [],
            RELATIONS: []
        },
        {
            ID: "sphere-proj-07",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "Colombian Air Force Squads",
            DESCRIPTION: "A poster series developed around Colombian Air Force squadrons and aircraft, combining photographic imagery, digital compositing, and visual identity.",
            DATE: "09/25",
            PLACE: "Apiay, Meta, Colombia",
            MEDIA: [
                { src: "src/sphere/escuadrones/214.jpg", label: "Air Defense Squadron 214" },
                { src: "src/sphere/escuadrones/215.jpg", label: "Air Navigation Squadron 215" },
                { src: "src/sphere/escuadrones/A29B.jpg", label: "A29B Super Tucano" },
                { src: "src/sphere/escuadrones/AC47T.jpg", label: "AC47T Fantasma" },
                { src: "src/sphere/escuadrones/tucano.png", label: "AT27 Tucano" },
                { src: "src/sphere/escuadrones/blackhawk.png", label: "Black Hawk UH60L" },
                { src: "src/sphere/escuadrones/caravan.png", label: "C-208B Caravan" },
                { src: "src/sphere/escuadrones/hermes.png", label: "Hermes 900/450" },
                { src: "src/sphere/escuadrones/schweizer.png", label: "SA237B Schweizer" }
            ],
            TOOLS: [
                "Adobe Photoshop",
                "Digital Compositing",
                "Print Production"
            ],
            AREA: [
                "Graphic Design",
                "Poster Design",
                "Visual Identity",
                "Image Making",
                "Print Design"
            ],
            LINKS: [],
            RELATIONS: []
        },

        // =====================================================
        // ARDER — RESEARCH
        // =====================================================
        {
            ID: "research-arder",
            CLASS: "DROP",
            TYPE: "research",
            WORD: "ARDER — Research Manifesto",
            DESCRIPTION: "An artistic research project exploring the intersection of art and sport to make the invisible forces of the body visible. Through physical exertion, movement, repetition, ritual, play, signs, and objects, ARDER investigates how bodily energy, tension, pressure, and exhaustion can be translated into artistic forms. Its methodology combines physical practice, observation, documentation, questionnaires, bibliographic research, and artistic experimentation.",
            DATE: "2008–2010",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: [],
            AREA: [
                "Artistic Research",
                "Performance Art",
                "Body Art",
                "Kinetic Art",
                "Sports",
                "Aesthetics",
                "Embodied Research"
            ],
            LINKS: [],
            RELATIONS: []
        },

        // =====================================================
        // ARDER — ARTISTIC PROJECTS
        // Dates and location are provisional estimates.
        // MEDIA paths remain empty until confirmed.
        // =====================================================
        {
            ID: "sphere-arder-t1",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "ARDER T1",
            DESCRIPTION: "A series of paintings derived from playing tennis. The resulting marks reveal the forces, tensions, and energies experienced by the body during the game, translating athletic gestures and emotional variations into painterly surfaces.",
            DATE: "03/08",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: ["Paint", "Canvas", "Tennis Racket"],
            AREA: [
                "Painting",
                "Performance Art",
                "Body Art",
                "Kinetic Art"
            ],
            LINKS: [],
            RELATIONS: ["research-arder"]
        },
        {
            ID: "sphere-arder-v1",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "ARDER V1",
            DESCRIPTION: "A drawing action in which push-ups generate a sequence of charcoal lines on a white panel. One line is drawn after every twenty repetitions, and the action ends when physical exhaustion prevents continuation. Variations in the lines record changes in the body's pulse, making invisible physical forces visible.",
            DATE: "08/08",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: ["Charcoal", "White Panel"],
            AREA: [
                "Performance Art",
                "Drawing",
                "Body Art",
                "Kinetic Art"
            ],
            LINKS: [],
            RELATIONS: ["research-arder"]
        },
        {
            ID: "sphere-arder-s1",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "ARDER S1",
            DESCRIPTION: "A painting proposal exploring the forces generated by bodily movement and jumping. Through repetition, the body experiences gravity, pressure, and tension, transforming physical exertion into flashes of color and painterly expression.",
            DATE: "11/08",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: [],
            AREA: [
                "Painting",
                "Performance Art",
                "Body Art",
                "Kinetic Art"
            ],
            LINKS: [],
            RELATIONS: ["research-arder"]
        },
        {
            ID: "sphere-arder-p1",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "Pesa Arder No. 1",
            DESCRIPTION: "A sculptural performance involving a white weight made from two plaster discs weighing approximately thirty kilograms. Repeated lifting continues until exhaustion causes the weight to fall and break, releasing red paint. The fragmented object remains as a material trace of the forces and energy expended by the body.",
            DATE: "04/09",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: ["Plaster", "Weight", "Red Paint"],
            AREA: [
                "Sculpture",
                "Performance Art",
                "Installation Art",
                "Body Art"
            ],
            LINKS: [],
            RELATIONS: ["research-arder"]
        },
        {
            ID: "sphere-arder-p2",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "ARDER P2",
            DESCRIPTION: "An installation proposal that transforms the gallery into a space for physical exercise. It invites spectators or participants to experience the aesthetics of sport while making visible bodily gestures, sweating, breathing, agitation, and the physical changes produced by exertion.",
            DATE: "09/09",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: [],
            AREA: [
                "Installation Art",
                "Performance Art",
                "Participatory Art",
                "Body Art"
            ],
            LINKS: [],
            RELATIONS: ["research-arder"]
        },
        {
            ID: "sphere-arder-b1",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "ARDER B1",
            DESCRIPTION: "A participatory installation proposal in which a baseball player strikes a gallery wall with a bat and ball. Impact marks remain on the wall while the athlete's footprints trace the floor. The gallery becomes a surface that records bodily force through direct physical action.",
            DATE: "02/10",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: ["Baseball Bat", "Baseball"],
            AREA: [
                "Installation Art",
                "Performance Art",
                "Participatory Art",
                "Drawing",
                "Body Art"
            ],
            LINKS: [],
            RELATIONS: ["research-arder"]
        },
        {
            ID: "sphere-arder-e1",
            CLASS: "SPHERE",
            TYPE: "project",
            WORD: "ARDER E1",
            DESCRIPTION: "A performance in which the artist climbs gallery walls while drawing the trajectory of the body's joints. The resulting drawing records the tensions and forces generated by climbing, while the climber's sporting equipment remains part of the visual language of the action.",
            DATE: "07/10",
            PLACE: "Medellín, Colombia",
            MEDIA: [],
            TOOLS: [
                "Climbing Shoes",
                "Climbing Harness",
                "Ropes",
                "Chalk Bag",
                "Climbing Gloves"
            ],
            AREA: [
                "Performance Art",
                "Drawing",
                "Installation Art",
                "Body Art",
                "Kinetic Art"
            ],
            LINKS: [],
            RELATIONS: ["research-arder"]
        },

        // =====================================================
        // BOOKS AND CONCEPTUAL DOCUMENTS
        // =====================================================
        {
            ID: "sphere-book-01",
            CLASS: "SPHERE",
            TYPE: "book",
            WORD: "BIOMANIFESTO & THE COGNITIVE SYSTEM",
            DESCRIPTION: "An exploration of the unconscious mind and the body as a source of creativity, connected to biokinetic visualization through the Z-Dial concept.",
            DATE: "02/22",
            PLACE: "",
            MEDIA: [],
            TOOLS: [],
            AREA: [
                "Artistic Research",
                "Cognitive Systems",
                "Embodied Creativity",
                "Biokinetic Art"
            ],
            LINKS: [],
            RELATIONS: []
        },
        {
            ID: "sphere-book-02",
            CLASS: "SPHERE",
            TYPE: "book",
            WORD: "Z-DIAL — BIOKINETIC ENGINE",
            DESCRIPTION: "A conceptual and technical document exploring the Z-Dial biokinetic engine and its visual language.",
            DATE: "06/26",
            PLACE: "",
            MEDIA: [
                { src: "src/sphere/zDial/biodial.png", label: "BioDial" },
                { src: "src/sphere/zDial/dropdial.png", label: "DropDial" },
                { src: "src/sphere/zDial/sphere.png", label: "Sphere" }
            ],
            TOOLS: [],
            AREA: [
                "Biokinetic Art",
                "Generative Art",
                "Creative Coding",
                "Data Visualization",
                "System Design"
            ],
            LINKS: [],
            RELATIONS: []
        }
    ]
};


// =============================================================
// DATABASE VALIDATION — REPORT ONLY
// =============================================================
function validateDatabase(db) {
    const validPairs = [
        { CLASS: "DROP", TYPE: "education" },
        { CLASS: "DROP", TYPE: "experience" },
        { CLASS: "DROP", TYPE: "research" },
        { CLASS: "SPHERE", TYPE: "project" },
        { CLASS: "SPHERE", TYPE: "book" }
    ];

    const ids = new Set();
    const entityIds = new Set(db.entities.map(entity => entity.ID));

    db.entities.forEach(entity => {
        const prefix = `[JAKO VALIDATION] ${entity.ID || "Unknown entity"}`;

        if (!entity.ID) {
            console.warn(`${prefix}: Missing ID.`);
        } else if (ids.has(entity.ID)) {
            console.warn(`${prefix}: Duplicate ID.`);
        } else {
            ids.add(entity.ID);
        }

        const validPair = validPairs.some(
            pair => pair.CLASS === entity.CLASS && pair.TYPE === entity.TYPE
        );

        if (!validPair) {
            console.warn(`${prefix}: Invalid CLASS/TYPE pair.`);
        }

        ["WORD", "DESCRIPTION", "DATE", "PLACE"].forEach(field => {
            if (typeof entity[field] !== "string") {
                console.warn(`${prefix}: ${field} must be a string.`);
            }
        });

        ["MEDIA", "TOOLS", "AREA", "LINKS", "RELATIONS"].forEach(field => {
            if (!Array.isArray(entity[field])) {
                console.warn(`${prefix}: ${field} must be an array.`);
            }
        });

        if (Array.isArray(entity.MEDIA)) {
            entity.MEDIA.forEach((media, index) => {
                if (
                    !media ||
                    typeof media.src !== "string" ||
                    typeof media.label !== "string"
                ) {
                    console.warn(
                        `${prefix}: Invalid MEDIA entry at index ${index}.`
                    );
                }
            });
        }

        ["TOOLS", "AREA", "LINKS", "RELATIONS"].forEach(field => {
            if (Array.isArray(entity[field])) {
                entity[field].forEach((value, index) => {
                    if (typeof value !== "string" || !value.trim()) {
                        console.warn(
                            `${prefix}: Invalid ${field} entry at index ${index}.`
                        );
                    }
                });
            }
        });

        if (Array.isArray(entity.RELATIONS)) {
            entity.RELATIONS.forEach(relationId => {
                if (!entityIds.has(relationId)) {
                    console.warn(
                        `${prefix}: RELATIONS references unknown ID "${relationId}".`
                    );
                }
            });
        }
    });
}


// =============================================================
// ENTITY RENDERER
// =============================================================
function renderEntityGroup(typeFilter, containerId) {
    const container = document.getElementById(containerId);
    if (!container) return;

    const entities = JAKO_DATABASE.entities.filter(
        entity => entity.TYPE === typeFilter
    );

    container.innerHTML = entities.map(item => {
        const toolsList = item.TOOLS.length
            ? `<span class="experience-tools">${item.TOOLS.join(" · ")}</span>`
            : "";

        const areaList = item.AREA.length
            ? `<span class="entity-areas">${item.AREA.join(" · ")}</span>`
            : "";

        const placeLabel = item.PLACE
            ? `<span class="metadata">[${item.PLACE}]</span>`
            : "";

        let dateLabel = item.DATE || "—";

        if (dateLabel.includes(" - ")) {
            dateLabel = dateLabel.replace(" - ", "\n");
        }

        const hasMedia = item.MEDIA.length > 0;
        const toggleClass = hasMedia ? "media-toggle" : "";

        let mediaHtml = "";

        if (hasMedia) {
            const galleryItems = item.MEDIA.map(media => `
                <button
                    class="media-item"
                    type="button"
                    data-media-src="${media.src}"
                    data-media-alt="${media.label}"
                >
                    <img
                        src="${media.src}"
                        alt="${media.label}"
                        loading="lazy"
                        decoding="async"
                        onerror="this.style.display='none'"
                    >
                    <span>${media.label}</span>
                </button>
            `).join("");

            mediaHtml = `
                <div
                    class="media-preview media-gallery"
                    id="gallery-${item.ID}"
                >
                    ${galleryItems}
                </div>

                <div
                    class="media-preview selected-media-preview"
                    id="preview-${item.ID}"
                    aria-live="polite"
                >
                    <img
                        alt="Selected view"
                        src=""
                        loading="lazy"
                        decoding="async"
                    >
                </div>
            `;
        }

        return `
            <div
                class="dropSphere-row ${toggleClass}"
                data-entity-id="${item.ID}"
            >
                <div class="dropSphere-value">
                    <div class="dropSphere-line-primary">
                        <strong>${item.WORD}</strong>
                        ${item.DESCRIPTION ? "// " + item.DESCRIPTION : ""}
                        ${placeLabel}
                    </div>

                    <div class="dropSphere-line-secondary">
                        <span class="dropSphere-label">${dateLabel}</span>
                        ${toolsList}
                        ${areaList}
                    </div>
                </div>
            </div>
            ${mediaHtml}
        `;
    }).join("");
}


// =============================================================
// INTERACTIONS
// =============================================================
function initInteractions() {
    // Theme controller
    const themeBtn = document.getElementById("theme-toggle");

    if (themeBtn) {
        themeBtn.addEventListener("click", () => {
            const isLight = document.body.classList.toggle("light-mode");

            themeBtn.setAttribute("aria-pressed", String(!isLight));
            themeBtn.setAttribute(
                "aria-label",
                isLight ? "Switch to dark theme" : "Switch to light theme"
            );
        });
    }

    // Print / PDF controller
    const pdfBtn = document.getElementById("download-pdf");

    if (pdfBtn) {
        pdfBtn.addEventListener("click", () => window.print());
    }

    // Profile photo and name controller
    const avatarBtn = document.getElementById("avatar-toggle");
    const engineBox = document.getElementById("engine-box");
    const profileName = document.getElementById("profile-name");

    if (avatarBtn && engineBox) {
        avatarBtn.addEventListener("click", () => {
            const existingAvatar = engineBox.querySelector(".engine-avatar");

            if (existingAvatar) {
                existingAvatar.remove();

                if (profileName) {
                    profileName.textContent = "JAKO";
                }

                return;
            }

            const img = document.createElement("img");
            img.src = "src/img/photo.png";
            img.alt = "Alejandro Monsalve M.";
            img.className = "engine-avatar";
            img.onerror = function() {
                this.style.display = "none";
            };

            img.addEventListener("click", () => {
                img.remove();

                if (profileName) {
                    profileName.textContent = "JAKO";
                }
            });

            engineBox.prepend(img);

            if (profileName) {
                profileName.textContent = "ALEJANDRO MONSALVE M.";
            }
        });
    }

    // Gallery accordion and selected-image controller
    document.addEventListener("click", event => {
        const toggleRow = event.target.closest(".media-toggle");

        if (toggleRow) {
            const entityId = toggleRow.getAttribute("data-entity-id");
            const gallery = document.getElementById(`gallery-${entityId}`);
            const preview = document.getElementById(`preview-${entityId}`);

            if (!gallery) return;

            const isOpen = gallery.classList.contains("is-open");

            if (isOpen) {
                gallery.classList.remove("is-open");

                if (preview) {
                    preview.classList.remove("is-open");

                    const img = preview.querySelector("img");
                    if (img) img.src = "";
                }

                gallery.querySelectorAll(".media-item").forEach(button => {
                    button.classList.remove("is-selected");
                });
            } else {
                gallery.classList.add("is-open");
            }

            return;
        }

        const mediaItem = event.target.closest(".media-item");
        if (!mediaItem) return;

        const src = mediaItem.getAttribute("data-media-src");
        const gallery = mediaItem.closest(".media-gallery");
        if (!gallery) return;

        const previewContainer = gallery.nextElementSibling;

        if (
            !previewContainer ||
            !previewContainer.classList.contains("selected-media-preview")
        ) {
            return;
        }

        const img = previewContainer.querySelector("img");

        if (!img) return;

        if (mediaItem.classList.contains("is-selected")) {
            mediaItem.classList.remove("is-selected");
            previewContainer.classList.remove("is-open");
            img.src = "";
        } else {
            gallery.querySelectorAll(".media-item").forEach(button => {
                button.classList.remove("is-selected");
            });

            mediaItem.classList.add("is-selected");
            img.src = src;
            previewContainer.classList.add("is-open");
        }
    });
}


// =============================================================
// INITIALIZATION
// =============================================================
document.addEventListener("DOMContentLoaded", () => {
    validateDatabase(JAKO_DATABASE);

    renderEntityGroup("education", "container-education");
    renderEntityGroup("experience", "container-experience");
    renderEntityGroup("project", "container-projects");
    renderEntityGroup("research", "container-research");
    renderEntityGroup("book", "container-books");

    initInteractions();
});
'@


try {
    # ----------------------------------------------------------
    # 1. Validate project paths
    # ----------------------------------------------------------
    if ([string]::IsNullOrWhiteSpace($ProjectRoot)) {
        throw 'Could not resolve the repository directory from the script location.'
    }

    if (-not (Test-Path -LiteralPath $ProjectRoot -PathType Container)) {
        throw "Project directory does not exist: $ProjectRoot"
    }

    # ----------------------------------------------------------
    # 2. Validate embedded source content
    # ----------------------------------------------------------
    $RequiredContent = @{
        HTML = $html
        CSS  = $css
        JS   = $js
        LOGO = $JAKO_LOGO_SVG
    }

    foreach ($Entry in $RequiredContent.GetEnumerator()) {
        if ([string]::IsNullOrWhiteSpace($Entry.Value)) {
            throw "Embedded $($Entry.Key) content is empty."
        }
    }

    if (-not $html.TrimStart().StartsWith(
        '<!DOCTYPE html>',
        [System.StringComparison]::OrdinalIgnoreCase
    )) {
        throw 'The embedded HTML does not begin with a valid HTML doctype.'
    }

    if ($JAKO_LOGO_SVG -notmatch '(?s)^\s*<svg\b.*</svg>\s*$') {
        throw 'The embedded JAKO logo does not contain a valid SVG root element.'
    }

    # ----------------------------------------------------------
    # 3. Create output directories
    # ----------------------------------------------------------
    $SourceDirectory = Join-Path $ProjectRoot 'src'
    $LogoDirectory   = Join-Path $SourceDirectory 'logos'

    foreach ($Directory in @($SourceDirectory, $LogoDirectory)) {
        if (-not (Test-Path -LiteralPath $Directory -PathType Container)) {
            New-Item -ItemType Directory -Path $Directory -Force |
                Out-Null
        }
    }

    # ----------------------------------------------------------
    # 4. Write generated files using UTF-8 without BOM
    # ----------------------------------------------------------
    $Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

    [System.IO.File]::WriteAllText(
        $OutputPath,
        $html,
        $Utf8NoBom
    )

    [System.IO.File]::WriteAllText(
        $CssPath,
        $css,
        $Utf8NoBom
    )

    [System.IO.File]::WriteAllText(
        $JsPath,
        $js,
        $Utf8NoBom
    )

    [System.IO.File]::WriteAllText(
        $LogoPath,
        $JAKO_LOGO_SVG,
        $Utf8NoBom
    )

    # ----------------------------------------------------------
    # 5. Verify generated files exist and are not empty
    # ----------------------------------------------------------
    $GeneratedFiles = @(
        $OutputPath,
        $CssPath,
        $JsPath,
        $LogoPath
    )

    foreach ($File in $GeneratedFiles) {
        if (
            -not (Test-Path -LiteralPath $File -PathType Leaf) -or
            (Get-Item -LiteralPath $File).Length -eq 0
        ) {
            throw "Generated file is missing or empty: $File"
        }
    }

    # ----------------------------------------------------------
    # 6. Report successful generation
    # ----------------------------------------------------------
    Write-Host 'JAKO BIO generated successfully:' -ForegroundColor Green
    Write-Host "  HTML: $OutputPath"
    Write-Host "  CSS:  $CssPath"
    Write-Host "  JS:   $JsPath"
    Write-Host "  SVG:  $LogoPath"
}
catch {
    Write-Error "JAKO generation failed: $($_.Exception.Message)"
    exit 1
}