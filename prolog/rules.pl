% =============================================================================
%  EXPERT SYSTEM FOR DISEASE DIAGNOSIS
%  Rules Layer
%  File: rules.pl
% =============================================================================

% =============================================================================
% HELPER PREDICATES
% =============================================================================

% Find which symptoms from a required list are currently present
find_matched([], []).
find_matched([H|T], [H|Rest]) :-
    symptom(H), !,
    find_matched(T, Rest).
find_matched([_|T], Rest) :-
    find_matched(T, Rest).

% Check if a specific symptom is active
has_symptom(S) :- symptom(S).

% =============================================================================
% CONFIDENCE SCORING
% =============================================================================

confidence(Disease, Score) :-
    required_symptoms(Disease, Required),
    find_matched(Required, Matched),
    length(Required, Total),
    length(Matched, MatchCount),
    (Total > 0 -> Score is round((MatchCount / Total) * 100) ; Score is 0).

% Get symptoms for a specific disease
disease_symptoms(Disease, Symptoms) :-
    required_symptoms(Disease, Symptoms).

% Check if current symptoms match disease at all
partial_match(Disease, MatchCount, TotalCount, Score) :-
    required_symptoms(Disease, Required),
    find_matched(Required, Matched),
    length(Matched, MatchCount),
    length(Required, TotalCount),
    (TotalCount > 0 -> Score is round((MatchCount / TotalCount) * 100) ; Score is 0).
