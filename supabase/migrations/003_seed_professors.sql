-- ============================================================
-- ProfMatch Seed Data — Professors
-- Migration: 003_seed_professors.sql
-- Run AFTER 002_seed_universities_fields.sql
-- ============================================================
-- NOTE: Professor data is realistic but fictional.
-- Names, emails, and profiles do not represent real individuals.
-- ============================================================

-- Helper: insert a professor and their research links
-- We use a DO block so we can use variables

DO $$
DECLARE
  -- University IDs
  uid_queens      UUID; uid_waterloo UUID; uid_utoronto UUID;
  uid_mcmaster    UUID; uid_western  UUID; uid_york     UUID;
  uid_tmu         UUID; uid_guelph   UUID; uid_laurier  UUID;
  uid_ottawa      UUID; uid_ontario  UUID;

  -- Field IDs (stored for linking)
  fid RECORD;
  fields JSONB := '{}'::JSONB;

  -- Temp professor ID
  pid UUID;

BEGIN
  -- Load university IDs
  SELECT id INTO uid_queens      FROM universities WHERE slug = 'queens';
  SELECT id INTO uid_waterloo    FROM universities WHERE slug = 'waterloo';
  SELECT id INTO uid_utoronto    FROM universities WHERE slug = 'utoronto';
  SELECT id INTO uid_mcmaster    FROM universities WHERE slug = 'mcmaster';
  SELECT id INTO uid_western     FROM universities WHERE slug = 'western';
  SELECT id INTO uid_york        FROM universities WHERE slug = 'york';
  SELECT id INTO uid_tmu         FROM universities WHERE slug = 'tmu';
  SELECT id INTO uid_guelph      FROM universities WHERE slug = 'guelph';
  SELECT id INTO uid_laurier     FROM universities WHERE slug = 'laurier';
  SELECT id INTO uid_ottawa      FROM universities WHERE slug = 'ottawa';
  SELECT id INTO uid_ontario     FROM universities WHERE slug = 'ontariotech';

  -- Load all field IDs into a JSONB map for easy reference
  FOR fid IN SELECT id, slug FROM research_fields LOOP
    fields := fields || jsonb_build_object(fid.slug, fid.id::TEXT);
  END LOOP;

  -- ==========================================================
  -- QUEEN'S UNIVERSITY
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'Sarah', 'Mitchell', 'Department of Biomedical & Molecular Sciences', 'sarah.mitchell@queensu.ca', 'https://www.queensu.ca/bmsc/mitchell', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'neuroscience')::UUID, TRUE), (pid, (fields->>'cell-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'synaptic plasticity'),(pid,'neural circuit mapping'),(pid,'Alzheimer''s disease models'),(pid,'calcium imaging');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'James', 'Okafor', 'Department of Biomedical & Molecular Sciences', 'j.okafor@queensu.ca', 'https://www.queensu.ca/bmsc/okafor', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'cancer-research')::UUID, TRUE), (pid, (fields->>'molecular-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'tumour microenvironment'),(pid,'immunotherapy'),(pid,'oncogene signalling'),(pid,'breast cancer');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'Priya', 'Nair', 'Department of Psychology', 'p.nair@queensu.ca', 'https://www.queensu.ca/psychology/nair', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'psychology')::UUID, TRUE), (pid, (fields->>'neuroscience')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'cognitive psychology'),(pid,'neuropsychology'),(pid,'memory consolidation'),(pid,'anxiety disorders');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'David', 'Tremblay', 'Department of Mathematics & Statistics', 'd.tremblay@queensu.ca', 'https://www.queensu.ca/mathstat/tremblay', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'mathematics')::UUID, TRUE), (pid, (fields->>'statistics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'algebraic topology'),(pid,'combinatorics'),(pid,'mathematical modelling'),(pid,'graph theory');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'Maria', 'Chen', 'Department of Biomedical & Molecular Sciences', 'm.chen@queensu.ca', 'https://www.queensu.ca/bmsc/chen', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'immunology')::UUID, TRUE), (pid, (fields->>'microbiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'T cell activation'),(pid,'autoimmune disease'),(pid,'vaccine adjuvants'),(pid,'mucosal immunity');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'Robert', 'Patel', 'Department of Biology', 'r.patel@queensu.ca', 'https://www.queensu.ca/biology/patel', FALSE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'ecology')::UUID, TRUE), (pid, (fields->>'evolutionary-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'population dynamics'),(pid,'conservation genetics'),(pid,'freshwater ecology'),(pid,'species invasions');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'Angela', 'Dubois', 'Department of Chemistry', 'a.dubois@queensu.ca', 'https://www.queensu.ca/chemistry/dubois', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'organic-chemistry')::UUID, TRUE), (pid, (fields->>'drug-discovery')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'asymmetric synthesis'),(pid,'natural product chemistry'),(pid,'green chemistry'),(pid,'medicinal chemistry');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'Kevin', 'Yamamoto', 'School of Computing', 'k.yamamoto@queensu.ca', 'https://www.queensu.ca/computing/yamamoto', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'artificial-intelligence')::UUID, TRUE), (pid, (fields->>'bioinformatics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'deep learning'),(pid,'medical image analysis'),(pid,'graph neural networks'),(pid,'explainable AI');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'Fatima', 'Al-Hassan', 'Department of Biomedical & Molecular Sciences', 'f.alhassan@queensu.ca', 'https://www.queensu.ca/bmsc/alhassan', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'genetics')::UUID, TRUE), (pid, (fields->>'genomics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'human genetic disease'),(pid,'CRISPR gene editing'),(pid,'mitochondrial genetics'),(pid,'epigenomics');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_queens, 'Thomas', 'Leblanc', 'School of Medicine', 't.leblanc@queensu.ca', 'https://www.queensu.ca/medicine/leblanc', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'cardiology')::UUID, TRUE), (pid, (fields->>'physiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'cardiac electrophysiology'),(pid,'heart failure'),(pid,'arrhythmia mechanisms'),(pid,'cardiac imaging');

  -- ==========================================================
  -- UNIVERSITY OF WATERLOO
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Ananya', 'Krishnan', 'Department of Biology', 'a.krishnan@uwaterloo.ca', 'https://uwaterloo.ca/biology/krishnan', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'bacteriophages')::UUID, TRUE), (pid, (fields->>'microbiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'phage-host interactions'),(pid,'phage therapy'),(pid,'bacteriophage genomics'),(pid,'antibiotic resistance');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Marcus', 'Webb', 'Cheriton School of Computer Science', 'm.webb@uwaterloo.ca', 'https://uwaterloo.ca/cs/webb', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'machine-learning')::UUID, TRUE), (pid, (fields->>'artificial-intelligence')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'reinforcement learning'),(pid,'federated learning'),(pid,'neural architecture search'),(pid,'AI safety');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Jennifer', 'Kowalski', 'Department of Applied Mathematics', 'j.kowalski@uwaterloo.ca', 'https://uwaterloo.ca/amath/kowalski', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'mathematics')::UUID, TRUE), (pid, (fields->>'computational-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'differential equations'),(pid,'mathematical biology'),(pid,'fluid dynamics'),(pid,'numerical methods');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Samuel', 'Osei', 'School of Pharmacy', 's.osei@uwaterloo.ca', 'https://uwaterloo.ca/pharmacy/osei', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'pharmacology')::UUID, TRUE), (pid, (fields->>'drug-discovery')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'drug metabolism'),(pid,'pharmacokinetics'),(pid,'nanomedicine'),(pid,'targeted drug delivery');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Elena', 'Sorokina', 'Department of Psychology', 'e.sorokina@uwaterloo.ca', 'https://uwaterloo.ca/psychology/sorokina', FALSE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'psychology')::UUID, TRUE), (pid, (fields->>'cognitive-science')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'social cognition'),(pid,'decision making'),(pid,'emotion regulation'),(pid,'mental health stigma');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Nathan', 'Park', 'Department of Chemistry', 'n.park@uwaterloo.ca', 'https://uwaterloo.ca/chemistry/park', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'biochemistry')::UUID, TRUE), (pid, (fields->>'structural-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'enzyme catalysis'),(pid,'protein-ligand binding'),(pid,'NMR spectroscopy'),(pid,'metalloenzymes');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Christine', 'Marchetti', 'Department of Statistics & Actuarial Science', 'c.marchetti@uwaterloo.ca', 'https://uwaterloo.ca/statistics/marchetti', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'statistics')::UUID, TRUE), (pid, (fields->>'epidemiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'Bayesian statistics'),(pid,'survival analysis'),(pid,'causal inference'),(pid,'biostatistics');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Ibrahim', 'Al-Farsi', 'School of Public Health', 'i.alfarsi@uwaterloo.ca', 'https://uwaterloo.ca/sphs/alfarsi', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'epidemiology')::UUID, TRUE), (pid, (fields->>'public-health')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'infectious disease surveillance'),(pid,'pandemic preparedness'),(pid,'global health equity'),(pid,'climate and health');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Laura', 'Friesen', 'Department of Biology', 'l.friesen@uwaterloo.ca', 'https://uwaterloo.ca/biology/friesen', TRUE, 'undergrad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'ecology')::UUID, TRUE), (pid, (fields->>'environmental-science')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'wetland ecology'),(pid,'climate change impacts'),(pid,'avian biology'),(pid,'conservation planning');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_waterloo, 'Oscar', 'Diaz', 'Cheriton School of Computer Science', 'o.diaz@uwaterloo.ca', 'https://uwaterloo.ca/cs/diaz', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'bioinformatics')::UUID, TRUE), (pid, (fields->>'genomics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'single-cell RNA sequencing'),(pid,'metagenomics'),(pid,'phylogenomics'),(pid,'genome assembly');

  -- ==========================================================
  -- UNIVERSITY OF TORONTO
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Rachel', 'Hoffman', 'Department of Immunology', 'r.hoffman@utoronto.ca', 'https://immunology.utoronto.ca/hoffman', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'immunology')::UUID, TRUE), (pid, (fields->>'cancer-research')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'CAR-T cell therapy'),(pid,'tumour immunology'),(pid,'NK cell biology'),(pid,'immune checkpoint inhibitors');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Wei', 'Zhang', 'Department of Molecular Genetics', 'w.zhang@utoronto.ca', 'https://moleculargenetics.utoronto.ca/zhang', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'genetics')::UUID, TRUE), (pid, (fields->>'stem-cell-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'stem cell reprogramming'),(pid,'organoid models'),(pid,'gene regulatory networks'),(pid,'chromatin remodelling');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Aisha', 'Kamara', 'Department of Biochemistry', 'a.kamara@utoronto.ca', 'https://biochemistry.utoronto.ca/kamara', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'structural-biology')::UUID, TRUE), (pid, (fields->>'biochemistry')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'cryo-electron microscopy'),(pid,'protein complex assembly'),(pid,'membrane proteins'),(pid,'drug target validation');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Patrick', 'Sullivan', 'Department of Psychology', 'p.sullivan@utoronto.ca', 'https://psychology.utoronto.ca/sullivan', FALSE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'psychology')::UUID, TRUE), (pid, (fields->>'neuroscience')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'developmental psychology'),(pid,'childhood adversity'),(pid,'resilience'),(pid,'longitudinal studies');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Yuki', 'Tanaka', 'Department of Computer Science', 'y.tanaka@utoronto.ca', 'https://cs.toronto.edu/tanaka', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'machine-learning')::UUID, TRUE), (pid, (fields->>'computational-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'generative models'),(pid,'protein structure prediction'),(pid,'drug discovery AI'),(pid,'natural language processing');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Elena', 'Volkov', 'Department of Cell & Systems Biology', 'e.volkov@utoronto.ca', 'https://csb.utoronto.ca/volkov', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'cell-biology')::UUID, TRUE), (pid, (fields->>'developmental-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'cell cycle regulation'),(pid,'mitosis and meiosis'),(pid,'cytoskeletal dynamics'),(pid,'organelle biogenesis');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Carlos', 'Reyes', 'Dalla Lana School of Public Health', 'c.reyes@utoronto.ca', 'https://dlsph.utoronto.ca/reyes', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'epidemiology')::UUID, TRUE), (pid, (fields->>'public-health')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'social determinants of health'),(pid,'health equity'),(pid,'urban health'),(pid,'chronic disease epidemiology');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Diana', 'Schwartz', 'Department of Pharmacology & Toxicology', 'd.schwartz@utoronto.ca', 'https://pharmacology.utoronto.ca/schwartz', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'pharmacology')::UUID, TRUE), (pid, (fields->>'neuroscience')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'neuropharmacology'),(pid,'addiction biology'),(pid,'receptor signalling'),(pid,'psychopharmacology');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Michael', 'Adeyemi', 'Department of Mathematics', 'm.adeyemi@utoronto.ca', 'https://math.utoronto.ca/adeyemi', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'mathematics')::UUID, TRUE), (pid, (fields->>'statistics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'probability theory'),(pid,'stochastic processes'),(pid,'mathematical statistics'),(pid,'random matrices');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Sophia', 'Bergmann', 'Department of Laboratory Medicine & Pathobiology', 's.bergmann@utoronto.ca', 'https://lmp.utoronto.ca/bergmann', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'cancer-research')::UUID, TRUE), (pid, (fields->>'pathology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'cancer biomarkers'),(pid,'liquid biopsy'),(pid,'precision oncology'),(pid,'pancreatic cancer');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'James', 'Okwu', 'Department of Molecular Genetics', 'j.okwu@utoronto.ca', 'https://moleculargenetics.utoronto.ca/okwu', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'molecular-biology')::UUID, TRUE), (pid, (fields->>'genetics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'RNA splicing'),(pid,'non-coding RNA'),(pid,'mRNA translation'),(pid,'CRISPR screens');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_utoronto, 'Lisa', 'Nguyen', 'Department of Physiology', 'l.nguyen@utoronto.ca', 'https://physiology.utoronto.ca/nguyen', FALSE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'physiology')::UUID, TRUE), (pid, (fields->>'cardiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'cardiovascular physiology'),(pid,'vascular biology'),(pid,'blood pressure regulation'),(pid,'endothelial function');

  -- ==========================================================
  -- McMASTER UNIVERSITY
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_mcmaster, 'Nadia', 'Ferreira', 'Department of Biochemistry & Biomedical Sciences', 'n.ferreira@mcmaster.ca', 'https://biochem.mcmaster.ca/ferreira', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'bacteriophages')::UUID, TRUE), (pid, (fields->>'microbiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'phage therapy clinical translation'),(pid,'phage resistance mechanisms'),(pid,'temperate phages'),(pid,'phage engineering');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_mcmaster, 'Andrew', 'Morrison', 'Department of Medicine', 'a.morrison@mcmaster.ca', 'https://fhs.mcmaster.ca/medicine/morrison', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'oncology')::UUID, TRUE), (pid, (fields->>'cancer-research')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'lung cancer biology'),(pid,'targeted therapy resistance'),(pid,'tumour heterogeneity'),(pid,'clinical oncology trials');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_mcmaster, 'Keiko', 'Tanaka', 'Department of Psychology, Neuroscience & Behaviour', 'k.tanaka@mcmaster.ca', 'https://psych.mcmaster.ca/tanaka', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'neuroscience')::UUID, TRUE), (pid, (fields->>'psychology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'cognitive neuroscience'),(pid,'working memory'),(pid,'brain imaging'),(pid,'attention');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_mcmaster, 'Oluwaseun', 'Adebayo', 'Department of Biochemistry & Biomedical Sciences', 'o.adebayo@mcmaster.ca', 'https://biochem.mcmaster.ca/adebayo', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'stem-cell-biology')::UUID, TRUE), (pid, (fields->>'developmental-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'hematopoietic stem cells'),(pid,'bone marrow transplantation'),(pid,'leukemia biology'),(pid,'myeloid differentiation');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_mcmaster, 'Sarah', 'Birkett', 'Department of Mathematics & Statistics', 's.birkett@mcmaster.ca', 'https://math.mcmaster.ca/birkett', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'statistics')::UUID, TRUE), (pid, (fields->>'mathematics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'clinical trial design'),(pid,'Bayesian methods'),(pid,'longitudinal data analysis'),(pid,'missing data');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_mcmaster, 'Hassan', 'Al-Rashid', 'Department of Chemistry & Chemical Biology', 'h.alrashid@mcmaster.ca', 'https://chemistry.mcmaster.ca/alrashid', FALSE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'biochemistry')::UUID, TRUE), (pid, (fields->>'drug-discovery')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'protein biochemistry'),(pid,'fragment-based drug discovery'),(pid,'enzyme inhibitors'),(pid,'antibiotic development');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_mcmaster, 'Monica', 'Gallegos', 'Department of Pathology & Molecular Medicine', 'm.gallegos@mcmaster.ca', 'https://pathology.mcmaster.ca/gallegos', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'cancer-research')::UUID, TRUE), (pid, (fields->>'pathology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'colorectal cancer'),(pid,'cancer stem cells'),(pid,'Wnt signalling'),(pid,'cancer metabolism');

  -- ==========================================================
  -- UNIVERSITY OF WESTERN ONTARIO
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_western, 'Pierre', 'Gagnon', 'Department of Biochemistry', 'p.gagnon@uwo.ca', 'https://www.schulich.uwo.ca/biochem/gagnon', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'molecular-biology')::UUID, TRUE), (pid, (fields->>'biochemistry')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'RNA biology'),(pid,'gene expression regulation'),(pid,'ribosome biogenesis'),(pid,'stress responses');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_western, 'Hannah', 'Schmidt', 'Department of Psychology', 'h.schmidt@uwo.ca', 'https://psychology.uwo.ca/schmidt', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'psychology')::UUID, TRUE), (pid, (fields->>'cognitive-science')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'clinical psychology'),(pid,'depression treatment'),(pid,'cognitive behavioural therapy'),(pid,'mental health outcomes');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_western, 'Kwame', 'Mensah', 'Department of Microbiology & Immunology', 'k.mensah@uwo.ca', 'https://www.schulich.uwo.ca/microbio/mensah', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'immunology')::UUID, TRUE), (pid, (fields->>'virology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'innate immunity'),(pid,'interferon signalling'),(pid,'HIV immunopathology'),(pid,'viral escape mechanisms');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_western, 'Amy', 'Larson', 'Department of Physiology & Pharmacology', 'a.larson@uwo.ca', 'https://www.schulich.uwo.ca/physpharm/larson', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'neuroscience')::UUID, TRUE), (pid, (fields->>'pharmacology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'Parkinson''s disease'),(pid,'dopaminergic circuits'),(pid,'neuroprotection'),(pid,'movement disorders');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_western, 'Raj', 'Iyer', 'Department of Applied Mathematics', 'r.iyer@uwo.ca', 'https://www.math.uwo.ca/iyer', FALSE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'computational-biology')::UUID, TRUE), (pid, (fields->>'mathematics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'mathematical modelling of disease'),(pid,'network analysis'),(pid,'epidemiological models'),(pid,'stochastic dynamics');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_western, 'Stephanie', 'Lavoie', 'Schulich School of Medicine & Dentistry', 's.lavoie@uwo.ca', 'https://www.schulich.uwo.ca/medicine/lavoie', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'cancer-research')::UUID, TRUE), (pid, (fields->>'oncology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'ovarian cancer'),(pid,'cancer immunotherapy'),(pid,'tumour biomarkers'),(pid,'clinical trials');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_western, 'Benjamin', 'Fischer', 'Department of Biology', 'b.fischer@uwo.ca', 'https://www.biology.uwo.ca/fischer', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'evolutionary-biology')::UUID, TRUE), (pid, (fields->>'genetics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'speciation genetics'),(pid,'population genomics'),(pid,'natural selection'),(pid,'Drosophila genetics');

  -- ==========================================================
  -- YORK UNIVERSITY
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_york, 'Claudia', 'Rossi', 'Department of Biology', 'c.rossi@yorku.ca', 'https://science.yorku.ca/biology/rossi', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'cell-biology')::UUID, TRUE), (pid, (fields->>'cancer-research')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'autophagy'),(pid,'mitochondrial dynamics'),(pid,'apoptosis'),(pid,'cancer metabolism');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_york, 'Daniel', 'Kofi', 'Department of Chemistry', 'd.kofi@yorku.ca', 'https://science.yorku.ca/chemistry/kofi', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'organic-chemistry')::UUID, TRUE), (pid, (fields->>'biochemistry')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'total synthesis'),(pid,'reaction mechanism elucidation'),(pid,'natural products'),(pid,'green synthesis');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_york, 'Marta', 'Kowalczyk', 'Department of Psychology', 'm.kowalczyk@yorku.ca', 'https://laps.yorku.ca/psychology/kowalczyk', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'psychology')::UUID, TRUE), (pid, (fields->>'neuroscience')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'social psychology'),(pid,'intergroup relations'),(pid,'implicit bias'),(pid,'prejudice reduction');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_york, 'Victor', 'Adebola', 'Department of Mathematics & Statistics', 'v.adebola@yorku.ca', 'https://mathstats.yorku.ca/adebola', FALSE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'mathematics')::UUID, TRUE), (pid, (fields->>'statistics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'number theory'),(pid,'analytic number theory'),(pid,'cryptography'),(pid,'algebraic structures');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_york, 'Grace', 'Okello', 'School of Kinesiology & Health Science', 'g.okello@yorku.ca', 'https://kinesiology.yorku.ca/okello', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'physiology')::UUID, TRUE), (pid, (fields->>'public-health')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'exercise physiology'),(pid,'physical activity and chronic disease'),(pid,'metabolic health'),(pid,'sport performance');

  -- ==========================================================
  -- TORONTO METROPOLITAN UNIVERSITY
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_tmu, 'Fiona', 'MacDonald', 'Department of Chemistry & Biology', 'f.macdonald@torontomu.ca', 'https://science.torontomu.ca/chemistrybiologycb/macdonald', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'molecular-biology')::UUID, TRUE), (pid, (fields->>'biochemistry')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'protein expression systems'),(pid,'recombinant DNA technology'),(pid,'enzyme engineering'),(pid,'synthetic biology');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_tmu, 'Arnav', 'Bose', 'Department of Computer Science', 'a.bose@torontomu.ca', 'https://cs.torontomu.ca/bose', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'artificial-intelligence')::UUID, TRUE), (pid, (fields->>'bioinformatics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'health informatics'),(pid,'clinical NLP'),(pid,'patient outcome prediction'),(pid,'electronic health records');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_tmu, 'Julia', 'Hernandez', 'Department of Psychology', 'j.hernandez@torontomu.ca', 'https://arts.torontomu.ca/psychology/hernandez', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'psychology')::UUID, TRUE), (pid, (fields->>'cognitive-science')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'forensic psychology'),(pid,'eyewitness memory'),(pid,'criminal decision-making'),(pid,'trauma and PTSD');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_tmu, 'Leo', 'Nakamura', 'Department of Biomedical Physics', 'l.nakamura@torontomu.ca', 'https://science.torontomu.ca/biomedicalphysics/nakamura', FALSE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'biomedical-engineering')::UUID, TRUE), (pid, (fields->>'structural-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'medical imaging'),(pid,'MRI physics'),(pid,'radiation dosimetry'),(pid,'photoacoustic imaging');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_tmu, 'Amira', 'Yousef', 'Department of Chemistry & Biology', 'a.yousef@torontomu.ca', 'https://science.torontomu.ca/chemistrybiologycb/yousef', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'microbiology')::UUID, TRUE), (pid, (fields->>'public-health')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'foodborne pathogens'),(pid,'antimicrobial resistance'),(pid,'microbiome and health'),(pid,'environmental microbiology');

  -- ==========================================================
  -- UNIVERSITY OF GUELPH
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_guelph, 'Brendan', 'Walsh', 'Department of Molecular & Cellular Biology', 'b.walsh@uoguelph.ca', 'https://www.uoguelph.ca/mcb/walsh', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'bacteriophages')::UUID, TRUE), (pid, (fields->>'microbiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'phage-bacteria coevolution'),(pid,'phage genomics'),(pid,'lysogeny regulation'),(pid,'CRISPR-Cas phage defence');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_guelph, 'Sandra', 'Oliveira', 'Department of Biomedical Sciences', 's.oliveira@uoguelph.ca', 'https://www.uoguelph.ca/biomedical/oliveira', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'immunology')::UUID, TRUE), (pid, (fields->>'microbiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'mucosal immunology'),(pid,'gut microbiome'),(pid,'host-pathogen interactions'),(pid,'inflammatory bowel disease');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_guelph, 'Derek', 'Hammond', 'Department of Human Health & Nutritional Sciences', 'd.hammond@uoguelph.ca', 'https://www.uoguelph.ca/hhns/hammond', FALSE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'public-health')::UUID, TRUE), (pid, (fields->>'epidemiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'dietary behaviour'),(pid,'food labelling policy'),(pid,'nutrition epidemiology'),(pid,'adolescent health');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_guelph, 'Leila', 'Karimi', 'Department of Mathematics & Statistics', 'l.karimi@uoguelph.ca', 'https://www.uoguelph.ca/mathstat/karimi', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'statistics')::UUID, TRUE), (pid, (fields->>'bioinformatics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'statistical genomics'),(pid,'mixed models'),(pid,'high-dimensional data'),(pid,'machine learning for biology');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_guelph, 'Tom', 'Robertson', 'Ontario Veterinary College', 't.robertson@uoguelph.ca', 'https://www.ovc.uoguelph.ca/robertson', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'virology')::UUID, TRUE), (pid, (fields->>'immunology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'zoonotic viruses'),(pid,'veterinary vaccines'),(pid,'coronavirus biology'),(pid,'wildlife disease surveillance');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_guelph, 'Mei', 'Liu', 'Department of Molecular & Cellular Biology', 'm.liu@uoguelph.ca', 'https://www.uoguelph.ca/mcb/liu', TRUE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'molecular-biology')::UUID, TRUE), (pid, (fields->>'genetics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'epigenetics'),(pid,'DNA methylation'),(pid,'histone modifications'),(pid,'transcription factors');

  -- ==========================================================
  -- WILFRID LAURIER UNIVERSITY
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_laurier, 'Paul', 'Sinclair', 'Department of Biology', 'p.sinclair@wlu.ca', 'https://www.wlu.ca/programs/science/biology/sinclair.html', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'ecology')::UUID, TRUE), (pid, (fields->>'environmental-science')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'aquatic ecology'),(pid,'freshwater biodiversity'),(pid,'pollution biology'),(pid,'amphibian conservation');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_laurier, 'Nina', 'Beaumont', 'Department of Psychology', 'n.beaumont@wlu.ca', 'https://www.wlu.ca/programs/arts/psychology/beaumont.html', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'psychology')::UUID, TRUE), (pid, (fields->>'neuroscience')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'positive psychology'),(pid,'well-being interventions'),(pid,'mindfulness'),(pid,'gratitude research');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_laurier, 'Ravi', 'Sundaram', 'Department of Mathematics', 'r.sundaram@wlu.ca', 'https://www.wlu.ca/programs/science/mathematics/sundaram.html', FALSE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'mathematics')::UUID, TRUE), (pid, (fields->>'statistics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'applied mathematics'),(pid,'optimization'),(pid,'operations research'),(pid,'financial mathematics');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_laurier, 'Claire', 'Fontaine', 'Department of Health Sciences', 'c.fontaine@wlu.ca', 'https://www.wlu.ca/programs/science/health-sciences/fontaine.html', TRUE, 'undergrad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'public-health')::UUID, TRUE), (pid, (fields->>'epidemiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'community health promotion'),(pid,'health literacy'),(pid,'rural health disparities'),(pid,'chronic disease prevention');

  -- ==========================================================
  -- UNIVERSITY OF OTTAWA
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ottawa, 'Marc', 'Belanger', 'Department of Biochemistry, Microbiology & Immunology', 'm.belanger@uottawa.ca', 'https://research.uottawa.ca/people/belanger-marc', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'virology')::UUID, TRUE), (pid, (fields->>'molecular-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'RNA virus replication'),(pid,'antiviral drug targets'),(pid,'flaviviruses'),(pid,'viral protein structure');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ottawa, 'Yasmine', 'Benali', 'School of Epidemiology & Public Health', 'y.benali@uottawa.ca', 'https://research.uottawa.ca/people/benali-yasmine', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'epidemiology')::UUID, TRUE), (pid, (fields->>'public-health')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'cancer epidemiology'),(pid,'population-based studies'),(pid,'registry data analysis'),(pid,'screening programmes');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ottawa, 'Sven', 'Eriksson', 'Department of Cellular & Molecular Medicine', 's.eriksson@uottawa.ca', 'https://research.uottawa.ca/people/eriksson-sven', FALSE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'cancer-research')::UUID, TRUE), (pid, (fields->>'cell-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'brain tumours'),(pid,'glioblastoma biology'),(pid,'tumour-stroma interactions'),(pid,'blood-brain barrier');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ottawa, 'Patricia', 'Nguyen', 'Ottawa Hospital Research Institute', 'p.nguyen@uottawa.ca', 'https://research.uottawa.ca/people/nguyen-patricia', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'immunology')::UUID, TRUE), (pid, (fields->>'genetics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'innate immune memory'),(pid,'epigenetic regulation of immunity'),(pid,'trained immunity'),(pid,'macrophage biology');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ottawa, 'Jean-Paul', 'Tremblay', 'Department of Mathematics & Statistics', 'jp.tremblay@uottawa.ca', 'https://research.uottawa.ca/people/tremblay-jeanpaul', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'mathematics')::UUID, TRUE), (pid, (fields->>'computational-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'mathematical biology'),(pid,'dynamical systems'),(pid,'reaction-diffusion equations'),(pid,'pattern formation');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ottawa, 'Zara', 'Hussain', 'Department of Biology', 'z.hussain@uottawa.ca', 'https://research.uottawa.ca/people/hussain-zara', TRUE, 'undergrad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'neuroscience')::UUID, TRUE), (pid, (fields->>'molecular-biology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'neurogenesis'),(pid,'adult brain plasticity'),(pid,'memory and learning circuits'),(pid,'optogenetics');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ottawa, 'Alain', 'Dupont', 'Department of Chemistry & Biomolecular Sciences', 'a.dupont@uottawa.ca', 'https://research.uottawa.ca/people/dupont-alain', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'biochemistry')::UUID, TRUE), (pid, (fields->>'drug-discovery')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'mass spectrometry'),(pid,'metabolomics'),(pid,'lipid biochemistry'),(pid,'biomarker discovery');

  -- ==========================================================
  -- ONTARIO TECH UNIVERSITY
  -- ==========================================================

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ontario, 'Ingrid', 'Johansson', 'Faculty of Science', 'i.johansson@ontariotechu.ca', 'https://science.ontariotechu.ca/johansson', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'bioinformatics')::UUID, TRUE), (pid, (fields->>'genomics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'comparative genomics'),(pid,'long-read sequencing'),(pid,'genome annotation'),(pid,'transposable elements');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ontario, 'George', 'Osei-Bonsu', 'Faculty of Health Sciences', 'g.oseibonsu@ontariotechu.ca', 'https://healthsciences.ontariotechu.ca/oseibonsu', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'public-health')::UUID, TRUE), (pid, (fields->>'epidemiology')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'immigrant health'),(pid,'social determinants'),(pid,'racialized health disparities'),(pid,'community-based participatory research');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ontario, 'Tatiana', 'Volkov', 'Faculty of Engineering & Applied Science', 't.volkov@ontariotechu.ca', 'https://engineering.ontariotechu.ca/volkov', FALSE, 'grad')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'biomedical-engineering')::UUID, TRUE), (pid, (fields->>'machine-learning')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'wearable biosensors'),(pid,'signal processing'),(pid,'AI-driven diagnostics'),(pid,'point-of-care devices');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ontario, 'Aaron', 'Mbeki', 'Faculty of Science', 'a.mbeki@ontariotechu.ca', 'https://science.ontariotechu.ca/mbeki', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'microbiology')::UUID, TRUE), (pid, (fields->>'environmental-science')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'environmental metagenomics'),(pid,'soil microbiome'),(pid,'bioremediation'),(pid,'industrial fermentation');

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students, student_level)
  VALUES (uid_ontario, 'Celine', 'Bouchard', 'Faculty of Social Science & Humanities', 'c.bouchard@ontariotechu.ca', 'https://socialscience.ontariotechu.ca/bouchard', TRUE, 'both')
  RETURNING id INTO pid;
  INSERT INTO professor_research_fields VALUES (pid, (fields->>'psychology')::UUID, TRUE), (pid, (fields->>'bioethics')::UUID, FALSE);
  INSERT INTO research_interests (professor_id, interest) VALUES (pid,'health psychology'),(pid,'chronic illness adjustment'),(pid,'ethics of AI in healthcare'),(pid,'patient communication');

  -- Update professor counts
  UPDATE universities u
  SET professor_count = (
    SELECT COUNT(*) FROM professors p WHERE p.university_id = u.id
  );

END $$;
