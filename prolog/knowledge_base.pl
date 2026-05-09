% =============================================================================
%  EXPERT SYSTEM FOR DISEASE DIAGNOSIS
%  Knowledge Base Layer
%  File: knowledge_base.pl
% =============================================================================

:- dynamic symptom/1.            % Symptoms are asserted dynamically by the Python layer

% --- Disease Taxonomy ---
disease_category(flu, infectious).
disease_category(cold, infectious).
disease_category(covid19, infectious).
disease_category(malaria, infectious).
disease_category(diabetes, endocrine).
disease_category(hypertension, cardiovascular).
disease_category(migraine, neurological).
disease_category(food_poisoning, gastrointestinal).
disease_category(allergy, immunological).
disease_category(asthma, respiratory).
disease_category(pneumonia, infectious_respiratory).
disease_category(dengue, infectious).
disease_category(uti, urological).
disease_category(gastroenteritis, gastrointestinal).
disease_category(anxiety, psychiatric).

% --- Symptom Weights (Disease, Symptom, CF) ---
% CF represents Certainty Factor: how strongly does this symptom indicate this disease? (0.0 to 1.0)

% Flu
symptom_weight(flu, fever, 0.7).
symptom_weight(flu, cough, 0.5).
symptom_weight(flu, headache, 0.4).
symptom_weight(flu, fatigue, 0.6).
symptom_weight(flu, body_ache, 0.8).
symptom_weight(flu, sore_throat, 0.4).

% Cold
symptom_weight(cold, runny_nose, 0.8).
symptom_weight(cold, sore_throat, 0.6).
symptom_weight(cold, sneezing, 0.7).
symptom_weight(cold, mild_fever, 0.3).
symptom_weight(cold, cough, 0.4).
symptom_weight(cold, congestion, 0.7).

% COVID-19
symptom_weight(covid19, fever, 0.6).
symptom_weight(covid19, dry_cough, 0.7).
symptom_weight(covid19, fatigue, 0.5).
symptom_weight(covid19, loss_of_taste, 0.9).
symptom_weight(covid19, loss_of_smell, 0.9).
symptom_weight(covid19, shortness_of_breath, 0.8).
symptom_weight(covid19, headache, 0.3).
symptom_weight(covid19, body_ache, 0.4).

% Malaria
symptom_weight(malaria, high_fever, 0.8).
symptom_weight(malaria, chills, 0.9).
symptom_weight(malaria, sweating, 0.7).
symptom_weight(malaria, vomiting, 0.4).
symptom_weight(malaria, headache, 0.3).
symptom_weight(malaria, muscle_pain, 0.5).
symptom_weight(malaria, fatigue, 0.4).

% Diabetes
symptom_weight(diabetes, frequent_urination, 0.8).
symptom_weight(diabetes, excessive_thirst, 0.9).
symptom_weight(diabetes, blurred_vision, 0.6).
symptom_weight(diabetes, fatigue, 0.4).
symptom_weight(diabetes, slow_healing, 0.7).
symptom_weight(diabetes, weight_loss, 0.5).
symptom_weight(diabetes, numbness, 0.6).

% Hypertension
symptom_weight(hypertension, severe_headache, 0.7).
symptom_weight(hypertension, dizziness, 0.6).
symptom_weight(hypertension, chest_pain, 0.5).
symptom_weight(hypertension, blurred_vision, 0.4).
symptom_weight(hypertension, nausea, 0.3).
symptom_weight(hypertension, shortness_of_breath, 0.5).
symptom_weight(hypertension, nosebleed, 0.8).

% Migraine
symptom_weight(migraine, severe_headache, 0.8).
symptom_weight(migraine, nausea, 0.5).
symptom_weight(migraine, vomiting, 0.4).
symptom_weight(migraine, light_sensitivity, 0.9).
symptom_weight(migraine, sound_sensitivity, 0.9).
symptom_weight(migraine, visual_disturbances, 0.8).

% Food Poisoning
symptom_weight(food_poisoning, nausea, 0.6).
symptom_weight(food_poisoning, vomiting, 0.8).
symptom_weight(food_poisoning, diarrhea, 0.9).
symptom_weight(food_poisoning, stomach_cramps, 0.7).
symptom_weight(food_poisoning, fever, 0.3).
symptom_weight(food_poisoning, weakness, 0.4).

