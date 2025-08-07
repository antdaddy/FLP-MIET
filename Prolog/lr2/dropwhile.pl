dropwhile(_, [], []) :- !.

dropwhile(Pred, [X|Y], Rest) :-
    call(Pred, X),
    !,
    dropwhile(Pred, Y, Rest).

dropwhile(_, List, List).

fun2(X):-X<10.
