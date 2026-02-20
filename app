#include <stdio.h>   // Para printf e scanf
#include <string.h>  // Para funções de string (opcional)

// A "ficha" do território
struct Territorio {
    char nome[30];    // nome do território
    char cor[10];     // cor do exército
    int tropas;       // quantidade de soldados
};

int main() {
    // Um vetor para 5 territórios
    struct Territorio territorios[5];
    
    printf("=== SISTEMA DE CADASTRO DE TERRITÓRIOS ===\n");
    printf("Você irá cadastrar 5 territórios.\n");
    
    // Entrada de dados (preencher as 5 fichas)
    for(int i = 0; i < 5; i++) {
        printf("\n--- Cadastro do Território %d ---\n", i + 1);
        
        // Lendo o nome (string)
        printf("Digite o nome: ");
        scanf("%s", territorios[i].nome);  // string não usa &
        
        // Lendo a cor (string)
        printf("Digite a cor do exército: ");
        scanf("%s", territorios[i].cor);   // string não usa &
        
        // Lendo o número de tropas (inteiro)
        printf("Digite a quantidade de tropas: ");
        scanf("%d", &territorios[i].tropas);  // int usa &
    }
    
    // Exibição dos dados
    printf("\n\n======================================");
    printf("\n=== DADOS DOS TERRITÓRIOS CADASTRADOS ===");
    printf("\n======================================\n");
    
    for(int i = 0; i < 5; i++) {
        printf("\n----- Território %d -----\n", i + 1);
        printf("  Nome: %s\n", territorios[i].nome);
        printf("  Cor do exército: %s\n", territorios[i].cor);
        printf("  Tropas: %d\n", territorios[i].tropas);
        printf("------------------------\n");
    }
    
    printf("\n=== FIM DO PROGRAMA ===\n");
    
    return 0;  // Programa finalizado com sucesso
}
