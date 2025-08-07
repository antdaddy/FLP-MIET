% default
zip([], [], []).

% recurs uniin 1th elem
zip([X|Xs], [Y|Ys], [[X,Y]|Zipped]) :-
    zip(Xs, Ys, Zipped).
