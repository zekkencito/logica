jefe(markZuckerberg, sherylSandberg).
jefe(sherylSandberg, davidWehner).
jefe(sherylSandberg, timothyCampos).
jefe(sherylSandberg, mikeSchroepfer).
jefe(sherylSandberg, elliotSchrage).
jefe(sherylSandberg, loriGoler).
jefe(elliotSchrage, rebeccaVanDyck).
jefe(elliotSchrage, heatherFreeland).

% QUIÉN ES JEFE DE REBECCA?
% jefe(X, rebeccaVanDyck).
% X = elliotSchrage.

% ES JEFE MARK DEL JEFE DE REBECCA?
% jefe(markZuckerberg, Y), jefe(Y, rebeccaVanDyck).
% false.

% ES LORI JEFE DE ALGUIEN
% jefe(loriGoler, X).
% false.

% MOSTRAR EMPLEADOS DEL JEFE DE heatherFreeland
% jefe(X, heatherFreeland), jefe(X, Y).
% X = elliotSchrage,
% Y = rebeccaVanDyck ;
% X = elliotSchrage,
% Y = heatherFreeland.

% ES TIMOTHY JEFE DE REBECCA?
% jefe(timothyCampos, X), jefe(X, rebeccaVanDyck).
% false.

% MOSTRAR COMPAÑEROS DEL NIVEL DE MIKE
% jefe(X, mikeSchroepfer), jefe(X,Y).
% X = sherylSandberg,
% Y = davidWehner ;
% X = sherylSandberg,
% Y = timothyCampos ;
% X = sherylSandberg,
% Y = mikeSchroepfer ;
% X = sherylSandberg,
% Y = elliotSchrage ;
% X = sherylSandberg,
% Y = loriGoler.

% ES EL JEFE DE REBECCA COMPAÑERO DE NIVEL DE DAVID
% jefe(X, rebeccaVanDyck), jefe(Y, davidWehner), jefe(Y, X).
% X = elliotSchrage,
% Y = sherylSandberg.

% ES COMPAÑERO DE NIVEL MIKE DE LORI
% jefe(X, mikeSchroepfer), jefe(X, loriGoler).
% X = sherylSandberg.