
% Определение операторов сравнения

% 1. Оператор унификации (=)
test_unification :-
    write('Testing = (unification):'), nl,
    (X = 1+2, write('  X = 1+2: X = '), write(X), nl),
    (3 = 1+2 -> write('  3 = 1+2: true') ; write('  3 = 1+2: false'), nl),
    (2+1 = 1+2 -> write('  2+1 = 1+2: true') ; write('  2+1 = 1+2: false'), nl),
    nl.

% 2. Оператор идентичности (==)
test_identity :-
    write('Testing == (identity):'), nl,
    (X == 1+2 -> write('  X == 1+2: true') ; write('  X == 1+2: false'), nl),
    (3 == 1+2 -> write('  3 == 1+2: true') ; write('  3 == 1+2: false'), nl),
    (2+1 == 1+2 -> write('  2+1 == 1+2: true') ; write('  2+1 == 1+2: false'), nl),
    nl.

% 3. Оператор арифметического равенства (=:=)
test_arithmetic_equality :-
    write('Testing =:= (arithmetic equality):'), nl,
    (X =:= 1+2 -> write('  X =:= 1+2: true') ; write('  X =:= 1+2: false'), nl),
    (3 =:= 1+2 -> write('  3 =:= 1+2: true') ; write('  3 =:= 1+2: false'), nl),
    (2+1 =:= 1+2 -> write('  2+1 =:= 1+2: true') ; write('  2+1 =:= 1+2: false'), nl),
    nl.

% Определение операторов сравнения

% 1. Оператор унификации (=)
test_unification :-
    write('Testing = (unification):'), nl,
    (X = 1+2, write('  X = 1+2: X = '), write(X), nl),
    (3 = 1+2 -> write('  3 = 1+2: true') ; write('  3 = 1+2: false'), nl),
    (2+1 = 1+2 -> write('  2+1 = 1+2: true') ; write('  2+1 = 1+2: false'), nl),
    nl.

% 2. Оператор идентичности (==)
test_identity :-
    write('Testing == (identity):'), nl,
    (X == 1+2 -> write('  X == 1+2: true') ; write('  X == 1+2: false'), nl),
    (3 == 1+2 -> write('  3 == 1+2: true') ; write('  3 == 1+2: false'), nl),
    (2+1 == 1+2 -> write('  2+1 == 1+2: true') ; write('  2+1 == 1+2: false'), nl),
    nl.

% 3. Оператор арифметического равенства (=:=)
test_arithmetic_equality :-
    write('Testing =:= (arithmetic equality):'), nl,
    (X =:= 1+2 -> write('  X =:= 1+2: true') ; write('  X =:= 1+2: false'), nl),
    (3 =:= 1+2 -> write('  3 =:= 1+2: true') ; write('  3 =:= 1+2: false'), nl),
    (2+1 =:= 1+2 -> write('  2+1 =:= 1+2: true') ; write('  2+1 =:= 1+2: false'), nl),
    nl.

% 4. Оператор вычисления (is)
test_evaluation :-
    write('Testing is (evaluation):'), nl,
    (X is 1+2, write('  X is 1+2: X = '), write(X), nl),
    (3 is 1+2 -> write('  3 is 1+2: true') ; write('  3 is 1+2: false'), nl),
    (2+1 is 1+2 -> write('  2+1 is 1+2: true') ; write('  2+1 is 1+2: false'), nl),
    nl.

% Главный предикат для запуска всех тестов
run_all_tests :-
    test_unification,
    test_identity,
    test_arithmetic_equality,
    test_evaluation.

% Точка входа при загрузке файла
:- initialization(run_all_tests).
