nu(X, Y) :-
    X = Y,
    !,         %if X = Y, cut
    fail.      %if = Y,fail
nu(_, _).     % if X != Y end
