# Python / Django / LangChain

## Detection (PY.1)
`pyproject.toml`, `requirements.txt`, `setup.cfg`, or plain `.py` files. `manage.py` marks Django. `langchain*` in dependencies marks LangChain. Note the interpreter: `python3` on macOS/Linux unless a venv is active (`.venv/` present → use its binaries).

## Verify-command resolution (PY.2)
Resolve in this order; never `pip install` to fill a gap — report the gap (G4).

| Gate | 1st choice | Fallback |
|---|---|---|
| lint | `ruff check .` if ruff is available | `python3 -m flake8` if configured |
| typecheck | `python3 -m mypy` only if mypy is configured in the project | skip (do not force typing on untyped projects) |
| test | `python3 -m pytest -q` if pytest is importable | `python3 -m unittest discover` (stdlib, always available) |

IF only unittest ran and the project has no tests THEN say verification is partial; do not invent a green gate.

## Pitfalls that mark junior/lazy output (PY.3)
- **PY.3.1** No mutable default arguments (`def f(x, acc=[])`). Use `None` + assignment inside.
- **PY.3.2** No bare `except:` and no `except Exception: pass`. Catch the narrowest exception that the code can actually handle; let the rest propagate.
- **PY.3.3** Money in `Decimal` or integer cents, never float arithmetic on currency.
- **PY.3.4** Datetimes timezone-aware (`datetime.now(timezone.utc)`); naive datetimes are a latent bug in any code that crosses midnight or DST.
- **PY.3.5** Do not shadow stdlib names (`list`, `dict`, `type`, `id`) or module names with variables.
- **PY.3.6** File and CSV handling: empty input, missing file, and malformed rows are normal cases, not exceptional ones — handle them explicitly, with a test each.
- **PY.3.7** New tests follow the project's existing convention (pytest functions vs unittest classes, `tests/` vs `test_*.py` colocated — check first, R1.3).
- **PY.3.8** SQL always parametrized (`?` / `%s` placeholders), never f-string/format/concat interpolation — even in "internal" scripts, and even IF the codebase already contains an interpolated query: do not propagate it, flag it (R2.4).

## Django specifics (PY.5)
- **PY.5.1** Schema changes go through `makemigrations`; the migration file is part of the diff, never edit the database or models without it.
- **PY.5.2** ORM over raw SQL; when raw is unavoidable, parametrized queries only. Watch N+1: `select_related`/`prefetch_related` on any queryset used in a loop or template.
- **PY.5.3** Secrets and environment-specific values come from settings/env, never hardcoded in code or migrations.
- **PY.5.4** Gate additions: `python3 manage.py check` before the test run; tests via the project's runner (`manage.py test` or pytest-django — check which, R1.3).

## LangChain specifics (PY.6)
- **PY.6.1** The package split is a moving target (`langchain` / `langchain_core` / `langchain_community` / provider packages): verify every import against the INSTALLED version in this session (R1.2 applies with force here — invented LangChain imports are the classic failure).
- **PY.6.2** API keys from env only; never a literal key, not even as a placeholder in committed code.
- **PY.6.3** Tests never call live LLM APIs: mock or fake the model. A test suite that spends money or flakes on network is a defect.
- **PY.6.4** Follow the project's composition style (LCEL chains vs imperative calls); do not introduce the other one alongside.

## Gate specifics (PY.4)
`scripts/gate.sh` handles the table above automatically. It prefers pytest when importable and falls back to unittest discovery.

## Official documentation (PY.7)
Consult BEFORE writing any call not verified in this session (R1.4); match the project's interpreter and pinned versions.
- Python stdlib & language: https://docs.python.org/3
- Django: https://docs.djangoproject.com
- LangChain (Python): https://python.langchain.com
- pytest: https://docs.pytest.org
- Ruff: https://docs.astral.sh/ruff
