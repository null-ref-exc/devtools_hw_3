#!/usr/bin/env bash

set -e
set -o pipefail

timestamp()
{
    date +%s
}

# 1 = error message
fail()
{
    echo "Ошибка (текущий этап: $STATE): $1" >&2
    exit 1
}

# all args = docker compose args
dc()
{
    docker compose -f "$PATH_COMPOSE" -p "$PROJECT_NAME" "$@"
}

# no args
cleanup()
{
    trap - EXIT INT TERM

    echo "Очистка тестовых ресурсов"

    if ! dc down -v; then
        echo "Не удалось очистить тестовые ресурсы" >&2
        exit 1
    fi

    echo "Тестовые ресурсы очищены"
}

handle_exit()
{
    local code=$?

    if (( code != 0)); then
        echo "Произошла ошибка, текущий этап: $STATE, код выхода $code"
    fi

    cleanup
    exit "$code"
}

handle_int()
{
    cleanup
    exit 130
}

handle_term()
{
    cleanup
    exit 143
}

# 1 = service
wait_healthy()
{
    dc up -d --wait --wait-timeout "$TIMEOUT" "$1"
    echo "Сервис $1 хелфи"
}

# 1 = method
# 2 = relative url
http_status()
{
    curl -sS --max-time "$TIMEOUT" -o /dev/null -w '%{http_code}' -X "$1" "$BASE_URL$2"
}

# 1 = method
# 2 = relative url
# 3 = expected code
wait_http_status()
{
    end=$(( $(timestamp) + TIMEOUT ))

    while (( $(timestamp) < end )); do
        if [[ "$(http_status "$1" "$2" 2>/dev/null)" == "$3" ]]; then
            echo "Получено $1 $2 -> $3"
            return 0
        fi

        sleep 1
    done

    fail "Таймаут ожидания HTTP $3 для $1 $2"
}

# 1 = method
# 2 = relative path
# 3 = expected code
expect_status()
{
    actual="$(http_status "$1" "$2")"

    if [[ "$actual" != "$3" ]]; then
        fail "$1 $2: ожидался $3, получен $actual"
    fi

    echo "Получено $1 $2 -> $3"
}

get_count()
{
    count="$(
        curl -fsS --max-time "$TIMEOUT" "$BASE_URL/" |
        dc exec -T app python -c 'import json, sys; print(json.load(sys.stdin)["count"])'
    )"

    echo "$count"
}

# 1 = expected count
expect_count()
{
    actual="$(get_count)"

    if [[ "$actual" != "$1" ]]; then
        fail "Ожидался count=$1, получен count=$actual"
    fi

    echo "count=$actual OK"
}

post_increment()
{
    curl -fsS --max-time "$TIMEOUT" -X POST "$BASE_URL/increment" >/dev/null

    echo "POST /increment OK"
}

trap handle_exit EXIT
trap handle_int INT
trap handle_term TERM

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
N="${1:-5}"
PATH_COMPOSE="$(cd "$SCRIPT_DIR" && cd .. && cd app && pwd)/docker-compose.yml"
PROJECT_NAME="app-check-$(timestamp)-$RANDOM-$RANDOM-$RANDOM-$RANDOM"
TIMEOUT="${TIMEOUT:-30}"

STATE="Валидация аргументов"

if [[ ! "$TIMEOUT" =~ ^[1-9][0-9]*$ ]]; then
    fail "TIMEOUT должен быть положительным числом"
fi

if [[ ! "$N" =~ ^[1-9][0-9]*$ ]]; then
    fail "N должен быть положительным числом"
fi

if [[ ! -f "$PATH_COMPOSE" ]]; then
    fail "Путь к docker-compose.yml неверный"
fi

STATE='Запуск проекта'
echo 'Запуск проекта'

dc up -d --build --wait --wait-timeout "$TIMEOUT"

address="$(dc exec -T app python -c \
    'import os; print(os.getenv("PORT", "8000"))')"

address="$(dc port app "$address")"
BASE_URL="http://127.0.0.1:${address##*:}"

wait_http_status GET /readyz 200

STATE='Проверка счетчиков'
echo 'Проверка счетчика'

expect_count 0

echo "Отправка $N запросов инкремента"

for ((i = 1; i <= N; i++)); do
    post_increment
done

expect_count "$N"

STATE='Пересоздание app'
echo 'Пересоздание app'

dc up -d --no-deps --force-recreate app

wait_http_status GET /readyz 200

expect_count "$N"

STATE='Остановка Redis'
echo 'Остановка Redis'

REDIS_ID="$(dc ps -q redis)"

dc stop redis

expect_status GET /healthz 200
wait_http_status GET /readyz 503
expect_status POST /increment 503

STATE='Восстановка Redis'
echo 'Восстановление Redis'

dc start redis
wait_healthy redis

wait_http_status GET /readyz 200
expect_count "$N"

post_increment
expect_count "$((N + 1))"

STATE='Копирование данных Redis'
echo 'Копирование данных Redis'

BACKUP_DIR="$SCRIPT_DIR/backups"
ARCHIVE="redis-$(timestamp)-$$.tar"

mkdir -p "$BACKUP_DIR"

dc stop app redis
REDIS_CODE="$(docker wait "$REDIS_ID")"

if (( $REDIS_CODE != 0 )); then
    fail "Redis завершился не с нулем а с $REDIS_CODE"
fi

docker cp "$REDIS_ID:/data/." - > "$BACKUP_DIR/$ARCHIVE"

if [[ ! -s "$BACKUP_DIR/$ARCHIVE" ]]; then
    fail "Архив резервной копии не создан"
fi

echo "Резервная копия: $BACKUP_DIR/$ARCHIVE"

echo 'Проверки завершены'