% Suma
suma(X, Y, R) :- R is X + Y.
% suma(5, 3, R). 
% R = 8.

% Resta
resta(X, Y, R) :- R is X - Y.
% resta(5,3,R). 
% R = 6

% Multiplicación
multiplicacion(X, Y, R) :- R is X * Y.
% multiplicacion(5,3,R). 
% R = 15

% División real
division(X, Y, R) :- R is X / Y.
% division(5,3,R). 
% R = 1.6666666666666667.

% División entera
division_entera(X, Y, R) :- R is X div Y.
% division_entera(5,3,R). 
% R = 1

% Módulo
modulo(X, Y, R) :- R is X mod Y.
% modulo(5,3,R). 
% R = 2

% Potencia
potencia(X, Y, R) :- R is X ^ Y.
% potencia(5,3,R). 
% R = 125

% Negación
negacion(X, R) :- R is -X.
% negacion(5,R). 
% R = -5

% Valor absoluto
valorAbsoluto(X, R) :- R is abs(X).
% valorAbsoluto(-3,R). 
% R = 3

% Arco Coseno
arcoCoseno(X, R) :- R is acos(X).
% arcoCoseno(0.5,R). 
% R = 1.0471975511965979.

% Arco Seno
arcoSeno(X, R) :- R is asin(X).
% arcoSeno(0.5,R). 
% R = 0.5235987755982989.

% Arco Tangente
arcoTangente(X, R) :- R is atan(X).
% arcoTangente(0.5,R). 
% R = 0.4636476090008061.

% Coseno
coseno(X, R) :- R is cos(X).
% coseno(0,R). 
% R = 1

% Exponencial
exponencial(X, R) :- R is exp(X).
% exponencial(1,R). 
% R = 2.718281828459045.

% Logaritmo natural
logNatural(X, R) :- R is ln(X).
% logNatural(e,R). 
% R = 1

% Log base 2
logBase2(X, R) :- R is log(X).
% logBase2(8,R). 
% R = 2.0794415416798357.

% Seno
seno(X, R) :- R is sin(X).
% seno(30,R). 
% R = 0

% Raíz cuadrada
raiz(X, R) :- R is sqrt(X).
% raiz(49,R). 
% R = 7

% Tangente
tangente(X, R) :- R is tan(X).
% tangente(0,R). 
% R = 0

% Redondeo
redondeo(X, R) :- R is round(X).
% redondeo(5.6,R).
% R = 6

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Menor que 
menor(X,Y):- X<Y.
% menor(5,3).
% false.

% Mayor que
mayor(X,Y):- X>Y.
% mayor(5,3).
% true.

% Menor igual 
menorIgual(X,Y):- X=<Y.
% menorIgual(8,8).
% true.

% Mayor igual 
mayorIgual(X,Y):- X>=Y.
% mayorIgual(8,8).
% true.

% Igual
igual(X, Y) :- X = Y.
% igual(8,8). 
% true

% Diferente
diferente(X, Y) :- X \= Y.
% diferente(7,9). 
% true

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Igual
igualExp(X, Y) :- X == Y.
% igualExp(5+3,5+3). 
% true

% Diferente
diferenteExp(X, Y) :- X \== Y.
% diferenteExp(5+3,3+5). 
% true

% Menor
menorExp(X, Y) :- X @< Y.
% menorExp(a,b). 
% true

% Mayor
mayorExp(X, Y) :- X @> Y.
% mayorExp(d,b). 
% true

% Menor Igual
menorIgualExp(X, Y) :- X @=< Y.
% menorIgualExp(a,a). 
% true

% Mayor Igual
mayorIgualExp(X, Y) :- X @>= Y.
% mayorIgualExp(c,b). 
% true

