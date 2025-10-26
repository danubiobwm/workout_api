# Detecta Windows e usa set + separador correto (&)
# Em Linux/Mac usa sintaxe padrão

OS := $(shell uname 2>/dev/null)

ifeq ($(OS),)
    PY_PATH=set PYTHONPATH=%CD%
    SEP=&
else
    PY_PATH=PYTHONPATH=$(PWD)
    SEP=;
endif

run:
	@python -m uvicorn workout_api.main:app --reload

create-migrations:
	@python -m alembic revision --autogenerate -m "$(d)"

run-migrations:
	@python -m alembic upgrade head