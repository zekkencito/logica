tipo(pc1,pc).
tipo(pc2,pc).
tipo(pc3,pc).
tipo(pc4,pc).
tipo(pc5,pc).
tipo(pc6,pc).
tipo(pc7,pc).
tipo(s1,servidor).

pertenencia(pc1, r1).
pertenencia(pc2, r1).
pertenencia(pc3, r1).
pertenencia(pc4, r1).
pertenencia(pc5, r2).
pertenencia(pc6, r2).
pertenencia(pc7, r2).
pertenencia(s1, r2).

info(r1, estrella, 1000).
info(r2, bus, 100).

conexion(r1, r2).
conexion(r2, r1).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%PC que pertenecen a topología estrella
topologiaEstrella(PC) :-
    pertenencia(PC, Red),
    info(Red, estrella, _).

%?- topologiaEstrella(PC).
%PC = pc1 ;
%PC = pc2 ;
%PC = pc3 ;
%PC = pc4 ;
%false.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Dispositivo pertenece a red
miembro(Dispositivo, Red) :-
    pertenencia(Dispositivo, Red).

%?- miembro(pc2,r1).
%true .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Enviar a ping entre dispositivos
ping(X, Y) :-
    pertenencia(X, RedA),
    pertenencia(Y, RedA),
    X \= Y.

ping(X, Y) :-
    pertenencia(X, RedA),
    pertenencia(Y, RedB),
    RedA \= RedB,
    (conexion(RedA, RedB); conexion(RedB, RedA)).

%ping(s1,pc2).
%true .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%tipo de topología
tipoTopologia(Dispositivo, Tipo) :-
    pertenencia(Dispositivo, Red),
    info(Red, Tipo, _).

%?- tipoTopologia(pc5,Tipo).
%Tipo = bus.

%?- tipoTopologia(pc6,bus).
%true.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Tiempo de descarga
tiempoDescarga(Dispositivo, TamanioArchivo, Tiempo) :-
    pertenencia(Dispositivo, Red),
    info(Red, _, Velocidad),
    Tiempo is TamanioArchivo / Velocidad.

%?- tiempoDescarga(pc1,10000,Tiempo).
%Tiempo = 10.

%?- tiempoDescarga(pc5,10000,Tiempo).
%Tiempo = 100.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Comprar tiempo de descarga entre dos dispositivos
compararTiempoDescarga(Dispositivo1, Dispositivo2, TamanioArchivo) :-
    tiempoDescarga(Dispositivo1, TamanioArchivo, Tiempo1),
    tiempoDescarga(Dispositivo2, TamanioArchivo, Tiempo2),
    (   Tiempo1 < Tiempo2 -> format('~w tiene menor tiempo de descarga~n', [Dispositivo1])
    ;   Tiempo1 =:= Tiempo2 -> format('~w tiene igual tiempo de descarga~n', [Dispositivo1])
    ;   format('~w tiene mayor tiempo de descarga~n', [Dispositivo1])
    ).