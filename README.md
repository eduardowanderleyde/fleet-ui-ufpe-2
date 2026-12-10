# fleet-ui-ufpe-2

Kit enxuto de agentes, skills e comandos para o Claude Code, recortado do
[ECC (affaan-m/ECC)](https://github.com/affaan-m/ECC) — commit `4adeee6`, licença MIT.

Foco: frontend (React + TypeScript), revisão de código e segurança.
**Sem hooks, sem scripts, sem dependências npm** — só arquivos Markdown que o
Claude Code lê.

## O que tem

### Agentes (`.claude/agents/`)

| Agente | Para quê |
|---|---|
| `planner` | Quebra uma feature em plano passo a passo antes de codar (usa Opus) |
| `code-reviewer` | Revisão geral de qualidade, segurança e manutenção |
| `security-reviewer` | Caça vulnerabilidades (OWASP, segredos, injeção, auth) |
| `typescript-reviewer` | Revisão específica de TypeScript/JavaScript |
| `react-reviewer` | Revisão de componentes React (hooks, render, a11y) |
| `build-error-resolver` | Corrige erros de build/tipos com o menor diff possível |
| `tdd-guide` | Conduz o ciclo red → green → refactor |
| `silent-failure-hunter` | Procura erros engolidos, `catch` vazios e fallbacks perigosos |

### Skills (`.claude/skills/`)

`react-patterns`, `typescript-patterns`, `frontend-patterns`, `accessibility`,
`security-review`, `tdd-workflow`, `verification-loop`.

### Comandos (`.claude/commands/`)

- `/plan` — plano de implementação; espera sua confirmação antes de mexer no código
- `/code-review` — revisa as mudanças locais, ou um PR (`/code-review 42`, usa o `gh`)
- `/build-fix` — conserta o build incrementalmente

## Como usar

**Só neste projeto:** a pasta `.claude/` já está no lugar certo. Abra o Claude
Code na raiz do repo e pronto.

**Em todos os projetos (escopo do usuário):**

```bash
./install.sh            # copia para ~/.claude sem sobrescrever nada
./install.sh --force    # sobrescreve arquivos com o mesmo nome
```

Ou copie à mão só o que quiser, por exemplo:

```bash
cp .claude/agents/security-reviewer.md ~/.claude/agents/
cp -r .claude/skills/react-patterns ~/.claude/skills/
```

## O que mudou em relação ao original

- `skills/tdd-workflow`: o passo que rodava `scripts/setup-package-manager.js`
  do ECC virou uma instrução simples (detectar pelo lockfile).
- `commands/plan.md` e `commands/code-review.md`: removidas as referências a
  comandos que não vieram (`/plan-canvas`, `/multi-plan`, `/review-pr`,
  `/orch-review`).

O resto é idêntico ao upstream.

## Licença

MIT — veja [LICENSE](LICENSE). Conteúdo original © Affaan Mustafa.
