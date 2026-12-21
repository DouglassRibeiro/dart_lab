// Import relativo dentro da mesma pasta lib/ para acessar a classe Tarefa.
import 'tarefa.dart';

// typedef cria um "apelido" para um tipo de função.
// Aqui: uma função que recebe uma Tarefa e devolve true/false (critério de filtro).
typedef PredicadoTarefa = bool Function(Tarefa tarefa);

// Outra função tipada: recebe uma Tarefa e não devolve nada (callback de ação).
typedef AcaoTarefa = void Function(Tarefa tarefa);

// Recebe a lista completa e uma função de filtro (criterio).
// .where() é lazy (só avalia sob demanda); .toList() força a execução e devolve List<Tarefa>.
List<Tarefa> filtrarTarefas(
  List<Tarefa> tarefas,
  PredicadoTarefa criterio,
) {
  return tarefas.where(criterio).toList();
}

// Encadeamento funcional:
// 1. where: mantém apenas tarefas não concluídas (! = negação lógica).
// 2. map: transforma cada Tarefa em uma String formatada.
// 3. toList: materializa o resultado em List<String>.
List<String> extrairResumoTarefas(List<Tarefa> tarefas) {
  return tarefas
      .where((t) => !t.concluida)
      .map((t) => '#${t.id} [${t.prioridade.name}] ${t.titulo}')
      .toList();
}

// Percorre apenas os itens que passam no criterio e dispara o callback em cada um.
// Usar for aqui deixa explícito o efeito colateral (evitando colocar print/ação dentro de .map()).
void executarEmSelecionadas(
  List<Tarefa> tarefas,
  PredicadoTarefa criterio,
  AcaoTarefa aoEncontrar,
) {
  for (final tarefa in tarefas.where(criterio)) {
    aoEncontrar(tarefa);
  }
}