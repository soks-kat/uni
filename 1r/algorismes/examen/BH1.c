// Reads a file with two fields organized with two columns separated by comma.
// Organizes the data as a tree.
// Prints the tree.
// Removes first element of the tree and prints again the tree.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <values.h> // To have MAXFLOAT
#include <math.h>

// The data we will deal with are vertices with just:
// an id, which is up to 4 characters.
// a value (we will use it to order the list).
typedef struct{
    char id[5];
    double value;
}Vertex;

// Defines a node in the tree which contains:
// a pointer to a Vertex and
// a pointer to the parent.
// and pointers to its children
typedef struct BHQueueElement {
    Vertex* vertex;
    struct BHQueueElement* parent;
    struct BHQueueElement *leftchild, *rightchild;
} BHQueueElement;

// Defines the structure of a tree:
// keeps a pointer to the first element
// and the number of elements in the tree
typedef struct{
    BHQueueElement* first;
    int no_elements;
}BHQueue;

// Defines a node of a linked list which will be used for traversing the tree, it contains:
// a pointer to a node of the tree
// and a pointer to the next element of the linked list
typedef struct LinkedList{
    BHQueueElement* self;
    struct LinkedList* next;
}LinkedList;

int BHenqueue(Vertex*, BHQueue*); // Adds node to the correct position in the tree
Vertex BHdequeue(BHQueue*); // Pops the root of the tree
void printBHqueue(BHQueue); // Prints the tree
void BHrequeueelement(Vertex*, double, BHQueue*); // Changes value of a given vertex
void freeBHqueue(BHQueue*); // Frees all nodes of the tree
void freeLinkedList(LinkedList*); // Frees all nodes of a linked list

int main(int argc, char* argv[])
{
    FILE* datafile;
    char ll;
    Vertex* vertexlist;
    unsigned vertexnumber = 0;

    if(argc<2){
        printf("Error: need the name of the file.\n");
        return 1;
    }
    datafile = fopen(argv[1], "r");
    if(datafile == NULL){
        printf("Error: cannot open the file.\n");
        return 1;
    }
    while((ll=fgetc(datafile)) != EOF){
        if (ll=='\n'){vertexnumber++;}
    }
    rewind(datafile);
    // After rewinding the file, it allocates memory for the vertices and reads them into the 'vertexlist' array.
    if((vertexlist = (Vertex *) malloc(vertexnumber * sizeof(Vertex))) == NULL){
        printf ("Error: cannot allocate memory for vertexs.\n");
        fclose(datafile);
        return 1;
    }
    for(int i=0;i<vertexnumber;i++){
        fscanf(datafile, "%[^,],%lf\n", vertexlist[i].id, &vertexlist[i].value);
    }
    fclose(datafile);
    BHQueue vertexoqueue;
    vertexoqueue.first = NULL;
    vertexoqueue.no_elements = 0;
    for(int i=0;i<vertexnumber;i++){
        if(BHenqueue(&vertexlist[i],&vertexoqueue)!=0){
            printf("Error: problem adding elements to the queue.\n");
            return 666;
        }
    }

    printf("Cua inicial:\n");
    printBHqueue(vertexoqueue);

    // add vertex j
    Vertex* j = (Vertex*)malloc(sizeof(Vertex));
    if (j == NULL) {
        printf("No hi ha espai per afegir vertex\n");
        return 1;
    }
    vertexnumber++;
    strcpy(j->id, "j");
    j->value = 7.;
    BHenqueue(j, &vertexoqueue);
    printf("\nCua després d'afegir el vertex %s amb valor %g\n", j->id, j->value);
    printBHqueue(vertexoqueue);

    Vertex v = BHdequeue(&vertexoqueue); printf("\nCua després de treure l'arrel %s amb valor %g.\n",v.id, v.value);
    printBHqueue(vertexoqueue);

    v = BHdequeue(&vertexoqueue); printf("\nCua després de treure l'arrel %s amb valor %g.\n",v.id, v.value);
    printBHqueue(vertexoqueue);

    printf("\nCua després de modificar el valor de %s %g->%g\n", vertexlist[5].id, vertexlist[5].value, 22.);
    BHrequeueelement(&vertexlist[5], 22. , &vertexoqueue);

    printBHqueue(vertexoqueue);
    freeBHqueue(&vertexoqueue);
    free(vertexlist);
    free(j);
    return 0;
}

