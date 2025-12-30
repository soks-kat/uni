/*Marina Catalan 1752407, Daniel Hurtado 1703664*/
#include <math.h>
#include <stdio.h>
#include <stdlib.h>

#define MAXARST 5

typedef struct{
    int numnode;
    double temps;
}infoaresta;

typedef struct{
    int narst;
    infoaresta arestes[MAXARST];
}Connode;

typedef struct Element {
    int node ; // numero de node al que apunta l’element de la llista
    struct Element * seg;
} ElementCua ;

typedef struct {
    double temps ; // el temps que triguem si venim pel nodeanterior
    unsigned anterior ; // nú mero de node anterior
} InfDij ;

int main()
{
    FILE *dades;
    int nvert=0,c,i,j,node;
    InfDij * Cami ;
    Cami = ( InfDij *) malloc ( nvert * sizeof ( InfDij ) ) ;
    Cami [0]. temps =0.0;
    for (int i=1; i<=nvert; i++){
        Cami [i]. temps = INFINITY ;
    }
    
    if((dades=fopen("InfoXarxa.txt","r"))==NULL)
    {
        printf("\nNo s'ha accedit al fitxer de dades\n");
        return 1;
    }
    while((c=fgetc(dades))!=EOF)
    {
        if(c=='\n') nvert++;
    }
    rewind(dades);
    printf("%d nodes\n",nvert);
    printf("---------------------------------------------\n");
    Connode *infnodes;
    infnodes = (Connode *)malloc(nvert*sizeof(Connode));
    if(infnodes == NULL){
        printf("No hi ha memòria pels nodes.\n");
        return 1;
    }
    for (i=0; i<nvert; i++)
    {
        fscanf(dades,"%i",&node);
        j=0;
        while(fgetc(dades)!='\n'){
            fscanf(dades,"%i",&infnodes[node].arestes[j].numnode);
            fgetc(dades);
            fscanf(dades,"%lf",&infnodes[node].arestes[j].temps);
            j++;
        }
        infnodes[node].narst=j;
    }
    fclose(dades);
    for (i=0; i<nvert; i++)
    {
        printf("Connexions del node %i:\n",i);
        for (j=0; j<infnodes[i].narst; j++)
        {
            printf("\tNode %2i\t\tTemps %6.3lf\n",infnodes[i].arestes[j].numnode,
                   infnodes[i].arestes[j].temps);
        }
        printf("---------------------------------------------\n");
    }
    printf("FI\n");
    return 0;
}
