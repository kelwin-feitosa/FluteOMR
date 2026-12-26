# Pautas parciais e continuação da fila OMR

## Caso reproduzido

Em uma página sintética composta por dois rasters próprios, apagar apenas
uma linha (interna ou externa) da segunda pauta deixava nove linhas
candidatas, mas o MusicXML era exportado com quatro das oito notas e sem
aviso. O detector relatava candidatas não atribuídas; a transcrição de
página não distinguia fragmentos plausíveis de uma linha avulsa.

A correção mantém as notas reconhecidas no relatório, porém bloqueia a
exportação final ao sinalizar quatro linhas não atribuídas com
sobreposição horizontal e espaçamento compatível, admitindo uma linha
interna ausente. Não infere notas nem recupera pautas que não deixaram
candidatas suficientes. A regra pode confundir marcas geometricamente
semelhantes com uma pauta (por exemplo, quatro réguas paralelas). Duas
linhas ausentes ou uma linha espúria intercalada podem escapar da regra
de quatro candidatas consecutivas. Não foi medida em corpus real. Referência
sintética: os testes de documento registram os dois tipos de lacuna e o
controle de uma linha horizontal isolada.

## Próxima investigação: duração

Uma troca sintética de colcheia por semínima e vice-versa, preservando o
total de 4/4, foi aceita pela validação estrutural; o avaliador com uma
referência MusicXML independente registrou duas substituições e dois
erros de duração. Portanto, a soma correta não localiza os erros e não
justifica ajustar durações automaticamente. O próximo passo é obter um
exemplo original com evidência visual de feixes/bandeiras e verificar
qual decisão do reconhecimento produz a duração errada, conservando
incertezas e medindo erros por nota e cobertura separadamente.

## Pesquisa inicial

- [Understanding Optical Music Recognition](https://arxiv.org/abs/1908.03608)
  distingue recuperação da notação de semântica musical. Uma saída
  exportável e um compasso completo não são validação da leitura visual.
- [Audiveris: processamento rítmico por compasso](https://github.com/Audiveris/audiveris/blob/master/app/src/main/java/org/audiveris/omr/sheet/rhythm/MeasureRhythm.java)
  é referência para separar evidência gráfica e organização temporal;
  não copiar a implementação nem incorporar o motor.
- [HOMR](https://github.com/liebharc/homr) usa segmentação e decodificação
  de sequências por transformer. É alternativa para comparação futura,
  não requisito para o núcleo CPU atual.
- [Sheet Music Benchmark](https://arxiv.org/abs/2506.10488) motiva
  contabilizar erros por componente musical, não só um escore agregado.
  Nenhum dado externo foi importado. Verificar licenças antes de qualquer
  uso de material ou pesos de terceiros.

Hipótese para um experimento pequeno: comparar as durações observadas de
grupos de feixes com uma referência original e registrar divergências
entre evidência visual e total métrico, sem forçar um compasso a fechar.
Só mudar a heurística após observar um erro reproduzível e verificar
casos negativos.
