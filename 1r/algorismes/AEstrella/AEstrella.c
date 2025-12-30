// Marina Catalan 1752407
#include <math.h>
#include <stdbool.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#define PI 3.1415926536
#define R 6371

struct nodelist;
typedef struct node{
    long id;
    double latitud;
    double longitud;
    struct nodelist* children;

    struct node* parent;
    double cost;
}Node;

typedef struct nodelist {
    Node* self;
    struct nodelist* next;
}NodeList;

double dist(Node* a, Node* b){
    double x_a = R * cos(a->longitud*PI/180) * cos(a->latitud*PI/180);
    double y_a = R * sin(a->longitud*PI/180) * cos(a->latitud*PI/180);
    double z_a = R * sin(a->latitud*PI/180);
    double x_b = R * cos(b->longitud*PI/180) * cos(b->latitud*PI/180);
    double y_b = R * sin(b->longitud*PI/180) * cos(b->latitud*PI/180);
    double z_b = R * sin(b->latitud*PI/180);
    double dif_x = x_a - x_b;
    double dif_y = y_a - y_b;
    double dif_z = z_a - z_b;
    return sqrt(dif_x*dif_x + dif_y*dif_y + dif_z*dif_z) * 1000;
}

int cmp_id( const void* a, const void* b) {
    if (((Node*)a)->id > ((Node*)b)->id) return 1;
    else return -1;
}

bool cmp_cost(Node* a, Node* b, Node* goal){
    return a->cost + dist(a, goal) > b->cost + dist(b, goal);
}

void path(Node* node, int no_nodes) {

    if (node->parent != NULL) {
        path(node->parent, no_nodes);
    }

    printf("Id=%010ld | %lf | %lf | Dist=%lf\n", node->id, node->latitud, node->longitud, node->cost);

    return;
}

void print_queue(NodeList* n) {
    printf("pq: %ld\n", n->self->id);
    if (n->next->self != NULL) {
        print_queue(n->next);
    }
}

void pq_add(NodeList* root, Node* a, Node* goal, bool (*cmp_cost)(Node*, Node*, Node*)){
    if (root->self == NULL) { // there is no root pq is empty, add a as root
        NodeList* null = (NodeList*)malloc(sizeof(NodeList));
        if (null == NULL){
            printf("Problema assignant espai de memoria\n");
            exit(2);
        };
        null->self = NULL;
        null->next = NULL;

        root->self = a;
        root->next = null;

        return;
    }

    NodeList* current = root;
    NodeList* prev = NULL;

    // search for self in list and delete self if it's cost is larger
    while (current->self != NULL) {
        if (current->self->id == a->id) {
            if (prev == NULL) { // Current is root
                if (root->next->self == NULL) {
                    // If only one element and it's a, do nothing
                    return;
                } else if(cmp_cost(root->self, a, goal)){
                    root->self = root->next->self;
                    root->next = root->next->next;
                } else {
                    // if the a found has lower cost than the one we want to add do nothing
                    return;
                }
            } else if(cmp_cost(root->self, a, goal)){
                prev->next = current->next;
            } else {
                // if the a found has lower cost than the one we want to add do nothing
                return;
            }
        }
        prev = current;
        current = current->next;
    }

    // search for position in queue and add self
    current = root;
    prev = NULL;
    while (current->self != NULL) {
        if(cmp_cost(current->self, a, goal)){
            NodeList* new_element = (NodeList*)malloc(sizeof(NodeList));
            if (new_element == NULL){
                printf("Problema assignant espai de memoria\n");
                exit(2);
            };

            if (prev == NULL){ // current is root
                new_element->self = root->self;
                new_element->next = root->next;
                root->self = a;
                root->next = new_element;
            } else {
                new_element->self = a;
                new_element->next = current;
                prev->next = new_element;
            }
            return;
        }
        prev = current;
        current = current->next;
    }

    // we only get here if we are adding self at the end
    NodeList* new_element = (NodeList*)malloc(sizeof(NodeList));
    if (new_element == NULL){
        printf("Problema assignant espai de memoria\n");
        exit(2);
    };
    new_element->self = a;
    new_element->next = current;

    prev->next = new_element;
}

