@echo off
IF "%1"=="run" (
    docker-compose up --build
) ELSE IF "%1"=="test" (
    py -m pytest -q
) ELSE IF "%1"=="migrate" (
    docker compose exec api bash -lc "alembic upgrade head"
) ELSE IF "%1"=="down" (
    docker-compose down -v
) ELSE (
    echo Comandos disponibles:
    echo   make run       
    echo   make test      
    echo   make migrate   
    echo   make down      
)
