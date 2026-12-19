square :-
    write('Side: '), read(S),
    A is S * S, P is 4 * S,
    write('Area: '), write(A), nl,
    write('Perimeter: '), write(P), nl.

rectangle :-
    write('Width: '), read(W),
    write('Height: '), read(H),
    A is W * H, P is 2 * (W + H),
    write('Area: '), write(A), nl,
    write('Perimeter: '), write(P), nl.

triangle :-
    write('Base: '), read(B),
    write('Height: '), read(H),
    write('Side a: '), read(A),
    write('Side b: '), read(B1),
    write('Side c: '), read(C),
    Area is 0.5 * B * H, P is A + B1 + C,
    write('Area: '), write(Area), nl,
    write('Perimeter: '), write(P), nl.

user(admin, 1234).

login :- login(3).

login(0) :-
    write('Sorry, you exceeded the maximum number of attempts, try again later.'), nl, !.
login(N) :-
    write('Username: '), read(U),
    write('Password: '), read(P),
    (   user(U, P) ->
        write('Login Successful'), nl
    ;   write('Login Unsuccessful'), nl,
        N1 is N - 1,
        login(N1)
    ).
