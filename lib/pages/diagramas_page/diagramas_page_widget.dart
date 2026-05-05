import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'diagramas_page_model.dart';
export 'diagramas_page_model.dart';

class DiagramasPageWidget extends StatefulWidget {
  const DiagramasPageWidget({super.key});

  static String routeName = 'DiagramasPage';
  static String routePath = '/diagramasPage';

  @override
  State<DiagramasPageWidget> createState() => _DiagramasPageWidgetState();
}

class _DiagramasPageWidgetState extends State<DiagramasPageWidget> {
  late DiagramasPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DiagramasPageModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Widget _diagramCard({
    required String title,
    required String imagePath,
    required String explanation,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            blurRadius: 8,
            color: Color(0x22000000),
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.account_tree_rounded,
                color: Color(0xFF1B8F3A),
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: FlutterFlowTheme.of(context).titleMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                        ),
                        color: const Color(0xFF0F5132),
                        fontSize: 18,
                        letterSpacing: 0.0,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              imagePath,
              width: double.infinity,
              height: 230,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            explanation,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.inter(),
                  color: const Color(0xFF374151),
                  fontSize: 15,
                  letterSpacing: 0.0,
                  lineHeight: 1.5,
                ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: const Color(0xFFF5F7F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B8F3A),
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Diagramas',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                font: GoogleFonts.interTight(
                  fontWeight: FontWeight.bold,
                ),
                color: Colors.white,
                fontSize: 22,
                letterSpacing: 0.0,
              ),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: SafeArea(
        top: true,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 24, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  margin: const EdgeInsets.only(bottom: 22),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5EC),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFF1B8F3A),
                    ),
                  ),
                  child: Text(
                    'Esta tela apresenta os diagramas utilizados para representar a estrutura e o funcionamento do sistema proposto no TCC.',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(),
                          color: const Color(0xFF1F2933),
                          fontSize: 15,
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                  ),
                ),
                _diagramCard(
                  title: 'Diagrama de Caso de Uso',
                  imagePath: 'assets/images/diagrama_caso_uso.png',
                  explanation:
                      'O diagrama de caso de uso representa as principais interações entre o usuário e o sistema. Nele, o estudante pode acessar o chatbot, enviar perguntas, consultar informações acadêmicas e receber respostas com base nos documentos institucionais.',
                ),
                _diagramCard(
                  title: 'Diagrama de Classes',
                  imagePath: 'assets/images/diagrama_classes.png',
                  explanation:
                      'O diagrama de classes apresenta a estrutura básica do sistema, mostrando as principais entidades envolvidas, como usuário, pergunta, documento, resposta e histórico de interação.',
                ),
                FFButtonWidget(
                  onPressed: () async {
                    context.pushNamed('HomePage');
                  },
                  text: 'Voltar para a Tela Inicial',
                  icon: const Icon(
                    Icons.home_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 52,
                    color: const Color(0xFF1B8F3A),
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                          ),
                          color: Colors.white,
                          fontSize: 16,
                          letterSpacing: 0.0,
                        ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