char AStar(Node* start, Node* goal, bool (*cmp_cost)(Node*, Node*, Node*)){
    NodeList* null_node = (NodeList*)malloc(sizeof(NodeList));
    if (null_node == NULL){
        printf("Problema assignant espai de memoria\n");
        exit(2);
    };
    null_node->self = NULL;
    null_node->next = NULL;

    start->cost = 0;
    NodeList* pq_root = (NodeList*)malloc(sizeof(NodeList));
    if (pq_root == NULL){
        printf("Problema assignant espai de memoria\n");
        exit(2);
    };
    pq_root->self = start;
    pq_root->next = null_node;

    while (pq_root->self != NULL) {
        // pop first element in priqueue (has the lowest cost)
        NodeList* current = pq_root;
        pq_root = pq_root->next;
        if(current->self->id == goal->id) { // finish when the goal is reached
            return 0;
        }
        NodeList* child = current->self->children;
        while (child->self != NULL){
            double cost = current->self->cost + dist(current->self, child->self);
            if (cost < child->self->cost) {
                child->self->parent = current->self;
                child->self->cost = cost;
                pq_add(pq_root, child->self, goal, cmp_cost); // add child to priority queue
            }
            child = child->next;
        }
    }
    return 0;
}

Node* binsearch(Node* nodes, long id, int no_nodes) {
    int lower = 0;
    int upper = no_nodes-1;
    int mid;

    while (lower <= upper) {
        mid = lower + (upper - lower)/2;

        if (nodes[mid].id == id) {
            return &nodes[mid];
        }
        if (nodes[mid].id < id) {
            lower = mid+1;
        }else {
            upper = mid-1;
        };
    }
    return NULL;
}
int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("S'ha de passar arguments!!!\n");
        return 1;
    }
    FILE* fp = fopen("./Sabadell_Carrers_Nodes/Nodes.csv", "r");
    if (fp == NULL)
        exit(EXIT_FAILURE);

    int no_nodes = 0;
    char ch;
    while((ch = fgetc(fp)) != EOF ){ // count number of nodes
        if(ch == '\n'){
            no_nodes++;
        }
    }

    Node* nodes=(Node*)malloc(no_nodes*sizeof(Node));
    if(nodes == NULL){
        printf("Problema assignant espai de memoria\n");
        return 2;
    }

    rewind(fp);

    // fill nodes with data from file
    int i=0;
    Node node;
    node.cost=INFINITY;
    node.parent=NULL;
    while(fscanf(fp, "%ld;%lf;%lf", &node.id, &node.latitud, &node.longitud) != EOF){
        node.children = (NodeList*)malloc(sizeof(NodeList));
        if(node.children == NULL){
            printf("Problema assignant espai de memoria\n");
            return 2;
        }
        node.children->next = NULL;
        node.children->self = NULL;
        nodes[i]=node;
        i++;
    }

    fclose(fp);
    qsort(nodes, no_nodes, sizeof(Node), cmp_id);


    char* line = NULL;
    size_t len = 0;
    fp = fopen("./Sabadell_Carrers_Nodes/Carrers.csv", "r");

    if (fp == NULL)
        exit(EXIT_FAILURE);

    int ln = 0;
    while ((getline(&line, &len, fp)) != EOF) {
        ln += 1;
        int total_offset = 3;
        int offset;
        Node* prev_node = NULL;
        long new_id;
        sscanf(line+total_offset, "%ld%n", &new_id, &offset); // skip first column as it is the street id
        total_offset += offset+1;
        while (sscanf(line+total_offset, "%ld%n", &new_id, &offset) == 1) {
            Node* new_node = binsearch(nodes, new_id, no_nodes); // find pointer to node
            if (prev_node == NULL){ // we want pairs of nodes so we skip the first iteration
                prev_node = new_node;
                total_offset += offset + 1;
                continue;
            }

            {
                // prev_node adds new_node as child
                NodeList* child = (NodeList*)malloc(sizeof(NodeList));
                if (child == NULL){
                    printf("Problema assignant espai de memoria\n");
                    return 2;
                };
                child->self = new_node;

                //child is added to the start of the linked list since order doesn't matter
                NodeList* next = prev_node->children;
                prev_node->children = child;
                child->next = next;
            }

            {
                // paths are bidirectional so new_node adds prev_node al child
                NodeList* child = (NodeList*)malloc(sizeof(NodeList));
                if (child == NULL){
                    printf("Problema assignant espai de memoria\n");
                    return 2;
                };
                NodeList* next = new_node->children;
                child->self = prev_node;
                new_node->children = child;
                child->next = next;
            }

            prev_node = new_node;
            total_offset += offset + 1;
        }
    }

    fclose(fp);
    if (line)
        free(line);

    long start_id;
    long end_id;
    sscanf(argv[1], "%ld", &start_id); // transform argument passed into a long
    sscanf(argv[2], "%ld", &end_id);
    Node* start = binsearch(nodes, start_id, no_nodes); // search for node
    Node* goal = binsearch(nodes, end_id, no_nodes);

    AStar(start, goal, cmp_cost); // find shortest path
    printf("# La distancia de %ld a %ld es de %lf metres.\n", start->id, goal->id, goal->cost);
    printf("# Cami optim:\n");
    path(goal, no_nodes); // print path
    printf("# ---------------------------------\n");
}
