#  CMBR.BAS - Cosmic Microwave Background Simulation

**CMBR** è un esperimento di grafica generativa e simulazione cosmologica scritto originariamente nel **1991** e perfezionato fino al **2008**. Il software visualizza la "radiazione cosmica di fondo", ovvero l'eco luminosa del Big Bang, utilizzando algoritmi di distribuzione casuale pesata.

Il programma non è solo un esercizio estetico, ma simula concettualmente le fasi dell'universo primordiale attraverso il calcolo stocastico dei pixel.

##  Fasi della Simulazione

1.  **Inflazione:** Una rapida sequenza di cerchi concentrici simula l'onda d'urto iniziale e l'espansione metrica dello spazio.
2.  **Zone Fotoniche Primordiali:** Generazione di fluttuazioni termiche (Arancio per le zone calde, Blu per quelle fredde) che rappresentano le anisotropie primordiali.
3.  **Raffreddamento e Formazione:** Un ciclo iterativo distribuisce migliaia di punti in base a una "mappa di probabilità" cromatica, simulando il progressivo raffreddamento della materia (dal giallo al blu profondo).

##  Evoluzione Tecnica

* **v1.0 (1991):** Sviluppata per QuickBASIC 4.5 in modalità VGA (`SCREEN 12`). Ottimizzata per CPU Intel 386/486.
* **v1.1 (2003):** Revisione per sistemi Pentium III. Aumento della densità dei punti e affinamento dello spettro cromatico basato sui primi dati dei satelliti COBE/WMAP.
* **v2.0 (2008):** Porting per **QB64**. Introduce il supporto alle risoluzioni desktop moderne (16:9) e l'espansione dinamica dell'ellisse in tempo reale.

##  Logica del Colore
I colori seguono una distribuzione statistica per emulare le mappe termiche spaziali:
* **Blu/Ciano:** Zone a densità maggiore (anisotropie fredde).
* **Arancio/Giallo/Rosso:** Zone a densità minore (anisotropie calde).

---
*Un viaggio visivo verso l'alba del tempo, nato su un monitor CRT nel 1991.*