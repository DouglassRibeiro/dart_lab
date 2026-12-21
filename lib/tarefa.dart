enum PrioridadeTarefa { baixa, media, alta }

class Tarefa {
  final int id;
  final String titulo;
  final String? descricao;
  final PrioridadeTarefa prioridade;
  bool concluida;

  Tarefa({
    required this.id,
    required this.titulo,
    this.descricao,
    this.prioridade = PrioridadeTarefa.media,
    this.concluida = false,
  });

  @override
  String toString() =>
      '[${concluida ? 'x' : ' '}] #$id (${prioridade.name}) $titulo';
}