sum_pos_squares([X|Y], Res) :-
    integer(X),
    X < 0,
    Res1 is abs(X) * abs(X),
    sum_pos_squares(Y, Res2),
    Res is Res1 + Res2.
sum_pos_squares([_|Y], Res) :-
    sum_pos_squares(Y, Res).
sum_pos_squares([], 0).
