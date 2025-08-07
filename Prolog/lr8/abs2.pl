abs2(X, Abs) :-
    X >= 0, !,
    Abs = X.
abs2(X, Abs) :-
    Abs is -X.
