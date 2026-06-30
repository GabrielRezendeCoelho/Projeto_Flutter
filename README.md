# 🚀 Projeto Flutter - Desafios DIO

[![Flutter](https://img.shields.io/badge/Flutter-3.44.4-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.12.2-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![DIO](https://img.shields.io/badge/DIO-Formação%20Flutter-8B5CF6?style=for-the-badge)](https://www.dio.me/)
[![Testes](https://img.shields.io/badge/Testes-21%20passed-00BFA5?style=for-the-badge&logo=checkmarx&logoColor=white)]()

## 📋 Sobre o Projeto

Projeto desenvolvido como parte dos **Desafios de Projeto** da [Digital Innovation One (DIO)](https://www.dio.me/), na **Formação Flutter**.

---

## 📌 Desafio 1 — Introdução ao Flutter

Primeiro módulo: instalar o Flutter, configurar o ambiente, criar um projeto e subir no GitHub.

- ✅ Instalar o Flutter SDK
- ✅ Configurar o Ambiente de Desenvolvimento
- ✅ Criar um Projeto Flutter
- ✅ Subir o Projeto no GitHub

---

## 📌 Desafio 2 — Calculadora IMC

Calculadora de **Índice de Massa Corporal (IMC)** com interface moderna e testes unitários.

### Checklist do Desafio
- ✅ Criar classe `Pessoa` (Nome / Peso / Altura)
- ✅ Ler dados via interface (campos de entrada)
- ✅ Tratar exceções (validação de dados)
- ✅ Calcular IMC
- ✅ Printar na tela o resultado do cálculo
- ✅ Testes unitários (21 testes)

### Funcionalidades
- 🎨 Interface moderna com tema escuro e Material Design 3
- 📊 Cálculo de IMC com classificação segundo a OMS
- ✅ Validação completa de dados (nome, peso, altura)
- 🚨 Tratamento de exceções (`ArgumentError`, `FormatException`)
- 📋 Tabela de referência da OMS integrada
- 🎬 Animações suaves (fade in do resultado)
- 🧪 21 testes unitários cobrindo todos os cenários

### Classificação IMC (OMS)

| IMC | Classificação |
|-----|---------------|
| < 16.0 | Magreza Grave |
| 16.0 - 16.9 | Magreza Moderada |
| 17.0 - 18.4 | Magreza Leve |
| 18.5 - 24.9 | **Peso Normal** |
| 25.0 - 29.9 | Sobrepeso |
| 30.0 - 34.9 | Obesidade Grau I |
| 35.0 - 39.9 | Obesidade Grau II |
| ≥ 40.0 | Obesidade Grau III |

---

## 🛠️ Tecnologias Utilizadas

| Tecnologia | Versão | Descrição |
|------------|--------|-----------|
| **Flutter** | 3.44.4 | Framework UI multiplataforma |
| **Dart** | 3.12.2 | Linguagem de programação |
| **Material Design 3** | - | Sistema de design do Google |

## 📦 Como Executar o Projeto

### Pré-requisitos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado
- Um editor de código (VS Code, Android Studio, etc.)
- Emulador Android/iOS ou dispositivo físico

### Passo a Passo

```bash
# Clone o repositório
git clone https://github.com/GabrielRezendeCoelho/Projeto_Flutter.git

# Entre na pasta do projeto
cd Projeto_Flutter

# Instale as dependências
flutter pub get

# Execute o projeto
flutter run

# Execute os testes
flutter test
```

## 📁 Estrutura do Projeto

```
Projeto_Flutter/
├── lib/
│   ├── main.dart                          # Tela principal + navegação
│   ├── models/
│   │   └── pessoa.dart                    # Classe Pessoa (nome/peso/altura)
│   └── screens/
│       └── imc_calculator_screen.dart     # Tela da calculadora IMC
├── test/
│   └── imc_test.dart                      # Testes unitários (21 testes)
├── android/                               # Configurações Android
├── ios/                                   # Configurações iOS
├── web/                                   # Configurações Web
├── windows/                               # Configurações Windows
├── pubspec.yaml                           # Dependências do projeto
└── README.md                              # Documentação
```

## 🧪 Testes

O projeto inclui **21 testes unitários** cobrindo:

| Grupo | Testes | Descrição |
|-------|--------|-----------|
| Criação de Pessoa | 9 | Validação de nome, peso e altura |
| Cálculo do IMC | 3 | Verificação da fórmula com valores reais |
| Classificação IMC | 8 | Todas as faixas da OMS |
| toString | 1 | Representação textual |

```bash
# Rodar todos os testes
flutter test

# Rodar apenas testes do IMC
flutter test test/imc_test.dart
```

## 👨‍💻 Autor

**Gabriel Rezende Coelho**

- GitHub: [@GabrielRezendeCoelho](https://github.com/GabrielRezendeCoelho)

## 📝 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

---

> Projeto desenvolvido durante a **Formação Flutter** da [DIO](https://www.dio.me/) 💜
