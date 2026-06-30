import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_flutter/models/pessoa.dart';

void main() {
  group('Classe Pessoa - Criação', () {
    test('deve criar uma pessoa com dados válidos', () {
      final pessoa = Pessoa(nome: 'Gabriel', peso: 75.0, altura: 1.75);
      expect(pessoa.nome, 'Gabriel');
      expect(pessoa.peso, 75.0);
      expect(pessoa.altura, 1.75);
    });

    test('deve lançar erro com nome vazio', () {
      expect(
        () => Pessoa(nome: '', peso: 75.0, altura: 1.75),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve lançar erro com nome apenas espaços', () {
      expect(
        () => Pessoa(nome: '   ', peso: 75.0, altura: 1.75),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve lançar erro com peso zero', () {
      expect(
        () => Pessoa(nome: 'Gabriel', peso: 0, altura: 1.75),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve lançar erro com peso negativo', () {
      expect(
        () => Pessoa(nome: 'Gabriel', peso: -10, altura: 1.75),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve lançar erro com peso acima de 500 kg', () {
      expect(
        () => Pessoa(nome: 'Gabriel', peso: 501, altura: 1.75),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve lançar erro com altura zero', () {
      expect(
        () => Pessoa(nome: 'Gabriel', peso: 75.0, altura: 0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve lançar erro com altura negativa', () {
      expect(
        () => Pessoa(nome: 'Gabriel', peso: 75.0, altura: -1.75),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve lançar erro com altura acima de 3.0 m', () {
      expect(
        () => Pessoa(nome: 'Gabriel', peso: 75.0, altura: 3.1),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('Cálculo do IMC', () {
    test('deve calcular IMC corretamente para peso 75 e altura 1.75', () {
      final pessoa = Pessoa(nome: 'Gabriel', peso: 75.0, altura: 1.75);
      final imc = pessoa.calcularIMC();
      // IMC = 75 / (1.75 * 1.75) = 75 / 3.0625 ≈ 24.49
      expect(imc, closeTo(24.49, 0.01));
    });

    test('deve calcular IMC corretamente para peso 50 e altura 1.60', () {
      final pessoa = Pessoa(nome: 'Maria', peso: 50.0, altura: 1.60);
      final imc = pessoa.calcularIMC();
      // IMC = 50 / (1.60 * 1.60) = 50 / 2.56 ≈ 19.53
      expect(imc, closeTo(19.53, 0.01));
    });

    test('deve calcular IMC corretamente para peso 100 e altura 1.80', () {
      final pessoa = Pessoa(nome: 'João', peso: 100.0, altura: 1.80);
      final imc = pessoa.calcularIMC();
      // IMC = 100 / (1.80 * 1.80) = 100 / 3.24 ≈ 30.86
      expect(imc, closeTo(30.86, 0.01));
    });
  });

  group('Classificação do IMC', () {
    test('deve classificar como Magreza Grave (IMC < 16)', () {
      // Peso 35, Altura 1.70 → IMC ≈ 12.11
      final pessoa = Pessoa(nome: 'Teste', peso: 35.0, altura: 1.70);
      expect(pessoa.classificacaoIMC(), 'Magreza Grave');
    });

    test('deve classificar como Magreza Moderada (16 <= IMC < 17)', () {
      // Peso 46, Altura 1.70 → IMC ≈ 15.92 → preciso ajustar
      // Peso 47, Altura 1.70 → IMC ≈ 16.26
      final pessoa = Pessoa(nome: 'Teste', peso: 47.0, altura: 1.70);
      expect(pessoa.classificacaoIMC(), 'Magreza Moderada');
    });

    test('deve classificar como Magreza Leve (17 <= IMC < 18.5)', () {
      // Peso 50, Altura 1.70 → IMC ≈ 17.30
      final pessoa = Pessoa(nome: 'Teste', peso: 50.0, altura: 1.70);
      expect(pessoa.classificacaoIMC(), 'Magreza Leve');
    });

    test('deve classificar como Peso Normal (18.5 <= IMC < 25)', () {
      final pessoa = Pessoa(nome: 'Teste', peso: 70.0, altura: 1.75);
      expect(pessoa.classificacaoIMC(), 'Peso Normal');
    });

    test('deve classificar como Sobrepeso (25 <= IMC < 30)', () {
      final pessoa = Pessoa(nome: 'Teste', peso: 85.0, altura: 1.75);
      expect(pessoa.classificacaoIMC(), 'Sobrepeso');
    });

    test('deve classificar como Obesidade Grau I (30 <= IMC < 35)', () {
      final pessoa = Pessoa(nome: 'Teste', peso: 100.0, altura: 1.75);
      expect(pessoa.classificacaoIMC(), 'Obesidade Grau I');
    });

    test('deve classificar como Obesidade Grau II (35 <= IMC < 40)', () {
      final pessoa = Pessoa(nome: 'Teste', peso: 115.0, altura: 1.75);
      expect(pessoa.classificacaoIMC(), 'Obesidade Grau II');
    });

    test('deve classificar como Obesidade Grau III (IMC >= 40)', () {
      final pessoa = Pessoa(nome: 'Teste', peso: 130.0, altura: 1.75);
      expect(pessoa.classificacaoIMC(), 'Obesidade Grau III');
    });
  });

  group('toString', () {
    test('deve retornar representação legível da pessoa', () {
      final pessoa = Pessoa(nome: 'Gabriel', peso: 75.0, altura: 1.75);
      final str = pessoa.toString();
      expect(str, contains('Gabriel'));
      expect(str, contains('75.0'));
      expect(str, contains('1.75'));
      expect(str, contains('IMC'));
    });
  });
}
