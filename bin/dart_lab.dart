// Imports via package: apontam para arquivos dentro de lib/ (definidos no pubspec.yaml).
import 'package:dart_lab/filtros_tarefa.dart';
import 'package:dart_lab/tarefa.dart';

// Ponto de entrada obrigatório para executar com `dart run`.
void main() {
  // Lista tipada de Tarefa (inferência de tipo pelo Dart).
  final tarefas = [
    Tarefa(id: 1, titulo: 'Estudar where', prioridade: PrioridadeTarefa.alta),
    Tarefa(
      id: 2,
      titulo: 'Configurar VS Code',
      prioridade: PrioridadeTarefa.media,
      concluida: true,
    ),
    Tarefa(id: 3, titulo: 'Ler docs de Dart', prioridade: PrioridadeTarefa.baixa),
  ];

  // Passa uma função anônima (arrow function) como callback de filtro.
  final altas = filtrarTarefas(
    tarefas,
    (t) => t.prioridade == PrioridadeTarefa.alta,
  );

  // Gera apenas os resumos das tarefas pendentes.
  final pendentesResumo = extrairResumoTarefas(tarefas);

  print('Altas: $altas');
  print('Pendentes: $pendentesResumo');

  // Dispara um callback para cada tarefa pendente; no Flutter, isso equivale a um onTap/onPressed.
  executarEmSelecionadas(
    tarefas,
    (t) => !t.concluida,
    (t) => print('Ação disparada para: ${t.titulo}'),
  );
}