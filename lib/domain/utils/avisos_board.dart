import 'package:flutter/foundation.dart';

/// Sube cada vez que llega un aviso de Legacy Board (`type: board_envio`): el
/// comité aprobó o rechazó un formulario.
///
/// La pantalla del formulario lo escucha para volver a pedir su estado. Sin
/// esto, la que ya estaba abierta seguía mostrando el estado de antes: el
/// 2026-12-07, tras rechazar una postulación, tocar la notificación abría
/// encima una pantalla nueva con «No aprobada» y, al volver atrás, la de
/// debajo seguía diciendo «Aprobada».
final ValueNotifier<int> avisosBoard = ValueNotifier<int>(0);

/// Si los datos de una notificación son de Legacy Board.
bool esAvisoBoard(Map<String, dynamic> datos) =>
    datos['type']?.toString() == 'board_envio';

/// Avisa a la pantalla del formulario, si está abierta, de que su estado
/// cambió en el servidor.
void avisarCambioBoard(Map<String, dynamic> datos) {
  if (esAvisoBoard(datos)) avisosBoard.value++;
}
