docker exec -it postgres17 psql -U admin -d mydb


docker exec -it postgres17 psql -U admin -d mydb


Отлично, вы внутри контейнера! Теперь вы в оболочке Linux контейнера PostgreSQL. Вот что делать дальше:

## 🔍 1. Сначала проверьте, существует ли база данных

```bash
psql -U admin -c "\l"
```

Или для поиска конкретной базы:
```bash
psql -U admin -c "SELECT datname FROM pg_database WHERE datname = 'backup_logical_dev_1';"
```

## 💾 2. Создайте дамп базы данных

Если база существует:

```bash
pg_dump -U admin backup_logical_dev_1 > /tmp/backup_logical_dev_1.sql
```

Или с сжатием (рекомендуется для больших баз):
```bash
pg_dump -U admin -Fc backup_logical_dev_1 > /tmp/backup_logical_dev_1.dump
```

## 📊 3. Узнайте размер дампа (опционально)

```bash
ls -lh /tmp/backup_logical_dev_1.*
```

## 🚪 4. Выйдите из контейнера

```bash
exit
```

## 📥 5. Скопируйте дамп с контейнера на Windows

Теперь, когда вы снова в Windows (PowerShell или CMD), выполните:

```powershell
docker cp postgres17:/tmp/backup_logical_dev_1.sql .
```

Или если использовали .dump формат:
```powershell
docker cp postgres17:/tmp/backup_logical_dev_1.dump .
```

Файл скопируется в текущую папку, откуда вы запускаете команду.

## 🗑️ 6. (Опционально) Удалите временный файл в контейнере

```powershell
docker exec postgres17 rm /tmp/backup_logical_dev_1.sql
```

## 📝 Полный пример сессии

```bash
# Внутри контейнера:
psql -U admin -c "\l"                                    # проверить базы
pg_dump -U admin backup_logical_dev_1 > /tmp/dump.sql   # создать дамп
ls -lh /tmp/dump.sql                                     # проверить размер
exit                                                      # выйти
```

```powershell
# На Windows (после выхода):
docker cp postgres17:/tmp/dump.sql C:\backups\dump.sql  # скопировать
```

## 💡 Альтернатива: сделать дамп и сразу скопировать одной командой

Если не хотите заходить внутрь контейнера, можно выполнить всё одной командой из Windows:

```powershell
docker exec -e PGPASSWORD=admin123 postgres17 pg_dump -U admin backup_logical_dev_1 > dump.sql
```

Это проще и быстрее, чем заходить в bash.

**Что выберете?** Оба способа рабочие, но первый (с заходом в контейнер) удобен, если нужно сначала проверить структуру или посмотреть список баз.
