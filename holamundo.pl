valioso(oro).
valioso(plata).
le_gusta(juan, maria).
tiene(juan,libro).
tiene(maria,libro).
%DIAGRAMA
progenitor(clara,jose).
progenitor(tomas,jose).
progenitor(tomas,isabel).
progenitor(jose,ana).
progenitor(jose,patricia).
progenitor(patricia, jaime).

%progenitor(Z, jaime), progenitor(Y,ana),progenitor(Y, Z).
% Es Ana tia de Jaime.
%progenitor(Z, jaime), progenitor(Y,ana),progenitor(Y, Z).
% Es Ana tia de Isabel.
%progenitor(Z, isabel), progenitor(Y,ana),progenitor(Y, Z).

progenitor(jose,ana).
progenitor(jose,patricia).
progenitor(patricia,jaime).
mujer(clara).

abuela(X,Y):- progenitor(Z,Y), progenitor(X,Z), mujer(X).