% Area del circulo
areaCirculo(Radio, Area) :- Area is pi * Radio ** 2.

% compararArea(10,12,R).
% R = mayor.
compararArea(Radio, Limite, R) :-
    areaCirculo(Radio, Area),
    (   Area > Limite ->  R = 'mayor';   
    Area =:= Limite ->  R = 'igual';   
    R = 'menor'
    ).

% Perimetro de un cuadrado
perimetroCuadrado(Lado, Perimetro) :- Perimetro is 4 * Lado.

% compararPerimetro(5,22,R).
% R = mayor.
compararPerimetro(Lado, Limite, R) :-
    perimetroCuadrado(Lado, Perimetro),
    (   Perimetro > Limite ->  R = 'mayor';   
    Perimetro =:= Limite ->  R = 'igual';   
    R = 'menor'
    ).

% Numero positivo, negativo o cero
% compararNumero(-3,R).
% R = negativo.
compararNumero(Num, R) :-
    (   Num > 0 -> R = 'positivo';
    Num < 0 -> R = 'negativo';
    R = 'cero'
    ).

% Raiz cuadrada y comparacion con un valor
% compararRaizCuadrada(16,4,R).
% R = igual.
compararRaizCuadrada(X, Limite, R) :-
    Raiz is sqrt(X),
    (   Raiz > Limite -> R = 'mayor';
    Raiz =:= Limite -> R = 'igual';
    R = 'menor'
    ).

% Calcular el área de un triángulo y verificar si es mayor que 50
% compararAreaTriangulo(10,12,R).
% R = mayor.
compararAreaTriangulo(Base, Altura, R) :-
    Area is (Base * Altura) / 2,
    (   Area > 50 -> R = 'mayor';
    Area =:= 50 -> R = 'igual';
    R = 'menor'
    ).

% Verificar si el número es par o impar
% compararParImpar(4,R).
% R = par.
compararParImpar(Num, R) :-
    (   0 is Num mod 2 -> R = 'par';
    R = 'impar'
    ).

% Comparar el logaritmo natural
% compararLogNatural(10,2,R).
% R = mayor.
compararLogNatural(X, Limite, R) :-
    Log is log(X),
    (   Log > Limite -> R = 'mayor';
    Log =:= Limite -> R = 'igual';
    R = 'menor'
    ).

% Calcular la potencia y verificar si supera 100
% compararPotencia(5,3,R).
% R = mayor.
compararPotencia(Base, Exponente, R) :-
    Potencia is Base ** Exponente,
    (   Potencia > 100 -> R = 'mayor';
    Potencia =:= 100 -> R = 'igual';
    R = 'menor'
    ).


