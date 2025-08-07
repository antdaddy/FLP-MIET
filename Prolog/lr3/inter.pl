% is elem in mnozh
member_set(X, [X|_]).
member_set(X, [_|T]) :- member_set(X, T).
% add
add_set(X, Set, Set) :- member_set(X, Set), !.
add_set(X, Set, [X|Set]).
% union
union_set([], S, S) :- !.
union_set([H|T], S, U) :-
    union_set(T, S, U1),
    add_set(H, U1, U).
% peresech
intersection_set([], _, []) :- !.
intersection_set([H|T1], S, [H|T2]) :-
    member_set(H, S), !,
    intersection_set(T1, S, T2).
intersection_set([_|T], S, S1) :-
    intersection_set(T, S, S1).
% razn
difference_set([], _, []) :- !.
difference_set([H|T], S, S1) :-
    member_set(H, S), !,
    difference_set(T, S, S1).
difference_set([H|T1], S, [H|T2]) :-
    difference_set(T1, S, T2).
