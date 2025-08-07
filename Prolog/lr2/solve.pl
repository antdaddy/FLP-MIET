solve(Fun, A, B, Eps, Root) :-
    Delta is B - A,
    Mid is (A + B) / 2,
    ( Delta < Eps ->
         Root is Mid
    ;
         call(Fun, Mid, FMid),
         call(Fun, A, FA),
         sign(FA, SignA),
         sign(FMid, SignMid),
         ( SignA =:= SignMid ->
              solve(Fun, Mid, B, Eps, Root)
         ;
              solve(Fun, A, Mid, Eps, Root)
         )
    ).

sign(X, 1) :- X >= 0, !. %opred znaka
sign(_, -1).

f(X, Res) :- Res is X * X - 2. % f(x)-x^2-2
