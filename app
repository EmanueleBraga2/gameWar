#include <stdio.h>   // printf, scanf
#include <stdlib.h>  // malloc, free, rand, srand
#include <string.h>  // strcpy
#include <time.h>    // time

// Estrutura que representa um território
struct Territorio {
    char nome[30];
    char cor[10];
    int tropas;
};

// Protótipos das funções
struct Territorio* alocarMapa(int n);
void cadastrarTerritorios(struct Territorio* mapa, int n);
void exibirTerritorios(struct Territorio* mapa, int n);
void atacar(struct Territorio* atacante, struct Territorio* defensor);
void liberarMemoria(struct Territorio* mapa);
void limparBuffer();  // opcional, para limpar o buffer do teclado

int main() {
    int n;
    struct Territorio* mapa;  // ponteiro para o vetor dinâmico
    int opcao;
    
    // Inicializa o gerador de números aleatórios
    srand(time(NULL));
    
    printf("=== SISTEMA DE BATALHA ENTRE TERRITÓRIOS ===\n");
    printf("Quantos territórios deseja cadastrar? ");
    scanf("%d", &n);
    limparBuffer();  // remove o '\n' deixado pelo scanf
    
    // Aloca dinamicamente o vetor de territórios
    mapa = alocarMapa(n);
    if (mapa == NULL) {
        printf("Erro de alocação de memória. Programa encerrado.\n");
        return 1;
    }
    
    // Cadastra os territórios
    cadastrarTerritorios(mapa, n);
    
    // Menu principal
    do {
        printf("\n===================================\n");
        printf("            MENU PRINCIPAL         \n");
        printf("===================================\n");
        printf("1 - Exibir todos os territórios\n");
        printf("2 - Simular ataque\n");
        printf("3 - Sair\n");
        printf("Escolha uma opção: ");
        scanf("%d", &opcao);
        limparBuffer();
        
        switch (opcao) {
            case 1:
                exibirTerritorios(mapa, n);
                break;
            case 2: {
                int atk, def;
                // Exibe a lista para auxiliar na escolha
                exibirTerritorios(mapa, n);
                printf("\n--- Escolha os territórios para o ataque ---\n");
                printf("Índice do território ATACANTE (1 a %d): ", n);
                scanf("%d", &atk);
                printf("Índice do território DEFENSOR (1 a %d): ", n);
                scanf("%d", &def);
                limparBuffer();
                
                // Validações
                if (atk < 1 || atk > n || def < 1 || def > n) {
                    printf("Índice inválido! Tente novamente.\n");
                    break;
                }
                if (atk == def) {
                    printf("Um território não pode atacar a si mesmo!\n");
                    break;
                }
                if (strcmp(mapa[atk-1].cor, mapa[def-1].cor) == 0) {
                    printf("Não é possível atacar um território da mesma cor (mesmo exército)!\n");
                    break;
                }
                if (mapa[atk-1].tropas <= 0) {
                    printf("O território atacante não tem tropas para atacar!\n");
                    break;
                }
                
                // Realiza o ataque (passagem por ponteiros)
                atacar(&mapa[atk-1], &mapa[def-1]);
                
                // Exibe a situação atualizada
                printf("\n--- Após o ataque ---\n");
                exibirTerritorios(mapa, n);
                break;
            }
            case 3:
                printf("Encerrando o programa...\n");
                break;
            default:
                printf("Opção inválida!\n");
        }
    } while (opcao != 3);
    
    // Libera a memória alocada
    liberarMemoria(mapa);
    
    return 0;
}

/*
 * Função: alocarMapa
 * ------------------
 * Aloca memória para um vetor de n estruturas Territorio usando malloc.
 * Retorna o ponteiro para o início do vetor ou NULL em caso de falha.
 */
struct Territorio* alocarMapa(int n) {
    struct Territorio* ptr = (struct Territorio*) malloc(n * sizeof(struct Territorio));
    return ptr;  // malloc retorna NULL se não conseguir alocar
}

