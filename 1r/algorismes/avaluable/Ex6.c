/*Marina Catalan 1752407, Daniel Hurtado 1703664*/
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#define FALSE 0
#define TRUE 1

typedef struct {
    unsigned capacitat, contingut;
} gerra;

typedef struct config {
    unsigned id;
    unsigned *continguts;
    unsigned origen, desti;
    struct config *anterior;
} configuracio;

typedef struct elementcua {
    configuracio *config;
    struct elementcua *seguent;
} elementcua;
typedef struct {
    elementcua *cap;
    elementcua *cua;
} cua;

void path(configuracio *conf, unsigned ngerres);
void encua(cua *desti, configuracio config);
void desencua(cua *desti);
unsigned trobar_index(configuracio conf, unsigned *progressive, unsigned ngerres);
configuracio transvasament(int j, int k, configuracio conf, gerra *gerres, int ngerres);

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("S'ha de passar arguments!!!\n");
        return 1;
    }
    unsigned ngerres = atoi(argv[1]);
    gerra *gerres = malloc(sizeof(gerra) * (ngerres));
    if (gerres == NULL) {
        printf("No s'ha pogut alocar la memoria necessaria\n");
        return 1;
    }

    unsigned maxconf = 1;
    unsigned k = 2;
    for (unsigned l = 0; k <= (ngerres * 2) && l < ngerres; k += 2, l++) {
        gerres[l].capacitat = atoi(argv[k]);
        gerres[l].contingut = atoi(argv[k + 1]);
        maxconf *= (gerres[l].capacitat + 1);
        if (gerres[l].capacitat < gerres[l].contingut) {
            printf("Configuració no possible per la gerra %d\n", k / 2);
            return 1;
        }
    }
    printf("Gerres amb capacitats |");
    for (unsigned i = 0; i < ngerres; i++)
        printf("%u|", gerres[i].capacitat);
    printf("\n");

    printf("Configuració inicial  |");
    for (unsigned i = 0; i < ngerres; i++)
        printf("%u|", gerres[i].contingut);
    printf("\n");

    unsigned ncondicions = argc - k;
    unsigned *condicions = malloc(ncondicions * sizeof(unsigned));
    for (unsigned l = 0; l < ncondicions; l++) {
        condicions[l] = atoi(argv[k + l]);
    }
    unsigned *progressive = malloc(ngerres * sizeof(unsigned));
    progressive[ngerres - 1] = 1;
    progressive[ngerres - 2] = gerres[ngerres - 1].capacitat;
    for (int i = ngerres - 2; i >= 0; i--)
        progressive[i] = progressive[i + 1] * (gerres[i + 1].capacitat + 1);
    assert(progressive[0] == maxconf / (gerres[0].capacitat + 1));

    char *config_trobada = calloc(maxconf, sizeof(char));
    if (config_trobada == NULL) {
        printf("No s'ha pogut alocar la memoria necessaria\n");
        return 1;
    }
    cua configuracions;
    configuracions.cap = malloc(sizeof(elementcua));
    configuracions.cua = configuracions.cap;
    configuracions.cap->config = malloc(sizeof(configuracio));
    configuracions.cap->config->continguts = malloc(ngerres * sizeof(unsigned));
    configuracions.cap->config->anterior = NULL;

    for (unsigned i = 0; i < ngerres; i++)
        configuracions.cap->config->continguts[i] = gerres[i].contingut;
    int num_conf = 1;
    config_trobada[trobar_index(*configuracions.cap->config, progressive, ngerres)] = 1;
    elementcua *current = configuracions.cap;
    // for (unsigned i = 0; i < num_conf && num_conf < maxconf; i++) {
    short found = FALSE;
    do {
        for (unsigned origen = 0; origen < ngerres && num_conf < maxconf && !found;
             origen++) {
            for (unsigned desti = 0; desti < ngerres && num_conf < maxconf && !found;
                 desti++) {
                if (origen == desti)
                    continue;
                if (current->config->continguts[origen] == 0)
                    continue;
                if (current->config->continguts[desti] == gerres[desti].capacitat)
                    continue;

                configuracio possible_config =
                    transvasament(origen, desti, *current->config, gerres, ngerres);
                unsigned index = trobar_index(possible_config, progressive, ngerres);
                if (config_trobada[index] == 1) {
                    free(possible_config.continguts);
                    continue;
                }
                config_trobada[index] = 1;
                possible_config.anterior = current->config;
                possible_config.origen = origen;
                possible_config.desti = desti;
                encua(&configuracions, possible_config);

                found = TRUE;
                for (int i = 0; i < ncondicions && found; i++) {
                    found = FALSE;
                    for (int j = 0; j < ngerres && !found; j++) {
                        if (possible_config.continguts[j] == condicions[i])
                            found = TRUE;
                    }
                }
                if (found) {
                    path(&possible_config, ngerres);
                    printf("\n");
                }
                num_conf++;
            }
        }
        current = current->seguent;
    } while (current->seguent != NULL && !found);

    if (!found) {
        printf("S'han trobat %u configuracions, però cap té |", num_conf);
        for (int i = 0; i < ncondicions; i++) {
            printf("%u|", condicions[i]);
        }
        printf(" litres\n");
    }
    while (configuracions.cap != NULL) {
        desencua(&configuracions);
    }
    free(gerres);
    free(condicions);
    free(config_trobada);
    free(progressive);
    return 0;
}
void path(configuracio *conf, unsigned ngerres) {
    if (conf->anterior == NULL) {
        printf("|");
        for (unsigned i = 0; i < ngerres; i++) {
            printf("%u|", conf->continguts[i]);
        }
        return;
    }

    path(conf->anterior, ngerres);
    printf("-(%u,%u)-|", conf->origen, conf->desti);
    for (unsigned i = 0; i < ngerres; i++) {
        printf("%u|", conf->continguts[i]);
    }
}

void encua(cua *desti, configuracio config) {
    elementcua *nou_element = malloc(sizeof(elementcua));
    nou_element->config = malloc(sizeof(configuracio));
    *nou_element->config = config;
    nou_element->seguent = NULL;

    desti->cua->seguent = nou_element;
    desti->cua = nou_element;
    return;
}
void desencua(cua *desti) {
    elementcua *current = desti->cap;
    desti->cua = NULL;
    while (current->seguent != NULL) {
        desti->cua = current;
        current = current->seguent;
    }
    if (desti->cua == NULL) {
        desti->cap = NULL;
    } else {
        desti->cua->seguent = NULL;
    }
    free(current->config->continguts);
    free(current->config);
    free(current);
    return;
}
unsigned trobar_index(configuracio conf, unsigned *progressive, unsigned ngerres) {
    unsigned index = 0;
    for (int i = 0; i < ngerres; i++) {
        index += progressive[i] * conf.continguts[i];
    }
    return index;
}
configuracio transvasament(int j, int k, configuracio conf, gerra *gerres, int ngerres) {
    configuracio nova_conf;
    nova_conf.continguts = malloc(ngerres * sizeof(unsigned));
    for (unsigned i = 0; i < ngerres; i++) {
        nova_conf.continguts[i] = conf.continguts[i];
    }
    if (conf.continguts[j] + conf.continguts[k] <= gerres[k].capacitat) {
        nova_conf.continguts[k] = conf.continguts[j] + conf.continguts[k];
        nova_conf.continguts[j] = 0;
    } else {
        nova_conf.continguts[j] =
            conf.continguts[j] - (gerres[k].capacitat - conf.continguts[k]);
        nova_conf.continguts[k] = gerres[k].capacitat;
    }

    return nova_conf;
}