// Add a vertex to the tree and sort it into position
int BHenqueue(Vertex* vert, BHQueue* Q) {
    BHQueueElement* new_element = (BHQueueElement*)malloc(sizeof(BHQueueElement));
    if(new_element == NULL){
        printf("Error: cannot allocate memory for queue element.");
        return 1;
    }
    new_element->vertex = vert;
    new_element->parent=NULL;
    new_element->leftchild = NULL;
    new_element->rightchild = NULL;
    Q->no_elements += 1;
    if(Q->first == NULL){ // there is no root, make self root
        Q->first = new_element;
        return 0;
    }

    // uses number in binary to find location of last node in tree
    int first_bit = (int)log2f((Q->no_elements)); // finds location of first bit
    BHQueueElement* current = Q->first;

    if (Q->no_elements == 2) { // there's only the root, add self as left child
        current->leftchild = new_element;
        new_element->parent = current;
    }else if (Q->no_elements == 3) {
        current->rightchild = new_element;
        new_element->parent = current;
    }else {
        int bit = 1 << first_bit;
        while ((bit >>= 1) != 1){  //follows the path to the last node
            BHQueueElement* parent = current;
            if (( Q->no_elements & bit ) == 0) {
                current = current->leftchild;
            }else {
                current = current->rightchild;
            }
            current->parent = parent;
        }
        new_element->parent = current;

        if (( Q->no_elements & 1 ) == 0) { //places node at end
            current->leftchild = new_element;
        }else {
            current->rightchild = new_element;
        }
    }

    while (new_element->parent != NULL && new_element->parent->vertex->value > new_element->vertex->value) { // swaps self and parent if parent has larger value
        BHQueueElement* parent = new_element->parent;
        Vertex* aux = new_element->vertex;
        new_element->vertex = parent->vertex;
        parent->vertex = aux;
        new_element = parent;
    }
    return 0;
}

// The BHdequeue function removes and returns the root of the tree.
Vertex BHdequeue(BHQueue *Q) {
    if(Q->first == NULL) { //there is no queue!
        printf("No hi ha cua\n");
    }
    Vertex v = *Q->first->vertex;

    // find last vertex and set root to it, delete last vertex
    int first_bit = (int)log2f((Q->no_elements)); //finds location of first bit
    if (Q->no_elements == 2) { // swaps left child and root
        Q->first->vertex = Q->first->leftchild->vertex;
        free(Q->first->leftchild);
        Q->first->leftchild = NULL;
        Q->no_elements--;
        return v;
    }

    if (Q->no_elements == 3) {
        Q->first->vertex = Q->first->rightchild->vertex;
        free(Q->first->rightchild);
        Q->first->rightchild = NULL;
    }else {
        BHQueueElement* last = Q->first;
        int bit = 1 << first_bit;
        while ((bit >>= 1) != 0) {  //follows the path to the last node
            BHQueueElement* parent = last;
            if (( Q->no_elements & bit ) == 0) {
                last = last->leftchild;
            }else {
                last = last->rightchild;
            }
            last->parent = parent;
        }

        if (( Q->no_elements & 1 ) == 0) { // replaces root with last node
            Q->first->vertex = last->vertex;
            BHQueueElement* parent = last->parent;
            free(last->parent->leftchild);
            parent->leftchild = NULL;
        }else {
            Q->first->vertex = last->vertex;
            BHQueueElement* parent = last->parent;
            free(last->parent->rightchild);
            parent->rightchild = NULL;
        }
    }

    // sort the top node back into the correct position
    BHQueueElement* current = Q->first;
    while ( // while has a child
        (
            current->leftchild != NULL 
            || current->rightchild != NULL
        )
        && ( // and one of the children have a smaller value
            current->leftchild->vertex->value < current->vertex->value 
            || current->rightchild->vertex->value < current->vertex->value
        )
    ) { // swaps self with the smallest child
        BHQueueElement* child;
        if (current->rightchild == NULL || current->leftchild->vertex->value < current->rightchild->vertex->value) {
            child = current->leftchild;
        }else {
            child = current->rightchild;
        }
        Vertex* aux = current->vertex;
        current->vertex = child->vertex;
        child->vertex = aux;
        current = child;
    }
    Q->no_elements--;
    return v;
}

