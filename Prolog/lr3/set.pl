%  pustoe mnozh
empty_set([]).

member_set(X, [X|_]).
member_set(X, [_|T]) :- member_set(X, T).
% add elem
add_set(X, Set, Set) :- member_set(X, Set), !.
add_set(X, Set, [X|Set]).
% delete elem
remove_set(_, [], []).
remove_set(X, [X|T], T) :- !.
remove_set(X, [H|T], [H|NewT]) :- remove_set(X, T, NewT).
% ob’ed  elem
union_set([], Set, Set).
union_set([H|T], Set, Result) :-
    add_set(H, Set, Temp),
    union_set(T, Temp, Result).
% peresech elem
intersection_set([], _, []).
intersection_set([H|T], Set, [H|Result]) :-
    member_set(H, Set),
    intersection_set(T, Set, Result), !.
intersection_set([_|T], Set, Result) :-
    intersection_set(T, Set, Result).

% raznost mnv
difference_set([], _, []).
difference_set([H|T], Set, Result) :-
    member_set(H, Set), !,
    difference_set(T, Set, Result).
difference_set([H|T], Set, [H|Result]) :-
    difference_set(T, Set, Result).
