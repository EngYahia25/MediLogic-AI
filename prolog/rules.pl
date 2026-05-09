% =============================================================================
%  EXPERT SYSTEM FOR DISEASE DIAGNOSIS
%  Rules Layer
%  File: rules.pl
% =============================================================================

% Check if a specific symptom is active
has_symptom(S) :- symptom(S).

% Combine two Certainty Factors (MYCIN Style)
combine_cf(CF1, CF2, Result) :-
    CF1 >= 0, CF2 >= 0,
    Result is CF1 + CF2 - (CF1 * CF2).

% Base case for foldl if list is empty
combine_cf_list([], 0.0).
combine_cf_list([H|T], Final) :-
    combine_cf_list(T, RestCF),
    combine_cf(H, RestCF, Final).

% Find active symptoms for a disease and their weights
disease_active_symptoms_cf(Disease, ActiveSymptoms, CFs) :-
    findall([Sym, CF], (symptom_weight(Disease, Sym, CF), has_symptom(Sym)), Pairs),
    findall(S, member([S, _], Pairs), ActiveSymptoms),
    findall(C, member([_, C], Pairs), CFs).

% Calculate final confidence for a disease
confidence(Disease, Score) :-
    disease_active_symptoms_cf(Disease, _ActiveSymptoms, CFs),
    combine_cf_list(CFs, FinalCF),
    Score is round(FinalCF * 100).

% Determine if the disease matches at all (Confidence > 0)
disease_match(Disease, Matched) :-
    disease_active_symptoms_cf(Disease, Matched, CFs),
    length(Matched, L),
    L > 0,
    combine_cf_list(CFs, FinalCF),
    FinalCF > 0.15.  % Set a threshold of 15% confidence to even consider it

% Evaluate red flags for immediate triage
check_triage(Alerts) :-
    findall(Message, (red_flag(Sym, Message), has_symptom(Sym)), Alerts).
