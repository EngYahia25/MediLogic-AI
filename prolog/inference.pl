% =============================================================================
%  EXPERT SYSTEM FOR DISEASE DIAGNOSIS
%  Inference Layer
%  File: inference.pl
% =============================================================================

% =============================================================================
% MAIN DIAGNOSIS PREDICATE
%   diagnose(Results) - Returns all matching diseases with details
% =============================================================================

diagnose(Results) :-
    findall(
        disease_result(Disease, Matched, Score, Explanation, Treatment, Severity),
        (
            disease(Disease, Matched),
            confidence(Disease, Score),
            explanation(Disease, Explanation),
            treatment(Disease, Treatment),
            severity(Disease, Severity)
        ),
        AllResults
    ),
    sort(AllResults, Sorted),
    % Sort by confidence score (highest first)
    predsort([Order, disease_result(_,_,S1,_,_,_), disease_result(_,_,S2,_,_,_)]>>(
        (S1 > S2 -> Order = (<) ; S1 < S2 -> Order = (>) ; Order = (=))
    ), Sorted, Results).

% =============================================================================
% UTILITY PREDICATES
% =============================================================================

% Get all unique symptoms across all diseases
all_known_symptoms(Symptoms) :-
    findall(S, (required_symptoms(_, List), member(S, List)), AllDup),
    sort(AllDup, Symptoms).
