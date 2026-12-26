# Fila de engenharia do FluteOMR

Cada entrega parte da `main` e tem um critério verificável. Durante o
desenvolvimento, rode testes direcionados; antes da entrega, rode a suíte e
o lint completos. Mantenha no máximo dois trabalhos ativos e não trate CI
verde como medida de precisão em corpus real.

| Item | Estado e próximo passo |
| --- | --- |
| 1. Auditoria de dependências nos PRs | Workflow existente ajustado para todos os PRs destinados à `main`. Conferir o job `audit` no SHA publicado; o sucesso desse check só é exigido para merge quando a regra da branch o torna obrigatório. |
| 2. Pautas parcialmente detectadas | Reproduzido em memória, retirando uma linha da segunda pauta da fixture de página: uma pauta fechada, nove linhas candidatas, aviso geométrico e exportação silenciosa de quatro notas. Próximo: regressão em documento/exportação, distinguindo fragmento plausível de uma linha horizontal isolada. |
| 3. Erros de duração não detectados | Pendente. Separar erros por nota de erros no total por compasso e preparar referências MusicXML com divisões explícitas. Não duplicar a correção de semicolcheias do PR #18. |
| 4. Pesquisa de reconhecimento rítmico | Pendente. Priorizar fontes primárias e relatórios de OMR, com licenças e custo de CPU/RAM registrados. |
| 5. Melhoria baseada em evidências | Depende da pesquisa e de um caso reproduzível. Comparar com a mesma referência e os mesmos parâmetros antes e depois. |

## Bloqueios conhecidos

- O PR [#18](https://github.com/kelwin-feitosa/FluteOMR/pull/18) está separado
  desta entrega. Não tomar seu conteúdo não integrado como base de código.
- A auditoria registrada identificou [CVE-2026-137940](https://github.com/advisories/GHSA-rr9w-vmjp-9cg9)
  no Pillow fixado em 13.0.0. Não integrar enquanto o gate de segurança
  estiver pendente; não ignorar o alerta nem alterar dependências neste PR.
- A consulta às regras efetivas da `main` retornou lista vazia, e a proteção
  clássica retornou “Branch not protected”. O gatilho executa o check,
  mas sozinho não impede merge. Tornar `audit` obrigatório é uma ação
  administrativa separada, após validar o nome do check no GitHub.
