' CMBR.BAS
' Rappresentazione della CMBR in QuickBASIC per VGA con 386
' By Marco da Venezia, 1991 - 2003 (pref. Pentium III o sup.)

' --- Costanti colori ---
CONST ColoreSfondo = 0
CONST ColBlu = 1
CONST ColCiano = 3
CONST ColRosso = 4
CONST ColArancio = 6
CONST ColBluChiaro = 9
CONST ColCianoChiaro = 11
CONST ColRossoChiaro = 12
CONST ColGiallo = 14

' --- Parametri Ellisse ---
DIM xCentro AS INTEGER, yCentro AS INTEGER
DIM a AS INTEGER, b AS INTEGER
xCentro = 320
yCentro = 240
a = 300
b = 200

RANDOMIZE TIMER

SCREEN 12

' --- Preparazione scena ---
COLOR 14
LOCATE 2, 15: PRINT "CMBR 1.1 - Simulazione dell'universo in formazione"
COLOR 7
LOCATE 30, 21: PRINT "Premi ESC per uscire dalla simulazione";

' Simulazione "onda" Big Bang (inflazione)
FOR r = 0 TO a STEP 10
   CIRCLE (320, 240), r, 15, , , b / a
   CIRCLE (320, 240), r, 0, , , b / a
NEXT

' Macchie arancio e blu come zone fotoniche primordiali "calde e fredde"
FOR i = 1 TO 4000
    x = INT(RND * 640)
    y = INT(RND * 480)
    IF ((x - xCentro) ^ 2) / (a ^ 2) + ((y - yCentro) ^ 2) / (b ^ 2) <= .95 THEN
        IF RND < .35 THEN m = ColArancio ELSE m = ColBlu
        CIRCLE (x, y), 5, m, , , b / a
        PAINT (x, y), m
    END IF
NEXT i

' Sfuma le macchie
FOR r = 0 TO a STEP 2
   CIRCLE (320, 240), r, 0, , , b / a
NEXT

' --- Ciclo principale: nascita galassie e raffreddamento progressivo ---
DIM fattoreEspansione AS SINGLE
fattoreEspansione = .1

DO
    ' Ogni ciclo aumenta la densit… dei pixel e amplia leggermente l'ellisse
    fattoreEspansione = fattoreEspansione + .01
    DIM aEff AS INTEGER, bEff AS INTEGER
    aEff = a * fattoreEspansione
    bEff = b * fattoreEspansione

    FOR j = 1 TO 200
        x = INT(RND * 640)
        y = INT(RND * 480)

        IF ((x - xCentro) ^ 2) / (aEff ^ 2) + ((y - yCentro) ^ 2) / (bEff ^ 2) <= 1 THEN
            DIM p AS SINGLE, c AS INTEGER
            p = RND
            ' Distribuzione dei colori (dati empirici CMBR)
            SELECT CASE p
               CASE IS < .4: c = ColBlu
               CASE IS < .6: c = ColBluChiaro
               CASE IS < .7: c = ColCiano
               CASE IS < .75: c = ColCianoChiaro
               CASE IS < .85: c = ColArancio
               CASE IS < .9: c = ColRosso
               CASE IS < .95: c = ColGiallo
               CASE ELSE: c = ColRossoChiaro
            END SELECT
            PSET (x, y), c
        END IF
    NEXT j
   
    ' Piccolo effetto di espansione accelerata
    IF fattoreEspansione > 1 THEN fattoreEspansione = 1

    ' Ritardo per effetto respirante
    t = TIMER: WHILE TIMER - t < .02: WEND

    n = n + 1: IF n > 2048 THEN EXIT DO ' Cicli sufficienti in 640x480

LOOP UNTIL INKEY$ = CHR$(27)

LOCATE 30, 21: PRINT "Premi un tasto qualsiasi per uscire...";
k$ = INPUT$(1)
SCREEN 0
END
