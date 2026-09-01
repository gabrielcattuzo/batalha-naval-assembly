<div align="center">

# 🚢 Batalha Naval em Assembly x86

### Implementação em baixo nível do clássico jogo Batalha Naval utilizando Assembly x86

<p>
  <img src="https://img.shields.io/badge/Assembly-x86-6E4C13?style=for-the-badge&logo=intel&logoColor=white" />
  <img src="https://img.shields.io/badge/Arquitetura-16--bit-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Plataforma-DOS-black?style=for-the-badge" />
</p>

</div>

---

## 📖 Sobre o Projeto

Este repositório contém uma implementação em baixo nível do clássico jogo **Batalha Naval**, desenvolvida em **Assembly x86**.

O projeto foi criado com o objetivo de explorar conceitos fundamentais de arquitetura de computadores e programação em baixo nível, incluindo manipulação de memória, registradores, laços de repetição, saltos condicionais, procedimentos, matrizes e entrada de dados por meio de interrupções do DOS.

O jogo é executado inteiramente no terminal e permite que o jogador selecione posições em um tabuleiro **10×10** enquanto tenta encontrar todas as embarcações escondidas.

---

## 🎯 Objetivos do Projeto

O principal objetivo deste projeto é praticar programação próxima ao hardware e compreender como estruturas comuns de programação são representadas em Assembly.

Entre os principais conceitos trabalhados estão:

* registradores da CPU;
* endereçamento de memória;
* vetores e matrizes;
* laços de repetição;
* saltos condicionais;
* procedimentos;
* uso da pilha;
* conversão ASCII;
* entrada pelo teclado;
* saída no terminal;
* interrupções do DOS;
* gerenciamento do estado do jogo.

---

## 🎮 Funcionamento do Jogo

Ao iniciar o programa, o jogador recebe uma mensagem de introdução e escolhe uma das matrizes disponíveis.

O projeto possui **três matrizes 10×10 predefinidas**, cada uma com uma distribuição diferente de embarcações.

Em seguida, o jogador informa as coordenadas utilizando:

```text
Linha:  0 - 9
Coluna: 0 - 9
```

A cada tentativa, o programa calcula a posição correspondente dentro da matriz e verifica se existe uma embarcação naquela coordenada.

O tabuleiro visível é atualizado de acordo com o resultado.

```text
O = Acerto
X = Erro
_ = Posição ainda não revelada
```

O jogo continua até que o jogador utilize todas as tentativas, escolha encerrar ou consiga destruir todas as embarcações.

---

## 🧠 Lógica Interna

O tabuleiro é representado por uma sequência de **100 posições**, correspondente a uma matriz 10×10.

A posição escolhida pelo jogador é calculada por meio da expressão:

```text
posição = linha × 10 + coluna
```

Em Assembly, esse cálculo permite acessar diretamente a posição correspondente na memória.

Uma representação simplificada do fluxo é:

```text
Jogador informa a linha
        │
        ▼
Jogador informa a coluna
        │
        ▼
Calcula a posição na matriz
        │
        ▼
Verifica a posição selecionada
        │
        ├── Embarcação encontrada ──► O
        │
        └── Posição vazia ──────────► X
        │
        ▼
Atualiza o tabuleiro
        │
        ▼
Verifica vitória / tentativas restantes
```

---

## 🗺️ Matrizes do Jogo

O programa possui três matrizes predefinidas:

```text
MATRIZ0
MATRIZ1
MATRIZ2
```

Cada matriz contém **100 valores**.

```text
1 = Posição com embarcação
0 = Posição vazia
```

Antes do início da partida, uma dessas matrizes é copiada para a matriz ativa do jogo.

Essa abordagem permite manter diferentes configurações de tabuleiro utilizando a mesma lógica principal.

---

## ⚙️ Principais Procedimentos

O programa é dividido em diversos procedimentos responsáveis por diferentes partes do jogo.

