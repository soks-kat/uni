El programa conté dos fitxers, el de c que computa els punts i els guarda en un csv i el de python que llegeix aquest csv i grafica els punts.

El de c és compila usant
```bash 
gcc -lm 1.c -o calculpunts
```
 
I és executa amb
```bash
./calculpunts <grauPolinomi>
```

Finalment s'ha d'executar el de python amb
```python
plot.py
```
