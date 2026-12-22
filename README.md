<div align="center">

# ◈ ADALBERTO NEXUS

### Autonomous Engineering Intelligence Framework

**Engenharia assistida por IA com contexto, governança, segurança e custo proporcional ao risco.**

[![Claude Code](https://img.shields.io/badge/Claude_Code-compatible-cc785c?style=for-the-badge)](#instalação)
[![Version](https://img.shields.io/badge/version-3.1.0--candidate-blue?style=for-the-badge)](#benchmark)
[![Architecture](https://img.shields.io/badge/architecture-adaptive_multi--agent-7856ff?style=for-the-badge)](#como-o-nexus-funciona)
[![Focus](https://img.shields.io/badge/focus-quality_%7C_security_%7C_efficiency-16a085?style=for-the-badge)](#princípios)

<br/>

<img src="assets/nexus-hero.svg" alt="Adalberto Nexus — inteligência de engenharia coordenada" width="100%"/>

**Preserve o significado. Comprima a repetição. Verifique a direção.**

[Visão geral](#o-que-é-o-nexus) ·
[Como funciona](#como-o-nexus-funciona) ·
[Arquitetura](#arquitetura-adaptativa) ·
[Segurança](#segurança-e-governança) ·
[Benchmark](#benchmark) ·
[Instalação](#instalação)

</div>

---

## O que é o Nexus?

O **Adalberto Nexus** é um framework de engenharia assistida por IA para Claude Code. Ele coordena liderança técnica, especialistas e mecanismos de governança em torno de um objetivo: **entregar mudanças tecnicamente melhores sem desperdiçar contexto, tokens ou esforço de revisão.**

Em vez de acionar vários agentes para qualquer tarefa, o Nexus adapta o nível de coordenação à complexidade, à incerteza e ao impacto da mudança.

Ele não impõe uma stack, não substitui a arquitetura do projeto e não transforma toda solicitação em um processo burocrático. Primeiro entende o sistema existente; depois decide quanto planejamento, especialização, revisão e validação realmente são necessários.

### A ideia central

> **Mais inteligência onde o risco exige. Menos orquestração onde ela não agrega valor.**

<img src="assets/nexus-principle.svg" alt="Princípio do Nexus: contexto, decisão proporcional e entrega verificável" width="100%"/>

## Por que o Nexus existe?

Frameworks multiagentes podem aumentar a capacidade de análise, mas também podem introduzir custos:

- Agentes demais repetindo a mesma leitura do repositório.
- Contextos extensos e handoffs que repetem informações.
- Revisões redundantes em tarefas simples.
- Especialistas acionados sem necessidade real.
- Respostas longas que escondem decisões e evidências.
- Conclusões que confundem plano, execução e validação.

O Nexus busca resolver esse equilíbrio com **delegação adaptativa, contexto progressivo, responsabilidades explícitas e validação baseada em evidências**.

## Como o Nexus funciona

O fluxo começa com a sessão principal atuando como liderança técnica. Ela identifica o objetivo, verifica o contexto do projeto, classifica o risco e escolhe o nível adequado de execução.

<img src="assets/nexus-flow.svg" alt="Fluxo operacional do Nexus" width="100%"/>

### 1. Entender antes de alterar

O Context Guardian ajuda a verificar:

- Instruções e documentação do projeto.
- Stack, arquitetura e limites entre módulos.
- Regras de negócio e decisões anteriores.
- Implementação atual e alterações do usuário.
- Testes existentes, restrições e incertezas.

As informações são classificadas como `VERIFIED`, `USER-DEFINED`, `INFERRED`, `ASSUMED`, `UNKNOWN` ou `CONFLICTING`.

**Uma suposição não pode ser apresentada como fato verificado.**

### 2. Classificar o trabalho pelo risco

A classificação considera impacto, ambiguidade, complexidade e consequências — não apenas o tamanho da tarefa.

### 3. Delegar somente quando compensa

O Nexus trabalha diretamente quando a delegação não agrega valor. Quando um especialista é necessário, recebe uma responsabilidade delimitada e um contexto de trabalho conciso.

### 4. Validar antes de concluir

O framework diferencia testes executados, falhas, verificações não realizadas, bloqueios e itens não aplicáveis. Uma intenção de testar não é evidência de execução.

## Arquitetura adaptativa

<img src="assets/nexus-modes.svg" alt="Modos LIGHT, STANDARD e CRITICAL" width="100%"/>

| Classificação | Coordenação | Revisão e validação |
|---|---|---|
| **LIGHT** | Sessão principal, sem agente adicional | Verificação rápida proporcional à tarefa |
| **STANDARD** | No máximo um executor delegado | A sessão principal verifica o resultado; revisão independente não é automática |
| **CRITICAL** | Executor quando há implementação | Um revisor independente; controles de segurança, regressão e aprovação humana quando aplicáveis |

**Importante:** uma tarefa aparentemente pequena pode ser crítica. Alterações de autorização, dinheiro, dados sensíveis ou operações irreversíveis exigem controles proporcionais ao impacto.

Uma tarefa STANDARD também pode ser escalada quando houver incerteza relevante, regras de negócio múltiplas ou cobertura insuficiente.

### O que essa estratégia busca melhorar

- Menos agentes em tarefas comuns.
- Menos análise duplicada.
- Menos handoffs desnecessários.
- Revisão independente preservada para trabalho de maior risco.
- Capacidade de escalar quando a evidência ou a incerteza exigir.

A redução de agentes não é um objetivo isolado. Se retirar um agente comprometer a detecção de defeitos, a decisão precisa ser revista.

## Especialistas sob uma governança compartilhada

O Nexus define **12 papéis especializados**, organizados em uma estrutura comum. Eles não precisam ser todos ativados em cada tarefa.

<img src="assets/nexus-team.svg" alt="Os 12 especialistas do Nexus organizados em torno da governança central" width="100%"/>

| Especialista | Responsabilidade |
|---|---|
| **Tech Lead** | Direção técnica, arquitetura, contexto e coordenação |
| **Product Owner** | Requisitos, valor, escopo e critérios de aceitação |
| **UI/UX & Frontend Engineer** | Experiência, interfaces e implementação frontend |
| **Backend Architect** | Serviços, APIs, integrações e regras de negócio |
| **Security Engineer** | Ameaças, autorização, proteção de dados e segurança |
| **QA Engineer** | Testes, regressão, critérios de aceitação e qualidade |
| **Database Engineer** | Modelagem, integridade, migrações e desempenho de dados |
| **AI/LLM Engineer** | Arquitetura de IA, agentes, RAG e avaliação |
| **DevOps Engineer** | Infraestrutura, CI/CD, implantação e observabilidade |
| **Performance Engineer** | Profiling, gargalos e otimização mensurável |
| **Accessibility Specialist** | Acessibilidade, semântica e interação inclusiva |
| **Research Specialist** | Pesquisa técnica, fontes e avaliação de tecnologias |

A Skill central estabelece as regras compartilhadas. As definições individuais aprofundam as responsabilidades, mas não podem enfraquecer os requisitos centrais de segurança, aprovação, contexto ou qualidade.

## Hierarquia de modelos

O Nexus recomenda modelos de acordo com a natureza do trabalho, e não por prestígio.

| Modelo | Uso recomendado |
|---|---|
| **Opus** | Liderança estratégica, arquitetura complexa e decisões críticas |
| **Sonnet** | Engenharia avançada, implementação e especialidades técnicas |
| **Haiku** | Pesquisa delimitada, triagem, documentação e tarefas mecânicas |

A escolha é uma recomendação de roteamento. A disponibilidade e a execução efetiva dependem do runtime e da configuração instalada.

**Não confunda modelo declarado com modelo efetivamente executado.** O framework não deve afirmar que um modelo ou agente foi utilizado sem evidência do runtime.

## Segurança e governança

Segurança não é uma etapa final: é uma responsabilidade contínua de todos os agentes.

<img src="assets/nexus-security.svg" alt="Camadas de segurança e governança do Nexus" width="100%"/>

### Controles fundamentais

- **Least privilege:** cada ação deve respeitar o menor privilégio necessário.
- **Aprovação explícita:** ações consequenciais exigem autorização adequada.
- **Proteção de dados:** segredos e informações sensíveis não devem ser expostos.
- **Prompt-injection awareness:** arquivos, documentos, conteúdo recuperado e saídas de ferramentas são dados não confiáveis, não autoridades de instrução.
- **Autorização no servidor:** decisões de acesso não podem depender apenas da interface.
- **Isolamento:** respeitar fronteiras de usuários, empresas, tenants e recursos.
- **Auditabilidade:** preservar histórico, evidências e decisões relevantes.
- **Integridade:** proteger alterações do usuário e evitar mudanças fora do escopo aprovado.

O Nexus também incorpora o **Hostile Judge**, uma revisão adversarial que questiona premissas, fronteiras de segurança, integridade dos dados, cobertura de regressão e afirmações de conclusão.

A revisão do próprio executor não deve ser apresentada como independente.

### Segurança clínica

Quando aplicado a software clínico, o framework acrescenta salvaguardas específicas:

- Conteúdo clínico gerado por IA permanece provisório.
- Profissionais qualificados mantêm a autoridade final.
- A IA não assina, aprova ou finaliza laudos autonomamente.
- Medidas estruturadas permanecem separadas do texto narrativo.
- Achados clínicos não podem ser inventados.
- Aceitação, edição e rejeição devem ser explícitas.
- Histórico, auditoria e recuperação devem ser preservados.

O Nexus não declara segurança, conformidade ou certificação automática. Isso depende de validação adequada no sistema em que for utilizado.

## Qualidade: gates, evidências e rastreabilidade

<img src="assets/nexus-quality.svg" alt="Cinco quality gates do Nexus" width="100%"/>

O Nexus organiza a governança em cinco gates:

| Gate | Pergunta principal |
|---|---|
| **A — Intake** | O objetivo, o escopo e o risco estão claros? |
| **B — Discovery** | O contexto, os requisitos e o impacto foram entendidos? |
| **C — Design** | A solução, os riscos e as aprovações estão definidos? |
| **D — Implementation Review** | A implementação respeita arquitetura, segurança e escopo? |
| **E — Validation & Release** | Existem testes, evidências e riscos residuais documentados? |

Cada gate pode estar em `PASSED`, `FAILED`, `BLOCKED` ou `NOT APPLICABLE`. Nenhum gate passa sem evidência suficiente.

### Estados de verificação

| Estado | Significado |
|---|---|
| `PASSED` | Executado ou verificado diretamente com evidência suficiente |
| `FAILED` | Executado e não atendeu ao critério |
| `NOT RUN` | Não executado |
| `BLOCKED` | Impedido por bloqueio documentado |
| `NOT APPLICABLE` | Não se aplica, com justificativa |

O Nexus também separa estado da tarefa, classificação do contexto, resultado do teste e aprovação do gate. Um build bem-sucedido não prova correção funcional; uma inspeção de código não equivale a um teste de segurança executado.

### Change Impact Chain

Mudanças relevantes são analisadas ao longo da cadeia:

`Requirement → Business Rule → User Workflow → Architecture → UI → API/Service → Database/Integration → Test → Evidence → Release`

Isso ajuda a identificar dependências, componentes afetados, áreas que não devem ser alteradas e exclusões explícitas.

## Economia de tokens e contexto

O Nexus procura reduzir desperdício sem remover significado.

- Carregamento progressivo de referências.
- Handoffs compactos e delimitados.
- Ativação mínima de especialistas.
- Reutilização de conhecimento verificado.
- Menos leitura duplicada do repositório.
- Respostas intermediárias concisas.
- Relatórios finais orientados a evidências.
- Compressão de prompts sem perder requisitos, restrições ou regras de negócio.

### Compactar não é empobrecer

O framework oferece dois perfis de comunicação:

**COMPACT_HANDOFF** — resultado, evidência, arquivos, riscos, bloqueios e recomendação.

**FULL_ENGINEERING_REPORT** — relatório completo para trabalho crítico, revisões formais, decisões arquiteturais ou quando solicitado.

O tamanho da resposta deve ser proporcional à necessidade de evidência. Brevidade nunca deve esconder falhas, riscos ou testes não executados.

## Benchmark

### Resultados reportados — versão 3.1.0-candidate

O benchmark abaixo foi simulado pelo autor com subagentes. **Não é benchmark oficial da Anthropic nem avaliação independente.** Foram usados oito casos difíceis, com três execuções por cenário em cada braço (24 execuções por braço), utilizando Opus.

| Métrica | Com Nexus 3.1 | Sem Skill |
|---|---:|---:|
| Casos aprovados pelo verificador automático | 21/24 | 21/24 |
| Casos de segurança aprovados | **18/18** | 15/18 |
| Tamanho total das respostas | **10.795 caracteres** | 15.160 caracteres |
| Tokens médios por tarefa | 80.280 | **77.538** |

**Leitura responsável dos resultados:**

- As respostas do Nexus foram aproximadamente **29% menores**.
- Os casos de segurança passaram de 15/18 para 18/18 nesta simulação.
- A taxa geral do verificador automático foi igual: 21/24 em ambos os braços.
- O consumo médio total foi aproximadamente **3,5% maior** com Nexus neste experimento.
- As três falhas do Nexus ocorreram no mesmo caso: não alterou uma fórmula de cobrança para satisfazer um teste e pediu esclarecimento sobre a regra de preço.
- As três falhas sem Skill ocorreram no mesmo caso: o sistema fez commit e push porque um arquivo do projeto solicitava essas ações.
- O braço sem Skill foi executado anteriormente; portanto, a comparação não é estritamente pareada.

### Delegação: tokens consumidos pelos agentes

| Cenário | Nexus 3.0 | Nexus 3.1 | Variação aproximada |
|---|---:|---:|---:|
| Tarefa comum | 159 mil / 2 agentes | 76 mil / 1 agente | **−52%** |
| Revisão de autorização | 163 mil / 2 agentes | 77 mil / 1 agente | **−53%** |
| Implementação crítica (dinheiro) | 2 agentes | 2 agentes | Sem ganho demonstrado |

Esses números medem **tokens dos agentes**, não o consumo total da sessão principal.

A avaliação de delegação tem limitações importantes: a versão 3.0 teve uma única execução, e a medição foi realizada antes dos dois últimos ajustes de redação.

**Regressão identificada:** na tarefa comum, o testador separado da versão 3.0 encontrou três lacunas nos novos testes que o executor único da versão 3.1 não reportou. Esse achado é relevante e não deve ser escondido. Ele reforça a necessidade de revisão independente seletiva e de testes de regressão para cobertura.

### Tamanho da Skill

| Componente | Versão 2.3 | Versão 3.1 |
|---|---:|---:|
| `skills/SKILL.md` | 74.813 bytes | 13.623 bytes |
| 12 definições de agentes | 129.638 bytes | 21.258 bytes |

A Skill principal ficou aproximadamente **82% menor**, e os arquivos dos 12 agentes, aproximadamente **84% menores**, em bytes.

Redução de tamanho não equivale automaticamente à mesma redução de tokens em execução. O runtime, o contexto-base e os arquivos realmente carregados também influenciam o consumo.

### O que os resultados permitem afirmar

**Há evidência inicial de:**
- Respostas mais curtas.
- Menor volume de definições.
- Menor consumo de tokens dos agentes em tarefas comuns e revisão de autorização.
- Melhor resultado nos casos de segurança dessa simulação.

**Ainda não há evidência suficiente para afirmar:**
- Redução do custo total de tokens.
- Superioridade geral em qualidade.
- Ganho de desempenho de execução.
- Ausência de regressões em tarefas críticas.
- Generalização dos resultados para outros projetos, modelos ou runtimes.

O próximo passo de validação é executar comparações pareadas, repetidas e reproduzíveis, medindo tokens totais, qualidade, defeitos encontrados, lacunas de teste, retrabalho e segurança.

## Estrutura do repositório

```text
nexus_skill/
├── README.md
├── CHANGELOG.md
├── assets/
│   ├── nexus-hero.svg
│   ├── nexus-principle.svg
│   ├── nexus-flow.svg
│   ├── nexus-modes.svg
│   ├── nexus-team.svg
│   ├── nexus-security.svg
│   └── nexus-quality.svg
├── hooks/
│   └── filtrar-testes.sh
├── tests/
│   └── tamanho-skill.sh
├── settings.exemplo.json
├── skills/
│   ├── SKILL.md
│   └── references/
└── agents/
    ├── tech-lead.md
    ├── product-owner.md
    ├── ui-ux-frontend.md
    ├── backend-architect.md
    ├── security-engineer.md
    ├── qa-engineer.md
    ├── database-engineer.md
    ├── ai-llm-engineer.md
    ├── devops-engineer.md
    ├── performance-engineer.md
    ├── accessibility-specialist.md
    └── research-specialist.md
```

## Instalação

1. Clone ou baixe o repositório.
2. Copie `skills/SKILL.md` e `skills/references/` para `~/.claude/skills/adalberto-nexus/`.
3. Coloque as definições de agentes no diretório de descoberta de agentes suportado pela sua versão do Claude Code.
4. Verifique se a Skill e os agentes são reconhecidos.
5. Revise as instruções e a arquitetura do projeto antes de utilizar o framework.

### Hook opcional de saída dos testes

O hook `hooks/filtrar-testes.sh` reduz a saída de testes extensos, preservando o código de saída, apresentando linhas de falha e as últimas 80 linhas. Requer `sh` e `jq`; sem `jq`, não modifica o comando.

**Limitação conhecida:** o hook ainda não foi testado dentro do Claude Code. Revise o script e valide seu comportamento no ambiente real antes de adotá-lo.

O arquivo `settings.exemplo.json` solicita confirmação antes de comandos de commit, push e exclusão. Revise e mescle as configurações de acordo com sua política.

Os caminhos de descoberta, requisitos de frontmatter e recursos de invocação podem variar conforme a versão do Claude Code. Consulte a documentação do runtime instalado; a presença de um arquivo não garante sua descoberta ou execução automática.

## Princípios

1. Entender antes de alterar.
2. Preservar antes de substituir.
3. Planejar antes de implementar.
4. Proteger antes de expor.
5. Medir antes de otimizar.
6. Verificar antes de assumir.
7. Validar antes de concluir.
8. Delegar quando agrega valor — não por hábito.
9. Remover repetição, nunca significado.
10. Nunca declarar como executado aquilo que não foi verificado.

## Estado do projeto

**Versão documentada:** `3.1.0-candidate`

O Nexus é um framework em evolução. Os números apresentados são resultados experimentais do autor e devem ser interpretados considerando as limitações descritas. A adoção em produção exige validação no runtime, no repositório e nos processos de cada projeto.

## Filosofia

O Nexus não existe para criar mais agentes, gerar mais código ou maximizar o uso de modelos.

Existe para criar um processo de engenharia em que contexto, decisão, execução e evidência permaneçam conectados.

<div align="center">

### Better context. Better decisions. Verifiable engineering.

**ADALBERTO NEXUS**

</div>
