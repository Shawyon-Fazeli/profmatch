-- ============================================================
-- ProfMatch Seed Data
-- Migration: 002_seed_data.sql
-- Run AFTER 001_initial_schema.sql
-- ============================================================

-- ============================================================
-- UNIVERSITIES
-- ============================================================
INSERT INTO universities (slug, name, short_name, abbreviation, city, province, website_url, color_primary, color_secondary, color_text) VALUES
('queens',      'Queen''s University',                  'Queen''s',    'QU',  'Kingston',  'ON', 'https://www.queensu.ca',        '#002452', '#e6eaf2', '#ffffff'),
('waterloo',    'University of Waterloo',               'Waterloo',    'UW',  'Waterloo',  'ON', 'https://uwaterloo.ca',          '#ffd100', '#fffbe6', '#000000'),
('utoronto',    'University of Toronto',                'U of T',      'UT',  'Toronto',   'ON', 'https://www.utoronto.ca',       '#002A5C', '#e6eaf0', '#ffffff'),
('mcmaster',    'McMaster University',                  'McMaster',    'Mac', 'Hamilton',  'ON', 'https://www.mcmaster.ca',       '#7A003C', '#f5e6ef', '#ffffff'),
('western',     'University of Western Ontario',        'Western',     'UWO', 'London',    'ON', 'https://www.uwo.ca',            '#4F2683', '#ede8f5', '#ffffff'),
('york',        'York University',                      'York',        'YU',  'Toronto',   'ON', 'https://www.yorku.ca',          '#DA4428', '#fde9e6', '#ffffff'),
('tmu',         'Toronto Metropolitan University',      'TMU',         'TMU', 'Toronto',   'ON', 'https://www.torontomu.ca',      '#0062A3', '#e6f0f9', '#ffffff'),
('guelph',      'University of Guelph',                'Guelph',      'UG',  'Guelph',    'ON', 'https://www.uoguelph.ca',       '#C1002A', '#fbe6eb', '#ffffff'),
('laurier',     'Wilfrid Laurier University',           'Laurier',     'WLU', 'Waterloo',  'ON', 'https://www.wlu.ca',            '#8B1A2E', '#f5e8eb', '#ffffff'),
('ottawa',      'University of Ottawa',                 'uOttawa',     'UO',  'Ottawa',    'ON', 'https://www.uottawa.ca',        '#8F001A', '#f5e6e9', '#ffffff'),
('ontariotech', 'Ontario Tech University',              'Ontario Tech','OTU', 'Oshawa',    'ON', 'https://ontariotechu.ca',       '#0072CE', '#e6f1fb', '#ffffff')
ON CONFLICT (slug) DO NOTHING;

