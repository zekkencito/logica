padre(joss, isis).
padre(joss, pil_i).
padre(joss, focal).
padre(joss, citran).
padre(joss, telcomp).
padre(joss, cal).

padre(focal, coke).
padre(telcomp, logo).
padre(telcomp, mumps).
padre(cal, superBasic).

padre(stringcomp, mumps).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%¿Quién es el padre del padre de COKE?
abuelo(X, Y) :- padre(X, Z), 
    padre(Z, Y).
%?- abuelo(X, coke).
%X = joss.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%¿Es Logo hermano de MUMPS?
hermano(X, Y) :- padre(Z, X), 
    padre(Z, Y), 
    X \= Y.
%?- hermano(logo, mumps).
%true.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%   

%¿Es JOSS el padre del padre de SuperBasic?
%?- abuelo(joss, superBasic).
%true.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Lenguaje tio y sobrino
tio(X, Y) :- padre(Z, Y), 
    hermano(X, Z).
%?- tio(citran, superBasic).
%true.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

anioSalida(joss, 1964).
anioSalida(focal, 1964).
anioSalida(telcomp, 1965).
anioSalida(cal, 1967).
anioSalida(stringcomp, 1967).
anioSalida(citran, 1957).
anioSalida(pil_i, 1964).
anioSalida(isis, 1995).
anioSalida(coke, 1969).
anioSalida(logo, 1967).
anioSalida(mumps, 1966).
anioSalida(superBasic, 1984).

% Años desde que salio un lenguaje
antiguedad(X, Y) :- anioSalida(X, Z), 
    Y is 2025 - Z.
%?- antiguedad(mumps, Y).
%Y = 59.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Lenguajes modernos
moderno(X) :- anioSalida(X, Y), 
    Y >= 1975.
%?- moderno(mumps).
%false.
%?- moderno(isis).
%true.