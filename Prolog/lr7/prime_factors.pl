% main
prime_factors(1, []) :- !.  %base sluch 1 not deliteli
prime_factors(N, Factors) :-
    N > 1,
    prime_factors(N, 2, [], Factors).

% recurs
prime_factors(1, _, Acc, Acc) :- !.
prime_factors(N, P, Acc, Factors) :-
    P * P =< N,  % deliteli do N
    (   N mod P =:= 0
    ->  count_factor(N, P, 0, Count, NewN),
        append(Acc, [factor(P, Count)], NewAcc),
        prime_factors(NewN, P, NewAcc, Factors)
    ;   NextP is P + 1,
        prime_factors(N, NextP, Acc, Factors)
    ).
prime_factors(N, _, Acc, Factors) :-
    N > 1,
    append(Acc, [factor(N, 1)], Factors).

count_factor(N, P, Count, TotalCount, NewN) :-
    (   N mod P =:= 0
    ->  NewCount is Count + 1,
        NewNum is N div P,
        count_factor(NewNum, P, NewCount, TotalCount, NewN)
    ;   TotalCount = Count,
        NewN = N
    ).
is_prime(2) :- !.
is_prime(3) :- !.
is_prime(P) :-
    P > 3,
    P mod 2 =\= 0,
    \+ has_factor(P, 3).

has_factor(N, F) :-
    F * F =< N,
    (   N mod F =:= 0
    ;   NewF is F + 2,
        has_factor(N, NewF)
    ).