% Allergy
symptom_weight(allergy, sneezing, 0.7).
symptom_weight(allergy, runny_nose, 0.6).
symptom_weight(allergy, itchy_eyes, 0.9).
symptom_weight(allergy, skin_rash, 0.8).
symptom_weight(allergy, swelling, 0.8).
symptom_weight(allergy, hives, 0.9).
symptom_weight(allergy, watery_eyes, 0.7).

% Asthma
symptom_weight(asthma, wheezing, 0.9).
symptom_weight(asthma, shortness_of_breath, 0.8).
symptom_weight(asthma, chest_tightness, 0.8).
symptom_weight(asthma, chronic_cough, 0.6).
symptom_weight(asthma, difficulty_breathing, 0.9).

% Pneumonia
symptom_weight(pneumonia, high_fever, 0.7).
symptom_weight(pneumonia, chest_pain, 0.8).
symptom_weight(pneumonia, productive_cough, 0.9).
symptom_weight(pneumonia, shortness_of_breath, 0.7).
symptom_weight(pneumonia, fatigue, 0.5).
symptom_weight(pneumonia, chills, 0.6).
symptom_weight(pneumonia, sweating, 0.4).

% Dengue Fever
symptom_weight(dengue, high_fever, 0.8).
symptom_weight(dengue, severe_headache, 0.7).
symptom_weight(dengue, eye_pain, 0.9).
symptom_weight(dengue, joint_pain, 0.9).
symptom_weight(dengue, muscle_pain, 0.8).
symptom_weight(dengue, skin_rash, 0.6).
symptom_weight(dengue, nausea, 0.4).

% UTI
symptom_weight(uti, frequent_urination, 0.7).
symptom_weight(uti, painful_urination, 0.9).
symptom_weight(uti, burning_sensation, 0.9).
symptom_weight(uti, lower_back_pain, 0.5).
symptom_weight(uti, cloudy_urine, 0.8).
symptom_weight(uti, fever, 0.4).

% Gastroenteritis
symptom_weight(gastroenteritis, diarrhea, 0.8).
symptom_weight(gastroenteritis, vomiting, 0.7).
symptom_weight(gastroenteritis, nausea, 0.6).
symptom_weight(gastroenteritis, stomach_cramps, 0.8).
symptom_weight(gastroenteritis, mild_fever, 0.4).
symptom_weight(gastroenteritis, weakness, 0.5).
symptom_weight(gastroenteritis, dehydration, 0.7).

% Anxiety
symptom_weight(anxiety, excessive_worry, 0.9).
symptom_weight(anxiety, restlessness, 0.8).
symptom_weight(anxiety, rapid_heartbeat, 0.7).
symptom_weight(anxiety, sweating, 0.5).
symptom_weight(anxiety, trembling, 0.7).
symptom_weight(anxiety, fatigue, 0.4).
symptom_weight(anxiety, difficulty_concentrating, 0.8).

% =============================================================================
% RED FLAG / EMERGENCY SYMPTOMS
% =============================================================================
red_flag(chest_pain, 'Possible Myocardial Infarction or severe respiratory issue. Seek Emergency Care immediately!').
red_flag(shortness_of_breath, 'Severe breathing difficulties detected. Seek immediate medical attention.').
red_flag(high_fever, 'Dangerously high fever detected. Monitor closely and seek medical help if unresponsive to medication.').

