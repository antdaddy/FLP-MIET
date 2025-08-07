contains_duplicates(List) :-
    append(_, [X | Tail], List),
    member(X, Tail).

:- begin_tests(contains_duplicates).

test(duplicates_present) :-
    contains_duplicates([a, b, a, b, c, c, a]).

test(no_duplicates, fail) :-
    contains_duplicates([a, b, c]).

test(empty_list, fail) :-
    contains_duplicates([]).

test(single_element_list, fail) :-
    contains_duplicates([a]).

test(two_same_elements) :-
    contains_duplicates([x, x]).

:- end_tests(contains_duplicates).
