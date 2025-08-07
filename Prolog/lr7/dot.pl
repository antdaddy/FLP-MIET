% base 0
dot([], [], 0).

% recurs
dot([X|Xs], [Y|Ys], DotProduct) :-
    dot(Xs, Ys, PartialSum),
    DotProduct is X * Y + PartialSum.
