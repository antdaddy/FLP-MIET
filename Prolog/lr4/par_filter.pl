:- use_module(library(thread)).
:- use_module(library(lists)).

par_filter(F, List, Options, Result) :-
    option(sublist_size(N), Options, 1),
    option(threads(Threads), Options, unlimited),
    option(timeout(T), Options, 10000000),
    split_list(List, N, Sublists),
    length(Sublists, TotalTasks),
    effective_threads(Threads, TotalTasks, UsedThreads),
    run_parallel(F, Sublists, UsedThreads, T, FilteredParts),
    flatten(FilteredParts, Result).

split_list([], _, []).
split_list(List, N, [Sublist | Rest]) :-
    length(Sublist, N),
    append(Sublist, Remaining, List),
    split_list(Remaining, N, Rest).
split_list(List, _, [List]) :- List \= [].

effective_threads(unlimited, Tasks, Tasks) :- !.
effective_threads(Threads, Tasks, UsedThreads) :- UsedThreads is min(Threads, Tasks).

run_parallel(F, Sublists, Threads, Timeout, FilteredParts) :-
    message_queue_create(Queue),
    length(Sublists, NumSublists),
    effective_threads(Threads, NumSublists, UsedThreads),
    launch_threads(F, Queue, Sublists, UsedThreads, ThreadIDs),
    collect_results(ThreadIDs, Queue, Timeout, FilteredParts),
    message_queue_destroy(Queue).

launch_threads(F, Queue, Sublists, Threads, ThreadIDs) :-
    length(Sublists, NumSublists),
    effective_threads(Threads, NumSublists, UsedThreads),
    launch_threads_helper(F, Queue, Sublists, UsedThreads, ThreadIDs).

launch_threads_helper(_, _, [], _, []).
launch_threads_helper(F, Queue, [Sublist | Rest], Threads, [ThreadID | RestIDs]) :-
    thread_create(process_sublist(F, Queue, Sublist), ThreadID, []),
    NewThreads is Threads - 1,
    launch_threads_helper(F, Queue, Rest, NewThreads, RestIDs).

process_sublist(F, Queue, Sublist) :-
    include(F, Sublist, Filtered),
    thread_send_message(Queue, result(Filtered)).

collect_results([], _, _, []).
collect_results([ThreadID | Rest], Queue, Timeout, [Result | RestResults]) :-
    ( thread_get_message(Queue, result(Result), [timeout(Timeout)]) -> true ; Result = [] ),
    thread_join(ThreadID, _),
    collect_results(Rest, Queue, Timeout, RestResults).
filter(X) :- X > 5.