// The printBHqueue function prints the elements of the tree using a breadh first traversal.
void printBHqueue(BHQueue Q) {
    if (Q.first == NULL) {
        printf("Arbre està buit\n");
        return;
    }
    printf("Arbre binari de %d elements amb node arrel %s.\n", Q.no_elements, Q.first->vertex->id);
    LinkedList* current = (LinkedList*)malloc(sizeof(LinkedList));
    if (current == NULL) {
        printf("No hi ha espai\n");
        freeBHqueue(&Q);
        exit(1);
    }
    LinkedList* last = current;
    current->self = Q.first;
    while(current != NULL){ // each node that gets popped has its children added to the end of the linked list
        printf("Node %s, valor = %g", current->self->vertex->id, current->self->vertex->value); // print self
        if (current->self->leftchild != NULL) { // add child to end of list
            LinkedList* element = (LinkedList*)malloc(sizeof(LinkedList));
            element->self = current->self->leftchild;
            element->next = NULL;

            last->next = element;
            last = element;
            printf(", fill esquerre: %s", element->self->vertex->id); // print child as one of selves children
        }
        if (current->self->rightchild != NULL) { // add child to end of list
            LinkedList* element = (LinkedList*)malloc(sizeof(LinkedList));
            element->self = current->self->rightchild;
            element->next = NULL;

            last->next = element;
            last = element;
            printf(", fill dret: %s", element->self->vertex->id); // print child as one of selves children
        }
        printf(".\n");
        LinkedList* next = current->next;
        free(current);
        current = next; // pop next node in queue
    }
}

// Find and modify the value of a given vertex
void BHrequeueelement(Vertex* vertex, double new_value, BHQueue* Q) { 
    vertex->value = new_value;
    if (Q->first == NULL) {
        printf("La cua està buida\n");
        return;
    }
    LinkedList* current = (LinkedList*)malloc(sizeof(LinkedList));
    if (current == NULL) {
        printf("No hi ha espai\n");
        freeBHqueue(Q);
        freeLinkedList(current);
        exit(1);
    }
    LinkedList* last = current;
    current->self = Q->first;
    current->next = NULL;
    while(current != NULL && current->self->vertex->id != vertex->id){ // search tree for self using breadth first search
        if (current->self->leftchild != NULL) { // add child to end of list
            LinkedList* element = (LinkedList*)malloc(sizeof(LinkedList));
            element->self = current->self->leftchild;
            element->next = NULL;

            last->next = element;
            last = element;
        }
        if (current->self->rightchild != NULL) { // add child to end of list
            LinkedList* element = (LinkedList*)malloc(sizeof(LinkedList));
            element->self = current->self->rightchild;
            element->next = NULL;

            last->next = element;
            last = element;
        }
        LinkedList* next = current->next;
        free(current);
        current = next; // pop next node in queue
    }

    if (current == NULL) { // you have reached the end of the tree and not found yourself
        printf("El vertex no està a la cua\n");
        freeLinkedList(current);
        return;
    }
    BHQueueElement* self = current->self;

    while (self->parent != NULL && self->parent->vertex->value > self->vertex->value) { // swaps self and parent if parent has larger value
        BHQueueElement* parent = self->parent;
        Vertex* aux = self->vertex;
        self->vertex = parent->vertex;
        parent->vertex = aux;
        self = parent;
    }
    while ( // while has a child
        self != NULL
        && ((
            self->leftchild != NULL 
            && self->leftchild->vertex->value < self->vertex->value 
        ) || ( // and one of the children have a smaller value
            self->rightchild != NULL
            && self->rightchild->vertex->value < self->vertex->value
        ))
    ) { // swaps self with the smallest child
        BHQueueElement* child;
        if (self->rightchild == NULL || self->leftchild->vertex->value < self->rightchild->vertex->value) {
            child = self->leftchild;
        }else {
            child = self->rightchild;
        }
        Vertex* aux = self->vertex;
        self->vertex = child->vertex;
        child->vertex = aux;
        self = child;
    }
    freeLinkedList(current);
}

// frees all the verteces of the tree using a breadth first traversal
void freeBHqueue(BHQueue *Q) {
    if (Q->first == NULL) {
        return;
    }
    LinkedList* current = (LinkedList*)malloc(sizeof(LinkedList));
    if (current == NULL) {
        printf("No hi ha espai\n");
        exit(1);
    }
    LinkedList* last = current;
    current->self = Q->first;
    while(current != NULL){
        if (current->self->leftchild != NULL) { // add child to end of list
            LinkedList* element = (LinkedList*)malloc(sizeof(LinkedList));
            element->self = current->self->leftchild;
            element->next = NULL;

            last->next = element;
            last = element;
        }
        if (current->self->rightchild != NULL) { // add child to end of list
            LinkedList* element = (LinkedList*)malloc(sizeof(LinkedList));
            element->self = current->self->rightchild;
            element->next = NULL;

            last->next = element;
            last = element;
        }
        LinkedList* next = current->next;
        free(current->self);
        free(current);
        current = next; // pop next node in queue
    }
}

// free all the nodes in a linked list
void freeLinkedList(LinkedList* current) {
    while (current != NULL) {
        LinkedList* next = current->next;
        free(current);
        current = next;
    }
}
