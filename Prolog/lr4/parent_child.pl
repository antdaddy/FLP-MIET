% N+1 proc: 1 parent/1 child
start(N) :-
    create_children(N, Children),
    start_parent(Children).

% children list
create_children(0, []) :- !.
create_children(N, [child(N)|Children]) :-
    N > 0,
    N1 is N - 1,
    create_children(N1, Children).

% parent
start_parent(Children) :-
    length(Children, NumChildren),
    format("Roditel' zapushen s ~d det'mi~n", [NumChildren]),
    send_messages(Children, 0).

% messages to childs
send_messages([], _) :- !.
send_messages([Child|Children], I) :-
    send_to_child(I, Child),
    NextI is I + 1,
    send_messages(Children, NextI).

% message to1 child
send_to_child(I, child(Pid)) :-
    format("Poslano soobshhenie rebenku ~d: Msg=~d~n", [Pid, I]),
    (I =:= 0 -> format("Rebenok ~d poluchil soobshhenie stop i ostanavlivaetsja~n", [Pid]);
     I =:= 1 -> format("Rebenok ~d poluchil soobshhenie die i padaet s oshibkoj~n", [Pid]);
     format("Rebenok ~d poluchil soobshhenie ~d i prodolzhaet rabotu~n", [Pid, I])).

stop :-
    format("Roditel' ostanovlen~n").