% =============================================================================
% EXPLANATION RULES
% =============================================================================
explanation(flu, 'Influenza (Flu) is caused by influenza viruses. The combination of fever, cough, and body aches strongly indicates a viral infection of the respiratory tract.').
explanation(cold, 'The Common Cold is a mild viral infection primarily affecting the nose and throat. Symptoms like runny nose, sneezing, and sore throat without high fever suggest a rhinovirus infection rather than flu.').
explanation(covid19, 'COVID-19 is caused by SARS-CoV-2. Loss of taste/smell combined with fever and dry cough are hallmark symptoms.').
explanation(malaria, 'Malaria is caused by Plasmodium parasites transmitted via mosquito bites. Cyclical high fever, chills, and sweating are classic indicators.').
explanation(diabetes, 'Type 2 Diabetes involves insulin resistance causing elevated blood sugar. Frequent urination and excessive thirst result from the body\'s inability to properly regulate glucose levels.').
explanation(hypertension, 'Hypertension (High Blood Pressure) occurs when arterial blood pressure is persistently elevated.').
explanation(migraine, 'Migraine is a neurological disorder causing intense, often one-sided headaches. Sensitivity to light and sound distinguishes it from regular headaches.').
explanation(food_poisoning, 'Food Poisoning results from consuming contaminated food or water. The combination of sudden nausea, vomiting, and diarrhea after eating suggests contamination.').
explanation(allergy, 'Allergic reactions occur when the immune system overreacts to a harmless substance. Sneezing, itchy eyes, and skin reactions suggest exposure to allergens.').
explanation(asthma, 'Asthma is a chronic respiratory condition causing airway inflammation and narrowing. Wheezing and breathing difficulty are caused by bronchospasm.').
explanation(pneumonia, 'Pneumonia is a lung infection causing inflammation of the air sacs. High fever with productive cough and chest pain indicate the lungs are filling with fluid.').
explanation(dengue, 'Dengue Fever is a mosquito-borne viral infection. The hallmark "breakbone fever" (severe joint/muscle pain) strongly suggests dengue.').
explanation(uti, 'Urinary Tract Infection occurs when bacteria enter the urinary tract. Painful, frequent urination with burning sensation are classic symptoms.').
explanation(gastroenteritis, 'Gastroenteritis (Stomach Flu) inflames the gastrointestinal tract. Combination of diarrhea, vomiting, and stomach cramps is typical.').
explanation(anxiety, 'Anxiety Disorder involves excessive, persistent worry that interferes with daily activities.').

% =============================================================================
% TREATMENT RECOMMENDATIONS
% =============================================================================
treatment(flu, ['Rest and stay hydrated', 'Take over-the-counter fever reducers', 'Use antiviral medications if prescribed']).
treatment(cold, ['Rest and drink warm fluids', 'Use saline nasal rinses', 'Take decongestants if needed']).
treatment(covid19, ['Isolate immediately and notify contacts', 'Monitor oxygen levels', 'Seek medical attention if breathing worsens']).
treatment(malaria, ['Seek medical attention URGENTLY', 'Take prescribed antimalarial medications', 'Rest and stay hydrated']).
treatment(diabetes, ['Consult an endocrinologist immediately', 'Monitor blood glucose levels', 'Follow a low-sugar, balanced diet']).
treatment(hypertension, ['See a cardiologist for blood pressure monitoring', 'Reduce sodium intake', 'Take prescribed antihypertensive medications']).
treatment(migraine, ['Rest in a quiet, dark room', 'Take prescribed triptans or pain relievers', 'Identify and avoid personal triggers']).
treatment(food_poisoning, ['Stay hydrated with water and electrolytes', 'Avoid solid food until vomiting stops', 'Seek medical help if symptoms last >48 hours']).
treatment(allergy, ['Identify and avoid allergen triggers', 'Take antihistamines', 'Use prescribed corticosteroids for severe reactions']).
treatment(asthma, ['Use prescribed bronchodilator', 'Take controller medications daily as prescribed', 'Seek emergency care if breathing becomes severely difficult']).
treatment(pneumonia, ['Seek medical attention IMMEDIATELY', 'Take prescribed antibiotics or antivirals', 'Rest and drink plenty of fluids']).
treatment(dengue, ['Seek medical attention immediately', 'Rest and drink fluids to prevent dehydration', 'Monitor platelet count regularly']).
treatment(uti, ['See a doctor for antibiotics prescription', 'Drink 8+ glasses of water daily', 'Take cranberry supplements as a preventive measure']).
treatment(gastroenteritis, ['Stay hydrated with Oral Rehydration Solution', 'Gradually reintroduce bland foods (BRAT diet)', 'Seek medical help if symptoms persist >3 days']).
treatment(anxiety, ['Consult a psychiatrist or psychologist', 'Practice deep breathing and mindfulness techniques', 'Consider Cognitive Behavioral Therapy (CBT)']).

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
