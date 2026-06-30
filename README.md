# Projeto Flutter - Desafios DIO

![Flutter](https://img.shields.io/badge/Flutter-3.44.4-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.12.2-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![DIO](https://img.shields.io/badge/DIO-Formação%20Flutter-8B5CF6?style=for-the-badge)

## Sobre o Projeto

Projeto desenvolvido como parte dos Desafios de Projeto da [Digital Innovation One (DIO)](https://www.dio.me/), na Formacao Flutter.

---

## Desafio 1 - Introducao ao Flutter

Primeiro modulo: instalar o Flutter, configurar o ambiente, criar um projeto e subir no GitHub.

- Instalar o Flutter SDK
- Configurar o Ambiente de Desenvolvimento
- Criar um Projeto Flutter
- Subir o Projeto no GitHub

---

## Desafio 2 - Calculadora IMC

Calculadora de Indice de Massa Corporal (IMC) com interface moderna e testes unitarios.

### Checklist do Desafio
- Criar classe Pessoa (Nome / Peso / Altura)
- Ler dados via interface (campos de entrada)
- Tratar excecoes (validacao de dados)
- Calcular IMC
- Printar na tela o resultado do calculo
- Testes unitarios (21 testes)

### Funcionalidades
- Interface moderna com tema escuro e Material Design 3
- Calculo de IMC com classificacao segundo a OMS
- Validacao completa de dados (nome, peso, altura)
- Tratamento de excecoes (ArgumentError, FormatException)
- Tabela de referencia da OMS integrada
- Animacoes suaves no resultado
- 21 testes unitarios cobrindo todos os cenarios

### Classificacao IMC (OMS)

| IMC | Classificacao |
|-----|---------------|
| < 16.0 | Magreza Grave |
| 16.0 - 16.9 | Magreza Moderada |
| 17.0 - 18.4 | Magreza Leve |
| 18.5 - 24.9 | Peso Normal |
| 25.0 - 29.9 | Sobrepeso |
| 30.0 - 34.9 | Obesidade Grau I |
| 35.0 - 39.9 | Obesidade Grau II |
| >= 40.0 | Obesidade Grau III |

---

## Tecnologias Utilizadas

| Tecnologia | Versao | Descricao |
|------------|--------|-----------|
| Flutter | 3.44.4 | Framework UI multiplataforma |
| Dart | 3.12.2 | Linguagem de programacao |
| Material Design 3 | - | Sistema de design do Google |

## Como Executar o Projeto

### Pre-requisitos
- Flutter SDK instalado (https://docs.flutter.dev/get-started/install)
- Um editor de codigo (VS Code, Android Studio, etc.)
- Emulador Android/iOS ou dispositivo fisico

### Passo a Passo

```bash
# Clone o repositorio
git clone https://github.com/GabrielRezendeCoelho/Projeto_Flutter.git

# Entre na pasta do projeto
cd Projeto_Flutter

# Instale as dependencias
flutter pub get

# Execute o projeto
flutter run

# Execute os testes
flutter test
```

## Estrutura do Projeto

```
Projeto_Flutter/
├── lib/
│   ├── main.dart                          # Tela principal + navegacao
│   ├── models/
│   │   └── pessoa.dart                    # Classe Pessoa (nome/peso/altura)
│   └── screens/
│       └── imc_calculator_screen.dart     # Tela da calculadora IMC
├── test/
│   └── imc_test.dart                      # Testes unitarios (21 testes)
├── android/
├── ios/
├── web/
├── windows/
├── pubspec.yaml
└── README.md
```

## Testes

O projeto inclui 21 testes unitarios cobrindo:

| Grupo | Testes | Descricao |
|-------|--------|-----------|
| Criacao de Pessoa | 9 | Validacao de nome, peso e altura |
| Calculo do IMC | 3 | Verificacao da formula com valores reais |
| Classificacao IMC | 8 | Todas as faixas da OMS |
| toString | 1 | Representacao textual |

```bash
# Rodar todos os testes
flutter test

# Rodar apenas testes do IMC
flutter test test/imc_test.dart
```

## Autor

Gabriel Rezende Coelho

- GitHub: https://github.com/GabrielRezendeCoelho

## Licenca

Este projeto esta sob a licenca MIT.

---

Projeto desenvolvido durante a Formacao Flutter da DIO (https://www.dio.me/)
