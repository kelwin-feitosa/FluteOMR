# Verificação de tipo e duração da referência

A referência MusicXML sintética, com `divisions=2`, mostrou três falsos
acertos: um tipo de colcheia, semínima ou mínima com duração incoerente
era pontuado como correto quando a previsão coincidia apenas com o
valor numérico. A avaliação agora deixa esses compassos inevaluáveis
sem alterar o reconhecimento de imagem, a exportação ou outras guardas.
Referências sem `type` continuam aceitas pelo valor numérico.

Os testes contrastam os três tipos coerentes com os três incoerentes.
Não há alegação de melhora em corpus real. A semicolcheia é tratada
separadamente pelo [PR #18](https://github.com/kelwin-feitosa/FluteOMR/pull/18);
esta alteração não depende dele.

Retomada: a [fila](https://github.com/kelwin-feitosa/FluteOMR/pull/19)
e as [notas de pesquisa](https://github.com/kelwin-feitosa/FluteOMR/pull/20)
indicam o próximo experimento: reproduzir uma duração errada a partir
de evidência visual original antes de alterar a heurística de ritmo.
Não forçar a soma do compasso, pois durações diferentes podem se
compensar. A CVE-2026-137940 continua impedindo integração.
