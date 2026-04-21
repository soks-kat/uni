## Descripció
Aquest programa integra numericament una funció passada usant un o varis metodes numèrics.

## Us amb menú
Per usar amb menú corre `python main.py` i és veurà un menu on pots introduir tots els arguments necessaris.

## Us per commanda
Pots correr `python main.py -h` o `python main.py --help` per veure les opcions.

La commanda té el format 
`python main.py '<funcio que vols integrar>' <metodes separats per espais> <--commandes opcionals>`

Pels metodes tens les opcions ['trapezis', 'sympson', 'newton_cotes', 'newton_cotes_composta', 'gauss_legendre', 'gauss_txebyshew']

Les commandes opcionals són:
  -p, --punts      Amb quants punts vols evaluar l'integral
  -a, --inici      Inici del rang que integres
  -b, --final      Final del rang que integres
  -i, --intervals  Numero d'intervals per Newton-Cotes composta

## Funcionalitat
Imprimirà una taula amb el resultat i l'error de cada métode que hagis triat.

Si tries només dos metodes també imprimirà una columna amb la diferència entre els resultats i els errors entre els dos métodes.

Si tries només newton_cotes_composta imprimirà el resultat i l'error per cada numero d'intervals fins el que s'ha triat
