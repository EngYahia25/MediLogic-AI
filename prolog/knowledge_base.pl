% =============================================================================
%  EXPERT SYSTEM FOR DISEASE DIAGNOSIS
%  Knowledge Base Layer
%  File: knowledge_base.pl
% =============================================================================

:- dynamic symptom/1.            % Symptoms are asserted dynamically by the Python layer
:- discontiguous disease/2.      % Clauses are interleaved with required_symptoms/2
:- discontiguous required_symptoms/2.

% --- Influenza (Flu) ---
disease(flu, Matched) :-
    required_symptoms(flu, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(flu, [fever, cough, headache, fatigue, body_ache, sore_throat]).

% --- Common Cold ---
disease(cold, Matched) :-
    required_symptoms(cold, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(cold, [runny_nose, sore_throat, sneezing, mild_fever, cough, congestion]).

% --- COVID-19 ---
disease(covid19, Matched) :-
    required_symptoms(covid19, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(covid19, [fever, dry_cough, fatigue, loss_of_taste, loss_of_smell, shortness_of_breath, headache, body_ache]).

% --- Malaria ---
disease(malaria, Matched) :-
    required_symptoms(malaria, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(malaria, [high_fever, chills, sweating, vomiting, headache, muscle_pain, fatigue]).

% --- Diabetes (Type 2) ---
disease(diabetes, Matched) :-
    required_symptoms(diabetes, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(diabetes, [frequent_urination, excessive_thirst, blurred_vision, fatigue, slow_healing, weight_loss, numbness]).

% --- Hypertension (High Blood Pressure) ---
disease(hypertension, Matched) :-
    required_symptoms(hypertension, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 2.
required_symptoms(hypertension, [severe_headache, dizziness, chest_pain, blurred_vision, nausea, shortness_of_breath, nosebleed]).

% --- Migraine ---
disease(migraine, Matched) :-
    required_symptoms(migraine, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 2.
required_symptoms(migraine, [severe_headache, nausea, vomiting, light_sensitivity, sound_sensitivity, visual_disturbances]).

% --- Food Poisoning ---
disease(food_poisoning, Matched) :-
    required_symptoms(food_poisoning, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(food_poisoning, [nausea, vomiting, diarrhea, stomach_cramps, fever, weakness]).

% --- Allergy ---
disease(allergy, Matched) :-
    required_symptoms(allergy, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(allergy, [sneezing, runny_nose, itchy_eyes, skin_rash, swelling, hives, watery_eyes]).

% --- Asthma ---
disease(asthma, Matched) :-
    required_symptoms(asthma, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 2.
required_symptoms(asthma, [wheezing, shortness_of_breath, chest_tightness, chronic_cough, difficulty_breathing]).

% --- Pneumonia ---
disease(pneumonia, Matched) :-
    required_symptoms(pneumonia, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(pneumonia, [high_fever, chest_pain, productive_cough, shortness_of_breath, fatigue, chills, sweating]).

% --- Dengue Fever ---
disease(dengue, Matched) :-
    required_symptoms(dengue, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(dengue, [high_fever, severe_headache, eye_pain, joint_pain, muscle_pain, skin_rash, nausea]).

% --- Urinary Tract Infection (UTI) ---
disease(uti, Matched) :-
    required_symptoms(uti, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 2.
required_symptoms(uti, [frequent_urination, painful_urination, burning_sensation, lower_back_pain, cloudy_urine, fever]).

% --- Gastroenteritis ---
disease(gastroenteritis, Matched) :-
    required_symptoms(gastroenteritis, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(gastroenteritis, [diarrhea, vomiting, nausea, stomach_cramps, mild_fever, weakness, dehydration]).

% --- Anxiety Disorder ---
disease(anxiety, Matched) :-
    required_symptoms(anxiety, Required),
    find_matched(Required, Matched),
    length(Matched, N), N >= 3.
required_symptoms(anxiety, [excessive_worry, restlessness, rapid_heartbeat, sweating, trembling, fatigue, difficulty_concentrating]).


% =============================================================================
% EXPLANATION RULES
% =============================================================================
explanation(flu, 'Influenza (Flu) is caused by influenza viruses. The combination of fever, cough, and body aches strongly indicates a viral infection of the respiratory tract. The rapid onset of symptoms with muscle pain is characteristic of flu.').
explanation(cold, 'The Common Cold is a mild viral infection primarily affecting the nose and throat. Symptoms like runny nose, sneezing, and sore throat without high fever suggest a rhinovirus infection rather than flu.').
explanation(covid19, 'COVID-19 is caused by SARS-CoV-2. Loss of taste/smell combined with fever and dry cough are hallmark symptoms. The presence of multiple respiratory symptoms warrants testing and isolation.').
explanation(malaria, 'Malaria is caused by Plasmodium parasites transmitted via mosquito bites. Cyclical high fever, chills, and sweating are classic indicators. Geographic exposure to tropical regions increases risk.').
explanation(diabetes, 'Type 2 Diabetes involves insulin resistance causing elevated blood sugar. Frequent urination, excessive thirst, and unexplained fatigue result from the body\'s inability to properly regulate glucose levels.').
explanation(hypertension, 'Hypertension (High Blood Pressure) occurs when arterial blood pressure is persistently elevated. Severe headaches, dizziness, and chest pain can indicate dangerously high pressure requiring immediate attention.').
explanation(migraine, 'Migraine is a neurological disorder causing intense, often one-sided headaches. Sensitivity to light and sound, along with nausea, distinguishes it from regular headaches. Triggers vary per individual.').
explanation(food_poisoning, 'Food Poisoning results from consuming contaminated food or water. The combination of sudden nausea, vomiting, and diarrhea after eating suggests bacterial or viral contamination (e.g., Salmonella, E. coli).').
explanation(allergy, 'Allergic reactions occur when the immune system overreacts to a harmless substance. Sneezing, itchy eyes, and skin reactions suggest exposure to allergens like pollen, dust, or food.').
explanation(asthma, 'Asthma is a chronic respiratory condition causing airway inflammation and narrowing. Wheezing and breathing difficulty are caused by bronchospasm and excess mucus production in the airways.').
explanation(pneumonia, 'Pneumonia is a lung infection causing inflammation of the air sacs. High fever with productive cough and chest pain indicate the lungs are filling with fluid, impairing oxygen exchange.').
explanation(dengue, 'Dengue Fever is a mosquito-borne viral infection. The hallmark "breakbone fever" (severe joint/muscle pain) combined with high fever and rash following mosquito exposure strongly suggests dengue.').
explanation(uti, 'Urinary Tract Infection occurs when bacteria enter the urinary tract. Painful, frequent urination with burning sensation are classic symptoms, more common in women due to anatomical differences.').
explanation(gastroenteritis, 'Gastroenteritis (Stomach Flu) inflames the gastrointestinal tract. Combination of diarrhea, vomiting, and stomach cramps typically results from viral infection (norovirus) or bacterial contamination.').
explanation(anxiety, 'Anxiety Disorder involves excessive, persistent worry that interferes with daily activities. Physical symptoms like rapid heartbeat, sweating, and restlessness occur due to the body\'s prolonged stress response.').

% =============================================================================
% TREATMENT RECOMMENDATIONS
% =============================================================================
treatment(flu, ['Rest and stay hydrated', 'Take over-the-counter fever reducers (e.g., Ibuprofen)', 'Use antiviral medications if prescribed', 'Avoid contact with others to prevent spread', 'Consider annual flu vaccination']).
treatment(cold, ['Rest and drink warm fluids', 'Use saline nasal rinses', 'Take decongestants if needed', 'Gargle with warm salt water for sore throat', 'Vitamin C and Zinc supplements may help']).
treatment(covid19, ['Isolate immediately and notify contacts', 'Monitor oxygen levels with a pulse oximeter', 'Rest and stay hydrated', 'Seek medical attention if breathing worsens', 'Follow local health authority guidelines']).
treatment(malaria, ['Seek medical attention URGENTLY', 'Take prescribed antimalarial medications (e.g., Chloroquine)', 'Rest and stay hydrated', 'Use insect repellent and bed nets to prevent reinfection', 'Complete the full course of treatment']).
treatment(diabetes, ['Consult an endocrinologist immediately', 'Monitor blood glucose levels regularly', 'Follow a low-sugar, balanced diet', 'Exercise regularly (30 min daily)', 'Take prescribed medications (Metformin or insulin as directed)']).
treatment(hypertension, ['See a cardiologist for blood pressure monitoring', 'Reduce sodium (salt) intake', 'Exercise regularly and maintain healthy weight', 'Limit alcohol and quit smoking', 'Take prescribed antihypertensive medications']).
treatment(migraine, ['Rest in a quiet, dark room', 'Apply cold/warm compress to head', 'Take prescribed triptans or pain relievers', 'Identify and avoid personal triggers', 'Consider preventive medications for frequent migraines']).
treatment(food_poisoning, ['Stay hydrated with water and electrolytes (ORS)', 'Avoid solid food until vomiting stops', 'Take antiemetics if vomiting is severe', 'Seek medical help if symptoms last >48 hours', 'Avoid dairy and greasy foods during recovery']).
treatment(allergy, ['Identify and avoid allergen triggers', 'Take antihistamines (e.g., Cetirizine, Loratadine)', 'Use prescribed corticosteroids for severe reactions', 'Carry epinephrine auto-injector if at risk of anaphylaxis', 'Consider allergy testing and immunotherapy']).
treatment(asthma, ['Use prescribed bronchodilator (rescue inhaler)', 'Identify and avoid asthma triggers', 'Take controller medications daily as prescribed', 'Monitor peak flow readings', 'Seek emergency care if breathing becomes severely difficult']).
treatment(pneumonia, ['Seek medical attention IMMEDIATELY', 'Take prescribed antibiotics or antivirals', 'Rest and drink plenty of fluids', 'Use fever reducers for comfort', 'Hospitalization may be required for severe cases']).
treatment(dengue, ['Seek medical attention immediately', 'Rest and drink fluids to prevent dehydration', 'Take paracetamol for fever (AVOID aspirin/ibuprofen)', 'Monitor platelet count regularly', 'Report severe symptoms (bleeding, severe pain) immediately']).
treatment(uti, ['See a doctor for antibiotics prescription', 'Drink 8+ glasses of water daily', 'Urinate frequently and do not hold urine', 'Avoid caffeine, alcohol, and spicy foods', 'Take cranberry supplements as a preventive measure']).
treatment(gastroenteritis, ['Stay hydrated with Oral Rehydration Solution (ORS)', 'Rest and avoid solid foods initially', 'Gradually reintroduce bland foods (BRAT diet)', 'Wash hands thoroughly to prevent spread', 'Seek medical help if symptoms persist >3 days']).
treatment(anxiety, ['Consult a psychiatrist or psychologist', 'Practice deep breathing and mindfulness techniques', 'Regular exercise helps reduce anxiety symptoms', 'Consider Cognitive Behavioral Therapy (CBT)', 'Medications (SSRIs, benzodiazepines) may be prescribed']).

% =============================================================================
% SEVERITY LEVELS
% =============================================================================
severity(flu, moderate).
severity(cold, mild).
severity(covid19, high).
severity(malaria, critical).
severity(diabetes, high).
severity(hypertension, high).
severity(migraine, moderate).
severity(food_poisoning, moderate).
severity(allergy, moderate).
severity(asthma, high).
severity(pneumonia, critical).
severity(dengue, critical).
severity(uti, moderate).
severity(gastroenteritis, moderate).
severity(anxiety, moderate).

all_diseases([flu, cold, covid19, malaria, diabetes, hypertension,
              migraine, food_poisoning, allergy, asthma, pneumonia,
              dengue, uti, gastroenteritis, anxiety]).
