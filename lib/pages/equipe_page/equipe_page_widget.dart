import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'equipe_page_model.dart';
export 'equipe_page_model.dart';

class EquipePageWidget extends StatefulWidget {
  const EquipePageWidget({super.key});

  static String routeName = 'EquipePage';
  static String routePath = '/equipePage';

  @override
  State<EquipePageWidget> createState() => _EquipePageWidgetState();
}

class _EquipePageWidgetState extends State<EquipePageWidget> {
  late EquipePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EquipePageModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Widget _memberCard({
    required String imagePath,
    required String name,
    required String role,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipOval(
            child: Image.asset(
              imagePath,
              width: 82,
              height: 82,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: FlutterFlowTheme.of(context).titleMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                        ),
                        color: const Color(0xFF0F5132),
                        fontSize: 17,
                        letterSpacing: 0.0,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  role,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(),
                        color: const Color(0xFF374151),
                        fontSize: 14,
                        letterSpacing: 0.0,
                        lineHeight: 1.4,
                      ),
                ),
              ],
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
          'Equipe',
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
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5EC),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFF1B8F3A),
                    ),
                  ),
                  child: Text(
                    'Este projeto está sendo desenvolvido como parte do Trabalho de Conclusão de Curso do Curso Técnico em Informática Integrado ao Ensino Médio do IFPR – Campus Paranavaí.',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(),
                          color: const Color(0xFF1F2933),
                          fontSize: 15,
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'Integrantes',
                  style: FlutterFlowTheme.of(context).titleLarge.override(
                        font: GoogleFonts.interTight(
                          fontWeight: FontWeight.bold,
                        ),
                        color: const Color(0xFF0F5132),
                        fontSize: 22,
                        letterSpacing: 0.0,
                      ),
                ),
                const SizedBox(height: 16),
                _memberCard(
                  imagePath: 'assets/images/jair.png',
                  name: 'Jair Augusto Dério Boeing',
                  role:
                      'Desenvolvimento, pesquisa, documentação e prototipação do sistema.',
                ),
                _memberCard(
                  imagePath: 'assets/images/vitor.png',
                  name: 'Vitor Hugo de Oliveira Morgante',
                  role:
                      'Desenvolvimento, pesquisa, documentação e apoio na estruturação do projeto.',
                ),
                const SizedBox(height: 12),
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
