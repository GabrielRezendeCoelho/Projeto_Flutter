/// Classe que representa uma Pessoa com nome, peso e altura.
///
/// Utilizada para calcular o IMC (Índice de Massa Corporal).
class Pessoa {
  final String nome;
  final double peso;
  final double altura;

  /// Cria uma instância de [Pessoa].
  ///
  /// Lança [ArgumentError] se os valores forem inválidos.
  Pessoa({
    required this.nome,
    required this.peso,
    required this.altura,
  }) {
    _validar();
  }

  /// Valida os dados da pessoa.
  void _validar() {
    if (nome.trim().isEmpty) {
      throw ArgumentError('O nome não pode ser vazio.');
    }
    if (peso <= 0) {
      throw ArgumentError('O peso deve ser maior que zero. Valor recebido: $peso');
    }
    if (peso > 500) {
      throw ArgumentError('O peso informado parece inválido: $peso kg');
    }
    if (altura <= 0) {
      throw ArgumentError('A altura deve ser maior que zero. Valor recebido: $altura');
    }
    if (altura > 3.0) {
      throw ArgumentError('A altura informada parece inválida: $altura m');
    }
  }

  /// Calcula o IMC (Índice de Massa Corporal).
  ///
  /// Fórmula: IMC = peso / (altura * altura)
  double calcularIMC() {
    return peso / (altura * altura);
  }

  /// Retorna a classificação do IMC de acordo com a OMS.
  String classificacaoIMC() {
    final imc = calcularIMC();

    if (imc < 16.0) {
      return 'Magreza Grave';
    } else if (imc < 17.0) {
      return 'Magreza Moderada';
    } else if (imc < 18.5) {
      return 'Magreza Leve';
    } else if (imc < 25.0) {
      return 'Peso Normal';
    } else if (imc < 30.0) {
      return 'Sobrepeso';
    } else if (imc < 35.0) {
      return 'Obesidade Grau I';
    } else if (imc < 40.0) {
      return 'Obesidade Grau II';
    } else {
      return 'Obesidade Grau III';
    }
  }

  @override
  String toString() {
    return 'Pessoa(nome: $nome, peso: $peso kg, altura: $altura m, '
        'IMC: ${calcularIMC().toStringAsFixed(2)})';
  }
}
