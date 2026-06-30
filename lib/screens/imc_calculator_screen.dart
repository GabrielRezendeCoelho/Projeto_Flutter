import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/pessoa.dart';

class ImcCalculatorScreen extends StatefulWidget {
  const ImcCalculatorScreen({super.key});

  @override
  State<ImcCalculatorScreen> createState() => _ImcCalculatorScreenState();
}

class _ImcCalculatorScreenState extends State<ImcCalculatorScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();

  String? _resultado;
  String? _classificacao;
  double? _imcValor;
  String? _erroMsg;
  bool _mostrarResultado = false;

  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _pesoController.dispose();
    _alturaController.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _calcularIMC() {
    setState(() {
      _erroMsg = null;
      _mostrarResultado = false;
    });

    if (!_formKey.currentState!.validate()) return;

    try {
      final nome = _nomeController.text.trim();
      final peso = double.parse(_pesoController.text.replaceAll(',', '.'));
      final altura = double.parse(_alturaController.text.replaceAll(',', '.'));

      final pessoa = Pessoa(nome: nome, peso: peso, altura: altura);
      final imc = pessoa.calcularIMC();
      final classificacao = pessoa.classificacaoIMC();

      setState(() {
        _imcValor = imc;
        _resultado = '${pessoa.nome}, seu IMC é ${imc.toStringAsFixed(2)}';
        _classificacao = classificacao;
        _mostrarResultado = true;
        _erroMsg = null;
      });

      _animController.reset();
      _animController.forward();

      // Printar na tela o resultado do cálculo (também no console/terminal)
      debugPrint('===== RESULTADO IMC =====');
      debugPrint('Nome: ${pessoa.nome}');
      debugPrint('Peso: ${pessoa.peso} kg');
      debugPrint('Altura: ${pessoa.altura} m');
      debugPrint('IMC: ${imc.toStringAsFixed(2)}');
      debugPrint('Classificação: $classificacao');
      debugPrint('=========================');
    } on ArgumentError catch (e) {
      setState(() {
        _erroMsg = e.message.toString();
        _mostrarResultado = false;
      });
    } on FormatException {
      setState(() {
        _erroMsg = 'Por favor, insira valores numéricos válidos.';
        _mostrarResultado = false;
      });
    } catch (e) {
      setState(() {
        _erroMsg = 'Erro inesperado: $e';
        _mostrarResultado = false;
      });
    }
  }

  void _limpar() {
    _nomeController.clear();
    _pesoController.clear();
    _alturaController.clear();
    setState(() {
      _resultado = null;
      _classificacao = null;
      _imcValor = null;
      _erroMsg = null;
      _mostrarResultado = false;
    });
  }

  Color _getCorIMC() {
    if (_imcValor == null) return const Color(0xFF6C63FF);
    if (_imcValor! < 18.5) return const Color(0xFF42A5F5);
    if (_imcValor! < 25.0) return const Color(0xFF66BB6A);
    if (_imcValor! < 30.0) return const Color(0xFFFFA726);
    if (_imcValor! < 35.0) return const Color(0xFFEF5350);
    return const Color(0xFFD32F2F);
  }

  IconData _getIconeIMC() {
    if (_imcValor == null) return Icons.monitor_weight_outlined;
    if (_imcValor! < 18.5) return Icons.trending_down;
    if (_imcValor! < 25.0) return Icons.check_circle_outline;
    if (_imcValor! < 30.0) return Icons.warning_amber_rounded;
    return Icons.error_outline;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0D0D2B),
              Color(0xFF1A1A3E),
              Color(0xFF2D1B69),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_ios,
                            color: Colors.white),
                      ),
                      const Expanded(
                        child: Text(
                          'Calculadora IMC',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Índice de Massa Corporal',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Ícone central
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          _getCorIMC(),
                          _getCorIMC().withValues(alpha: 0.6),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: _getCorIMC().withValues(alpha: 0.3),
                          blurRadius: 20,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: Icon(
                      _getIconeIMC(),
                      size: 40,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Campo Nome
                  _buildTextField(
                    controller: _nomeController,
                    label: 'Nome',
                    icon: Icons.person_outline,
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Informe o nome';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // Campo Peso
                  _buildTextField(
                    controller: _pesoController,
                    label: 'Peso (kg)',
                    icon: Icons.monitor_weight_outlined,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                          RegExp(r'[\d.,]')),
                    ],
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Informe o peso';
                      }
                      final peso =
                          double.tryParse(value.replaceAll(',', '.'));
                      if (peso == null || peso <= 0) {
                        return 'Peso inválido';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // Campo Altura
                  _buildTextField(
                    controller: _alturaController,
                    label: 'Altura (m) — ex: 1.75',
                    icon: Icons.height,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                          RegExp(r'[\d.,]')),
                    ],
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Informe a altura';
                      }
                      final altura =
                          double.tryParse(value.replaceAll(',', '.'));
                      if (altura == null || altura <= 0) {
                        return 'Altura inválida';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 24),

                  // Erro
                  if (_erroMsg != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.red.withValues(alpha: 0.15),
                        border: Border.all(
                          color: Colors.red.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline,
                              color: Colors.redAccent, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _erroMsg!,
                              style: const TextStyle(
                                  color: Colors.redAccent, fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),

                  if (_erroMsg != null) const SizedBox(height: 16),

                  // Botões
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _calcularIMC,
                          icon: const Icon(Icons.calculate),
                          label: const Text('Calcular'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6C63FF),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: _limpar,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.white.withValues(alpha: 0.1),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Icon(Icons.refresh),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Resultado
                  if (_mostrarResultado)
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              _getCorIMC().withValues(alpha: 0.2),
                              _getCorIMC().withValues(alpha: 0.05),
                            ],
                          ),
                          border: Border.all(
                            color: _getCorIMC().withValues(alpha: 0.4),
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              _getIconeIMC(),
                              size: 48,
                              color: _getCorIMC(),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _imcValor!.toStringAsFixed(1),
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: _getCorIMC(),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: _getCorIMC().withValues(alpha: 0.2),
                              ),
                              child: Text(
                                _classificacao!,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: _getCorIMC(),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _resultado!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 24),

                  // Tabela de referência
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white.withValues(alpha: 0.05),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info_outline,
                                color: Colors.white.withValues(alpha: 0.7),
                                size: 18),
                            const SizedBox(width: 8),
                            Text(
                              'Tabela de Referência (OMS)',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildTabelaRow('< 18.5', 'Abaixo do peso',
                            const Color(0xFF42A5F5)),
                        _buildTabelaRow('18.5 - 24.9', 'Peso normal',
                            const Color(0xFF66BB6A)),
                        _buildTabelaRow('25.0 - 29.9', 'Sobrepeso',
                            const Color(0xFFFFA726)),
                        _buildTabelaRow('30.0 - 34.9', 'Obesidade I',
                            const Color(0xFFEF5350)),
                        _buildTabelaRow('≥ 35.0', 'Obesidade II/III',
                            const Color(0xFFD32F2F)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required TextInputType keyboardType,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
        prefixIcon: Icon(icon, color: const Color(0xFF6C63FF)),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.07),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: Color(0xFF6C63FF), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
      ),
    );
  }

  Widget _buildTabelaRow(String faixa, String classificacao, Color cor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: cor,
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 100,
            child: Text(
              faixa,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white.withValues(alpha: 0.6),
                fontFamily: 'monospace',
              ),
            ),
          ),
          Text(
            classificacao,
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
