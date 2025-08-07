from_to(N, M) :-
    N > M,
    nl.

from_to(N, M) :-
    N =< M,
    write(N),
    write(' '),
    N1 is N + 1,
    from_to(N1, M).
