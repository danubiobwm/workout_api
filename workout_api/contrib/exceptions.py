from fastapi import HTTPException, status

class DuplicateCPFError(HTTPException):
    def __init__(self, cpf: str):
        super().__init__(
            status_code=status.HTTP_409_CONFLICT,
            detail=f"Já existe um atleta cadastrado com o CPF: {cpf}"
        )