| Procedimento         | Responsabilidade                               |
| -------------------- | ---------------------------------------------- |
| `exibe_boas_vindas`  | Exibe as mensagens iniciais                    |
| `pergunta_matriz`    | Solicita a escolha da matriz                   |
| `le_e_valida_matriz` | Valida a matriz selecionada                    |
| `copia_matriz`       | Copia a matriz escolhida para a matriz ativa   |
| `pede_linha`         | Solicita a linha do ataque                     |
| `pede_coluna`        | Solicita a coluna do ataque                    |
| `verifica_tentativa` | Verifica se o jogador acertou uma embarcação   |
| `pergunta_continuar` | Pergunta se o jogador deseja continuar         |
| `imprime_matriz`     | Exibe a matriz                                 |
| `imprime_tabuleiro`  | Exibe o estado atual do tabuleiro              |
| `imprime_mensagem`   | Exibe mensagens utilizando interrupções do DOS |

---

## 💾 Interrupções do DOS

O projeto utiliza a interrupção **`INT 21h`** para realizar operações de entrada e saída.

Por exemplo:

```asm
mov ah, 01h
int 21h
```

é utilizada para ler um caractere do teclado.

Para exibir textos:

```asm
mov ah, 09h
int 21h
```

E para exibir caracteres individuais:

```asm
mov ah, 02h
int 21h
```

Essas operações demonstram como entrada e saída podem ser realizadas sem as abstrações fornecidas por linguagens de alto nível.

---

## 📂 Estrutura do Repositório

```text
batalha-naval-assembly/
│
├── JogoBatalhaNaval-1.asm
├── Projeto Batalha Naval-1.docx
└── README.md
```

### `JogoBatalhaNaval-1.asm`

Arquivo principal contendo a implementação completa do jogo.

### `Projeto Batalha Naval-1.docx`

Documento com informações adicionais relacionadas ao desenvolvimento e à especificação do projeto.

---

## 🛠️ Tecnologias Utilizadas

<div align="center">

| Tecnologia            | Utilização                   |
| --------------------- | ---------------------------- |
| **Assembly x86**      | Linguagem principal          |
| **x86 16-bit**        | Arquitetura utilizada        |
| **Interrupções DOS**  | Entrada e saída              |
| **Sintaxe MASM/TASM** | Estrutura do código Assembly |

</div>

---

## ▶️ Como Executar

Como o programa utiliza **Assembly x86 de 16 bits e interrupções do DOS**, é necessário executá-lo em um ambiente compatível.

Algumas opções incluem:

* MASM;
* TASM;
* DOSBox com ferramentas de Assembly;
* outro ambiente compatível com x86 16-bit.

Após montar e linkar o código-fonte, basta executar o arquivo gerado dentro do ambiente compatível.

---

## 📚 Conceitos Praticados

O projeto permite visualizar como estruturas comuns de linguagens de alto nível são implementadas em Assembly.

```text
Conceito de alto nível      Implementação em Assembly

Variáveis               →   Posições de memória
Vetores / Matrizes      →   Memória sequencial
Funções                 →   Procedimentos + CALL/RET
If / Else               →   CMP + saltos condicionais
Laços                   →   JMP / LOOP
Entrada                 →   INT 21h
Saída                   →   INT 21h
Coordenadas             →   Operações aritméticas + offset
Estado do jogo          →   Variáveis armazenadas em memória
```

O projeto demonstra como operações simples em linguagens de alto nível exigem controle explícito de registradores, memória e fluxo de execução quando implementadas em Assembly.

---

## 🎓 Finalidade Acadêmica

Este projeto foi desenvolvido com foco no estudo de **programação em baixo nível e arquitetura de computadores**, permitindo compreender melhor como o software interage com o processador.

A implementação trabalha diretamente com registradores, memória, saltos, procedimentos e interrupções, sem depender das abstrações oferecidas por linguagens de alto nível.

---

## 👨‍💻 Autor

<div align="center">

### Gabriel Cattuzo

Estudante de Engenharia de Computação na **PUC-Campinas**

[![GitHub](https://img.shields.io/badge/GitHub-gabrielcattuzo-181717?style=for-the-badge\&logo=github\&logoColor=white)](https://github.com/gabrielcattuzo)

[![Website](https://img.shields.io/badge/Website-cattuzo.com-4285F4?style=for-the-badge\&logo=google-chrome\&logoColor=white)](https://cattuzo.com)

</div>
