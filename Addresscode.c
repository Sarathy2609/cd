#include <stdio.h>
#include <string.h>

int main() {
    char tac[10][50];
    int n;
    
    printf("Enter number of TAC statements: ");
    scanf("%d", &n);
    getchar(); // consume newline

    printf("Enter TAC statements:\n");
    for(int i = 0; i < n; i++)
        fgets(tac[i], 50, stdin);

    printf("\n8086 Assembly Code:\n");
    for(int i = 0; i < n; i++) {
        char lhs[20], op1[20], op2[20], opr[5];
        if(sscanf(tac[i], "%s = %s %s %s", lhs, op1, opr, op2) == 4) {
            // Arithmetic operation
            printf("MOV AX, %s\n", op1);
            if(strcmp(opr, "+") == 0) printf("ADD AX, %s\n", op2);
            else if(strcmp(opr, "-") == 0) printf("SUB AX, %s\n", op2);
            else if(strcmp(opr, "*") == 0) printf("MUL %s\n", op2);
            else if(strcmp(opr, "/") == 0) printf("DIV %s\n", op2);
            printf("MOV %s, AX\n", lhs);
        } else if(sscanf(tac[i], "%s = %s", lhs, op1) == 2) {
            // Simple assignment
            printf("MOV AX, %s\n", op1);
            printf("MOV %s, AX\n", lhs);
        }
    }
    return 0;
}
