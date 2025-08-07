abs(X, Abs) :-
    X >= 0,
    Abs = X.
abs(X, Abs) :-
    X < 0,
    Abs is -X.

