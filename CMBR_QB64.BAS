' CMBR_qb64.BAS
' Rappresentazione della CMBR in QB64
' By Marco da Venezia, 2008

' --- Costanti colori ---
Const ColoreSfondo = 0
Const ColBlu = 1
Const ColCiano = 3
Const ColRosso = 4
Const ColArancio = 6
Const ColBluChiaro = 9
Const ColCianoChiaro = 11
Const ColRossoChiaro = 12
Const ColGiallo = 14

' --- Parametri Ellisse ---
Dim xCentro As Integer, yCentro As Integer
Dim a As Integer, b As Integer

yDisplay = _DesktopHeight - 32
xDisplay = yDisplay * 16 / 9
Screen _NewImage(xDisplay, yDisplay, 256)
_ScreenMove 0, 0

xCentro = xDisplay / 2
yCentro = yDisplay / 2
a = .9 * xCentro
b = .8 * yCentro

Randomize Timer

' --- Preparazione scena ---
Color ColGiallo
Locate 2, 15: Print "CMBR 2.0 - Simulazione dell'universo in formazione"
'Locate 3, 15: Print "Premi ESC per uscire dalla simulazione";
' Sfuma le macchie

' Simulazione "onda" Big Bang (inflazione)
For r = 0 To a Step 10
    Circle (xCentro, yCentro), r, ColGiallo, , , b / a
    Circle (xCentro, yCentro), r, ColoreSfondo, , , b / a
Next

' Macchie arancio e blu come zone fotoniche primordiali "calde e fredde"
For i = 1 To 500
    x = Int(Rnd * xDisplay)
    y = Int(Rnd * yDisplay)
    If ((x - xCentro) ^ 2) / (a ^ 2) + ((y - yCentro) ^ 2) / (b ^ 2) < .9 Then
        If Rnd < .35 Then m = ColArancio Else m = ColBlu
        Circle (x, y), 25, m, , , b / a
        Paint (x, y), m
    End If
Next i

For r = 0 To a Step 1
    Circle (xCentro, yCentro), r, 0, , , b / a
Next


' --- Ciclo principale: nascita galassie e raffreddamento progressivo ---
Dim fattoreEspansione As Single
fattoreEspansione = .1

Do
    fattoreEspansione = fattoreEspansione + .01
    Dim aEff As Integer, bEff As Integer
    aEff = a * fattoreEspansione
    bEff = b * fattoreEspansione

    For j = 1 To 200
        x = Int(Rnd * xDisplay)
        y = Int(Rnd * yDisplay)

        If ((x - xCentro) ^ 2) / (aEff ^ 2) + ((y - yCentro) ^ 2) / (bEff ^ 2) <= 1 Then
            Dim p As Single, c As Integer
            p = Rnd
            Select Case p
                Case Is < .4: c = ColBlu
                Case Is < .6: c = ColBluChiaro
                Case Is < .7: c = ColCiano
                Case Is < .75: c = ColCianoChiaro
                Case Is < .85: c = ColArancio
                Case Is < .9: c = ColRosso
                Case Is < .95: c = ColGiallo
                Case Else: c = ColRossoChiaro
            End Select
            PSet (x, y), c
        End If
    Next j

    If fattoreEspansione > 1 Then fattoreEspansione = 1

    't = Timer: While Timer - t < .02: Wend

    n = n + 1: If n > 1024 Then Exit Do

Loop Until InKey$ = Chr$(27)

Locate 3, 15: Print "Premi un tasto qualsiasi per uscire...";
k$ = Input$(1)
Screen 0
End
