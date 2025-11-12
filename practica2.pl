
superfamilia(hominoidea).
familia(hominidae).
familia(hylobatidae).
subfamilia(homininae).
subfamilia(ponginae).
tribu(hominini).
tribu(gorillini).
genero(homo).
genero(pan).
genero(gorilla).
genero(pongo).
genero(hylobates).
especie(human).
especie(bonobo).
especie(chimpanzee).
especie(gorila).
especie(orangutan).
especie(gibbon).

% Relaciones
% SUPERFAMILIA 
antepasado(hominoidea, hominidae).
antepasado(hominoidea, hylobatidae).

% FAMILIA 
antepasado(hominidae, homininae).
antepasado(hominidae, ponginae).

% SUBFAMILIA 
antepasado(homininae, hominini).
antepasado(homininae, gorillini).

% TRIBU
antepasado(hominini, homo).
antepasado(hominini, pan).
antepasado(gorillini, gorilla).
antepasado(ponginae, pongo).
antepasado(hylobatidae, hylobates).

% ESPECIES
antepasado(homo, human).
antepasado(pan, bonobo).
antepasado(pan, chimpanzee).
antepasado(gorilla, gorila).
antepasado(pongo, orangutan).
antepasado(hylobates, gibbon).


% descendiente 
descendiente(X,Y) :- antepasado(Y,X).
descendiente(X,Y) :- antepasado(Y,Z), descendiente(X,Z).

% hermano 
hermano(X,Y) :-
    antepasado(Z,X),
    antepasado(Z,Y),
    X \= Y.

% ancestro_comun 
ancestro_comun(X,Y,A) :-
    descendiente(X,A),
    descendiente(Y,A),
    \+ ( descendiente(X,B), descendiente(Y,B), descendiente(B,A) ).

% misma_subfamilia 
misma_subfamilia(X,Y) :-
    descendiente(X,Sub),
    descendiente(Y,Sub),
    subfamilia(Sub),
    X \= Y.

% generos_misma_subfamilia 
generos_misma_subfamilia(X,Y) :-
    genero(X),
    genero(Y),
    descendiente(X,Sub),
    descendiente(Y,Sub),
    subfamilia(Sub),
    X \= Y.

% misma_familia
misma_familia(X,Y) :-
    descendiente(X,F),
    descendiente(Y,F),
    familia(F),
    X \= Y, !.

% pertenece_superfamilia
pertenece_superfamilia(X,Y) :-
    descendiente(X,Y),
    superfamilia(Y).

% ruta_taxonomica 
ruta_taxonomica(X,Y,X) :- descendiente(X,Y).
ruta_taxonomica(X,Y,Z) :- 
    descendiente(X,Y),
    descendiente(X,Z),
    descendiente(Z,Y).



%ES EL GORILA DESCENDIENTE DE HOMINI?
%descendiente(gorilla,hominini).
/*܀false.
*/

%ES EL HOMO HERMANO DEL GORILA?
%hermano(homo,gorilla).
/*
false.
*/

%SON EL HOMO Y EL GORILA DE LA MISMA SUBFAMILIA?
%misma_subfamilia(homo, gorilla).
/*
true.
*/

%TIENE HOMININI LA MISMA FAMILIA QUE PONGO?
%misma_familia(hominini, pongo).
/*
true.
*/

%QUIENES SON LOS DESCENDIENTES DIRECTOS DE UNA TRIBU?
%antepasado(hominini, X).
/*
X = homo ;
X = pan.
*/

%CUAL ES LA SUPERFAMILIA A LA QUE PERTENECE HYLOBATES?
%pertenece_superfamilia(hylobates, X).
/*
X = hominoidea ;
*/

%QUE GENEROS COMPARTEN LA MISMA SUBFAMILIA CON PAN?
%generos_misma_subfamilia(X, pan).
/*
X = homo ;
X = gorilla ;
*/

%CUAL ES EL ANCESTRO COMUN MAS CERCANO ENTRE HOMO Y GORILA?
%ancestro_comun(homo, gorilla, A).
/*
A = homininae ;
*/

%ES EL ORANGUTAN DE hominidae?
%descendiente(orangutan, hominidae).
/*
true ;
*/

%CUALES SON TODAS LAS ESPECIES QUE PERTENECEN A LA FAMILIA HOMINIDAE?
%genero(X), descendiente(X, hominidae).
/*
X = homo ;
X = pan ;
X = gorilla ;
X = pongo ;
*/

%QUE GENEROS SON HERMANOS TAXONOMICOS DE HOMO?
%genero(X), hermano(X, homo).
/*
X = pan ;
*/

%COMPARTEN HOMO Y HYLOBATES LA MISMA FAMILIA?
%misma_familia(homo, hylobates).
/*
false.
*/


%CUALES SON LOS DESCENDIENTES DIRECTOS DE LA SUBFAMILIA HOMININAE?
%antepasado(homininae, X).
/*
X = hominini ;
X = gorillini.
*/

%QUE GENEROS ESTAN BAJO LA FAMILIA HOMINIDAE?
%genero(X), descendiente(X, hominidae).
/*
X = homo ;
X = pan ;
X = gorilla ;
X = pongo ;
*/

%CUAL ES LA RUTA TAXONOMICA COMPLETA DESDE HOMO HASTA LA SUPERFAMILIA?
%ruta_taxonomica(homo, hominoidea, X).
/*
X = homo ;
X = hominini ;
X = hominidae ;
X = homininae ;
*/