-- ============================================================
-- RESEARCH FIELDS
-- ============================================================
INSERT INTO research_fields (name, slug, emoji, category, description) VALUES
-- Life Sciences
('Neuroscience',           'neuroscience',           '🧠', 'Life Sciences',    'Study of the nervous system, brain function, and neural circuits'),
('Molecular Biology',      'molecular-biology',      '🧬', 'Life Sciences',    'Study of biological molecules and their interactions'),
('Cell Biology',           'cell-biology',           '🔬', 'Life Sciences',    'Study of cell structure, function, and processes'),
('Genetics',               'genetics',               '🧬', 'Life Sciences',    'Study of genes, heredity, and genetic variation'),
('Genomics',               'genomics',               '🧬', 'Life Sciences',    'Large-scale study of genomes and their functions'),
('Biochemistry',           'biochemistry',           '⚗️', 'Life Sciences',    'Chemistry of biological systems and processes'),
('Microbiology',           'microbiology',           '🦠', 'Life Sciences',    'Study of microorganisms and their interactions'),
('Virology',               'virology',               '🦠', 'Life Sciences',    'Study of viruses and viral diseases'),
('Bacteriophages',         'bacteriophages',         '🦠', 'Life Sciences',    'Study of viruses that infect bacteria'),
('Immunology',             'immunology',             '🛡️', 'Life Sciences',    'Study of the immune system and immune responses'),
('Stem Cell Biology',      'stem-cell-biology',      '🔬', 'Life Sciences',    'Study of stem cells and regenerative medicine'),
('Developmental Biology',  'developmental-biology',  '🌱', 'Life Sciences',    'Study of biological development from embryo to adult'),
('Structural Biology',     'structural-biology',     '🔬', 'Life Sciences',    'Study of 3D structure of biological molecules'),
('Systems Biology',        'systems-biology',        '🔬', 'Life Sciences',    'Holistic study of complex biological systems'),
('Bioinformatics',         'bioinformatics',         '💻', 'Life Sciences',    'Computational tools for biological data analysis'),
('Ecology',                'ecology',                '🌿', 'Life Sciences',    'Study of organisms and their environment'),
('Evolutionary Biology',   'evolutionary-biology',   '🦎', 'Life Sciences',    'Study of evolutionary processes and biodiversity'),
-- Medical & Health
('Cancer Research',        'cancer-research',        '🎗️', 'Medicine',         'Research into cancer biology, treatment, and prevention'),
('Pharmacology',           'pharmacology',           '💊', 'Medicine',         'Study of drug action and therapeutic applications'),
('Epidemiology',           'epidemiology',           '📈', 'Medicine',         'Study of disease distribution and determinants in populations'),
('Physiology',             'physiology',             '🫀', 'Medicine',         'Study of normal function of living organisms'),
('Cardiology',             'cardiology',             '❤️', 'Medicine',         'Study of the heart and cardiovascular system'),
('Neurology',              'neurology',              '🧠', 'Medicine',         'Medical study of disorders of the nervous system'),
('Oncology',               'oncology',               '🎗️', 'Medicine',         'Medical specialty dealing with cancer diagnosis and treatment'),
('Pathology',              'pathology',              '🔬', 'Medicine',         'Study of disease causes and effects'),
('Public Health',          'public-health',          '🏥', 'Medicine',         'Science of protecting and improving community health'),
('Drug Discovery',         'drug-discovery',         '💊', 'Medicine',         'Process of identifying new pharmaceutical candidates'),
('Endocrinology',          'endocrinology',          '🔬', 'Medicine',         'Study of hormones and endocrine system'),
-- Computing & Data
('Artificial Intelligence','artificial-intelligence','🤖', 'Computing',        'Development of intelligent computer systems'),
('Machine Learning',       'machine-learning',       '💻', 'Computing',        'Algorithms that learn from and make predictions on data'),
('Computational Biology',  'computational-biology',  '💻', 'Computing',        'Computational approaches to biological problems'),
('Biomedical Engineering', 'biomedical-engineering', '⚙️', 'Engineering',      'Application of engineering to medicine and biology'),
-- Physical & Mathematical Sciences
('Mathematics',            'mathematics',            '📐', 'Mathematics',      'Pure and applied mathematical research'),
('Statistics',             'statistics',             '📊', 'Mathematics',      'Mathematical analysis of data and probability'),
('Organic Chemistry',      'organic-chemistry',      '⚗️', 'Chemistry',        'Study of carbon-based compounds and reactions'),
('Environmental Science',  'environmental-science',  '🌿', 'Environmental',    'Interdisciplinary study of natural environments'),
-- Social & Behavioural
('Psychology',             'psychology',             '🧠', 'Social Sciences',  'Scientific study of mind and behaviour'),
('Cognitive Science',      'cognitive-science',      '🧠', 'Social Sciences',  'Interdisciplinary study of mind and intelligence'),
('Bioethics',              'bioethics',              '⚖️', 'Social Sciences',  'Ethical issues in biology, medicine, and healthcare'),
('Proteomics',             'proteomics',             '🧬', 'Life Sciences',    'Large-scale study of proteins in biological systems')
ON CONFLICT (slug) DO NOTHING;
