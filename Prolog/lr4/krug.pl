% zapusk ring
ring(N, M) :-
    create_processes(N, Processes),
    start_rounds(1, M, 0, Processes).

% create proc
create_processes(0, []) :- !.
create_processes(N, [N|Processes]) :-
    N > 0,
    N1 is N - 1,
    create_processes(N1, Processes).

% peredach
start_rounds(CurrentRound, M, Count, Processes) :-
    CurrentRound =< M,
    format("=== Krug ~w ===~n", [CurrentRound]),
    emulate_processes(Processes, Count, CurrentRound, M),
    NextRound is CurrentRound + 1,
    NextCount is Count + 1,
    start_rounds(NextRound, M, NextCount, Processes).

start_rounds(CurrentRound, M, _, _) :-
    CurrentRound > M,
    format("Vse ~w krugov peredachi zaversheny.~n", [M]).

emulate_processes([PID|Rest], Count, CurrentRound, M) :-
    format("<~w> Poluchil Count=~w~n", [PID, Count]),
    (CurrentRound =:= M ->
        format("Process <~w> zavershilsya~n", [PID])
    ; true),
    emulate_processes(Rest, Count, CurrentRound, M).

emulate_processes([], _, _, _).
