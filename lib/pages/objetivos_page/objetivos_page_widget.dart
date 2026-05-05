import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'objetivos_page_model.dart';
export 'objetivos_page_model.dart';

class ObjetivosPageWidget extends StatefulWidget {
  const ObjetivosPageWidget({super.key});

  static String routeName = 'ObjetivosPage';
  static String routePath = '/objetivosPage';

  @override
  State<ObjetivosPageWidget> createState() => _ObjetivosPageWidgetState();
}

class _ObjetivosPageWidgetState extends State<ObjetivosPageWidget> {
  late ObjetivosPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ObjetivosPageModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Widget _sectionCard({
    required String title,
    required String content,
    IconData icon = Icons.info_outline_rounded,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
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
              Icon(
                icon,
                color: const Color(0xFF1B8F3A),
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
          const SizedBox(height: 12),
          Text(
            content,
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

  Widget _objectiveItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: Color(0xFF1B8F3A),
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(),
                    color: const Color(0xFF374151),
                    fontSize: 15,
                    letterSpacing: 0.0,
                    lineHeight: 1.4,
                  ),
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
          'Objetivos',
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
                _sectionCard(
                  title: 'Descrição Geral do Projeto',
                  icon: Icons.chat_bubble_outline_rounded,
                  content:
                      'O projeto consiste no desenvolvimento de um chatbot acadêmico-administrativo baseado em documentos institucionais do IFPR – Campus Paranavaí. A proposta é criar um protótipo capaz de responder dúvidas dos estudantes com base em materiais públicos, como regulamentos, calendários acadêmicos e orientações institucionais.',
                ),
                _sectionCard(
                  title: 'Objetivo Geral',
                  icon: Icons.flag_rounded,
                  content:
                      'Desenvolver um protótipo de chatbot baseado em documentos institucionais para facilitar o acesso a informações acadêmico-administrativas no IFPR – Campus Paranavaí.',
                ),
                Container(
                  width: double.infinity,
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
                            Icons.list_alt_rounded,
                            color: Color(0xFF1B8F3A),
                            size: 24,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Objetivos Específicos',
                            style: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  color: const Color(0xFF0F5132),
                                  fontSize: 18,
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _objectiveItem(
                        'Identificar documentos institucionais relevantes para o atendimento acadêmico-administrativo.',
                      ),
                      _objectiveItem(
                        'Desenvolver uma interface simples e acessível para consulta de informações.',
                      ),
                      _objectiveItem(
                        'Utilizar mecanismos de busca textual para localizar informações nos documentos.',
                      ),
                      _objectiveItem(
                        'Integrar recursos de inteligência artificial para formular respostas em linguagem natural.',
                      ),
                      _objectiveItem(
                        'Definir limites éticos e funcionais para o uso do chatbot.',
                      ),
                      _objectiveItem(
                        'Avaliar o funcionamento do protótipo com base em testes e feedback dos usuários.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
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
