import 'package:dart_lab/tarefa.dart';

void main() {
  final t1 = Tarefa(
    id: 1,
    titulo: 'Revisar null safety',
    prioridade: PrioridadeTarefa.alta,
  );


  print(t1);
}