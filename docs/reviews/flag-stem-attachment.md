# Evidência visual de bandeirola

Retomada da [fila de engenharia](https://github.com/kelwin-feitosa/FluteOMR/pull/19)
e do [experimento de duração](https://github.com/kelwin-feitosa/FluteOMR/pull/20).
Os PRs #18 e #21 tratam validade das referências; esta tarefa altera
apenas a interpretação de tinta na imagem e não depende deles.

## Hipótese e resultado

Uma marca curva isolada dentro da janela de análise passava pelos testes
de extensão, cobertura e progressão por coluna, embora não tocasse a
haste. Em exercício sintético original, a primeira semínima virava
colcheia; a altura permanecia disponível. A nova verificação exige um
caminho de tinta desde a ponta, em uma região limitada à janela local.
É aplicada apenas quando a curva já seria aceita. Sem ligação, a duração
fica inconclusiva, em vez de presumir colcheia ou semínima. As outras
três durações do exercício permanecem inalteradas.

O caso troca uma duração errada afirmada por uma abstenção. Isso melhora
a confiabilidade neste exemplo, mas reduz de quatro para três o número
de durações resolvidas. Os controles de bandeirolas ligadas, hastes em
ambas as direções e feixes continuam testados. Não mede precisão em
corpus real. A conectividade pode falhar com tinta apagada ou ser
enganada por ruído que toque a haste.

## Fontes e escolha

- [Audiveris](https://github.com/Audiveris/audiveris) (AGPL-3.0) e seu
  [processamento rítmico por compasso](https://github.com/Audiveris/audiveris/blob/master/app/src/main/java/org/audiveris/omr/sheet/rhythm/MeasureRhythm.java)
  motivam separar relações visuais de restrições temporais.
- [HOMR](https://github.com/liebharc/homr) separa segmentação visual e
  interpretação por transformer. Seu código tem regras AGPL-3.0 e
  permissão adicional para partes específicas, com pesos CC BY-SA 4.0.
  A abordagem não foi incorporada nem medida neste hardware.
- [Understanding Optical Music Recognition](https://arxiv.org/abs/1908.03608)
  e [Sheet Music Benchmark](https://arxiv.org/abs/2506.10488) fundamentam
  avaliar componentes musicais separadamente, sem usar a validade
  estrutural do XML como medida de precisão.

Nenhum código, peso ou partitura externa foi incorporado. A implementação
é original e usa apenas a máscara já disponível, sem nova dependência.

## Próximo caso independente

A investigação sintética mostrou que um segundo feixe omitido e a
colcheia espúria podem se compensar e produzir um 4/4 estruturalmente
válido. Depois da guarda, o mesmo desenho mantém as duas durações de
feixe ainda incorretas, mas marca a duração da nota com a curva como
inconclusiva e bloqueia o MusicXML final. Investigar o segundo feixe
de forma independente: comparar
geometrias com e sem lacuna, contar durações exatas e abstenções, e não
promover o modo adaptativo com base em um só desenho. O gate de segurança
continua bloqueado pela CVE-2026-137940 do Pillow; não ignorar a auditoria.
