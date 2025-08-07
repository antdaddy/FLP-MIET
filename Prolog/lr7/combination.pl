combination(_, 0, []).
combination([H|T], K, [H|Comb]) :-
    K > 0,
    K1 is K - 1,
    combination(T, K1, Comb).
combination([_|T], K, Comb) :-
    K > 0,
    combination(T, K, Comb).
%combination([1,2,3], 2, C)
%combination([1,2,3], 3, C)
%combination([1,2,3], 1, C)
%combination([1,2,3], 0, C)