/*
 * Função: cadastrarTerritorios
 * -----------------------------
 * Preenche os dados de cada território (nome, cor, tropas) via entrada do usuário.
 * Todos os acessos são feitos através de ponteiros.
 */
void cadastrarTerritorios(struct Territorio* mapa, int n) {
    printf("\n--- CADASTRO DOS TERRITÓRIOS ---\n");
    for (int i = 0; i < n; i++) {
        printf("\n--- Território %d ---\n", i + 1);
        printf("Digite o nome (sem espaços): ");
        scanf("%s", mapa[i].nome);  // string, não usa &
        printf("Digite a cor do exército (sem espaços): ");
        scanf("%s", mapa[i].cor);
        printf("Digite a quantidade de tropas: ");
        scanf("%d", &mapa[i].tropas);
        limparBuffer();
    }
}

/*
 * Função: exibirTerritorios
 * --------------------------
 * Mostra na tela todos os territórios com seus respectivos dados.
 */
void exibirTerritorios(struct Territorio* mapa, int n) {
    printf("\n======================================\n");
    printf("   TERRITÓRIOS CADASTRADOS (%d)       \n", n);
    printf("======================================\n");
    for (int i = 0; i < n; i++) {
        printf("\n----- Território %d -----\n", i + 1);
        printf("  Nome: %s\n", mapa[i].nome);
        printf("  Cor do exército: %s\n", mapa[i].cor);
        printf("  Tropas: %d\n", mapa[i].tropas);
        printf("------------------------\n");
    }
}

/*
 * Função: atacar
 * ---------------
 * Simula um ataque entre dois territórios.
 * Parâmetros: ponteiros para o território atacante e defensor.
 * Regras:
 *   - São rolados dois dados de 6 lados (rand % 6 + 1), um para cada lado.
 *   - Se o valor do atacante for maior que o do defensor:
 *       * O defensor muda de cor (passa a ter a cor do atacante)
 *       * As tropas do defensor são reduzidas à metade (divisão inteira)
 *   - Caso contrário (ataque <= defesa):
 *       * O atacante perde 1 tropa (se tiver pelo menos 1)
 */
void atacar(struct Territorio* atacante, struct Territorio* defensor) {
    int dadoAtacante = rand() % 6 + 1;
    int dadoDefensor = rand() % 6 + 1;
    
    printf("\n=== RESULTADO DO ATAQUE ===\n");
    printf("Atacante (%s) rolou: %d\n", atacante->nome, dadoAtacante);
    printf("Defensor (%s) rolou: %d\n", defensor->nome, dadoDefensor);
    
    if (dadoAtacante > dadoDefensor) {
        // Atacante vence
        printf("VITÓRIA DO ATACANTE! O território %s foi conquistado.\n", defensor->nome);
        // Altera a cor do defensor para a cor do atacante
        strcpy(defensor->cor, atacante->cor);
        // Reduz as tropas do defensor pela metade
        defensor->tropas /= 2;
        printf("Novo exército do defensor: %s\n", defensor->cor);
        printf("Tropas restantes no defensor: %d\n", defensor->tropas);
    } else {
        // Defensor vence (ou empate, considerado derrota do atacante)
        printf("DERROTA DO ATACANTE! O território %s não foi conquistado.\n", defensor->nome);
        // Atacante perde 1 tropa (se tiver)
        if (atacante->tropas > 0) {
            atacante->tropas -= 1;
        }
        printf("O atacante %s perdeu 1 tropa. Tropas restantes: %d\n", atacante->nome, atacante->tropas);
    }
}

/*
 * Função: liberarMemoria
 * -----------------------
 * Libera o bloco de memória apontado por mapa.
 */
void liberarMemoria(struct Territorio* mapa) {
    free(mapa);
}

/*
 * Função: limparBuffer
 * ---------------------
 * Lê caracteres do buffer de entrada até encontrar uma nova linha (ou EOF).
 * Utilizada para evitar que caracteres indesejados interfiram nas próximas leituras.
 */
void limparBuffer() {
    int c;
    while ((c = getchar()) != '\n' && c != EOF);
}
