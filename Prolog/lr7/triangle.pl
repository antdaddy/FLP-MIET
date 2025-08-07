% for 1 equal 1 - base
triangle(1, 1).

% recurs for N
triangle(N, NthTriangle) :-
    N > 1,
    PrevN is N - 1,
    triangle(PrevN, PrevSum), % summ for N-1
    NthTriangle is N + PrevSum. % summ (N-1)+N
