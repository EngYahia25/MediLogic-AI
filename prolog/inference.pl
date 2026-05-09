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
            all_diseases(All),
            member(Disease, All),
            disease_match(Disease, Matched),
            confidence(Disease, Score),
            explanation(Disease, BaseExplanation),
            generate_xai(Disease, Matched, BaseExplanation, Explanation),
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

% Generate eXplainable AI (XAI) text
generate_xai(_Disease, Matched, BaseExplanation, FinalExplanation) :-
    length(Matched, Count),
    atomic_list_concat(Matched, ', ', MatchedStr),
    atomic_list_concat(['Based on the presence of ', Count, ' key symptoms (', MatchedStr, '), the certainty factor reasoning implies this diagnosis. ', BaseExplanation], FinalExplanation).

% =============================================================================
% UTILITY PREDICATES
% =============================================================================

% Get all unique symptoms across all diseases
all_known_symptoms(Symptoms) :-
    findall(S, symptom_weight(_, S, _), AllDup),
    sort(AllDup, Symptoms).
