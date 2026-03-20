# СмыслоГраф — Система управления знаниями

Веб-приложение для управления знаниями в стиле Obsidian: вики-ссылки, обратные ссылки, теги с цветами, прикрепление файлов и публичные хранилища.

## Структура проекта

```
smyslograf/
├── backend/          # REST API на Express.js (Node.js + TypeScript)
│   ├── src/
│   │   ├── db/
│   │   │   ├── index.ts      # Подключение Drizzle ORM
│   │   │   └── schema.ts     # Схема базы данных
│   │   ├── middleware/
│   │   │   └── auth.ts       # JWT-аутентификация
│   │   ├── routes/
│   │   │   ├── index.ts      # Реестр маршрутов
│   │   │   ├── auth.ts       # /api/auth/*
│   │   │   ├── storages.ts   # /api/storages/*
│   │   │   ├── storageTags.ts # /api/storages/:id/tags/*
│   │   │   ├── notes.ts      # /api/notes/*
│   │   │   ├── tags.ts       # /api/tags/*
│   │   │   ├── notesTags.ts  # /api/notes/:id/tags/*
│   │   │   └── files.ts      # /api/files/*
│   │   ├── app.ts            # Express: CORS, middleware
│   │   └── index.ts          # Точка входа сервера
│   ├── uploads/              # Загруженные файлы (создаётся автоматически)
│   ├── drizzle.config.ts
│   └── package.json
│
└── frontend/         # React + Vite SPA (TypeScript)
    ├── src/
    │   ├── api/
    │   │   └── client.ts          # Axios-клиент + все React Query хуки
    │   ├── components/
    │   │   ├── ui/                # shadcn/ui компоненты
    │   │   ├── CodeMirrorEditor.tsx   # Редактор с подсветкой вики-ссылок + spellcheck
    │   │   ├── MarkdownPreview.tsx    # Рендер Markdown
    │   │   ├── TagManager.tsx         # Управление тегами заметки
    │   │   ├── StorageTagManager.tsx  # Управление тегами хранилища
    │   │   └── SplashScreen.tsx       # Splash-анимация при старте
    │   ├── hooks/
    │   │   └── use-theme.ts       # Хук переключения темы
    │   ├── lib/
    │   │   ├── auth.ts            # Работа с JWT-токеном (localStorage)
    │   │   └── utils.ts           # Утилита cn() для Tailwind
    │   ├── pages/
    │   │   ├── AuthPage.tsx       # Вход / Регистрация (50/50 split)
    │   │   ├── DashboardPage.tsx  # Список хранилищ + публичные
    │   │   ├── EditorPage.tsx     # Трёхколоночный редактор
    │   │   └── not-found.tsx      # 404
    │   ├── App.tsx           # Роутер + QueryClient + SplashScreen
    │   ├── main.tsx          # Точка входа
    │   └── index.css         # Tailwind + переменные темы
    ├── index.html
    └── vite.config.ts        # Vite: прокси /api → бекенд
```

---

## Требования

- **Node.js** 18+ (рекомендуется 20 LTS)
- **npm** 9+
- **PostgreSQL** 14+

---

## Локальный запуск

### Шаг 1 — Клонировать репозиторий

```bash
git clone <url-репозитория> smyslograf
cd smyslograf
```

### Шаг 2 — База данных

#### Вариант A: Docker

```bash
docker run --name smyslograf-db \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=smyslograf \
  -p 5432:5432 \
  -d postgres:16
```

#### Вариант B: Существующий PostgreSQL

```sql
CREATE DATABASE smyslograf;
```

### Шаг 3 — Настройка бекенда

Создать файл `backend/.env`:

```env
PORT=3001
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/smyslograf
JWT_SECRET=замените-на-случайную-строку
FRONTEND_URL=*
```

### Шаг 4 — Установка зависимостей и применение схемы

```bash
cd backend
npm install
npm run db:push
```

### Шаг 5 — Установка зависимостей фронтенда

```bash
cd ../frontend
npm install
```

---

## Запуск

Два терминала:

**Терминал 1 — Бекенд** (порт 3001):

```bash
cd backend
npm run dev
```

**Терминал 2 — Фронтенд** (порт 5000):

```bash
cd frontend
npm run dev
```

Открыть **http://localhost:5000** в браузере.

> Vite автоматически проксирует запросы `/api` на `http://localhost:3001`.

---

## Сборка для продакшена

### Бекенд

```bash
cd backend
npm run build   # → backend/dist/
npm start
```

### Фронтенд

```bash
cd frontend
npm run build   # → frontend/dist/
```

Статические файлы из `frontend/dist/` можно раздавать через nginx или Express static.

---

## Переменные окружения

| Переменная | По умолчанию | Описание |
|------------|-------------|----------|
| `PORT` | `3001` | Порт Express-сервера |
| `DATABASE_URL` | — | Строка подключения к PostgreSQL (**обязательно**) |
| `JWT_SECRET` | — | Секрет для подписи JWT (**обязательно, замените!**) |
| `FRONTEND_URL` | `*` | URL фронтенда для CORS |

---

## Схема базы данных

| Таблица | Описание |
|---------|----------|
| `User` | Пользователи: email + хэш пароля (bcrypt) |
| `Storage` | Хранилища (наборы заметок); поля `is_public` |
| `Note` | Заметки: заголовок + Markdown-контент; поле `is_public` для видимости |
| `Tag` | Теги: название и цвет |
| `NoteTag` | Связь многие-ко-многим: заметки ↔ теги |
| `StorageTag` | Связь многие-ко-многим: хранилища ↔ теги |
| `Link` | Вики-ссылки между заметками (парсятся при сохранении) |
| `File` | Файловые вложения к заметкам |

Визуальный просмотр БД:

```bash
cd backend
npm run db:studio
```

---

## API

Все эндпоинты с префиксом `/api`. Защищённые требуют заголовка `Authorization: Bearer <token>`.

### Аутентификация

| Метод | Эндпоинт | Описание |
|-------|----------|----------|
| `POST` | `/api/auth/register` | Регистрация |
| `POST` | `/api/auth/login` | Вход, возвращает JWT |
| `GET` | `/api/auth/me` | Текущий пользователь 🔒 |

### Хранилища

| Метод | Эндпоинт | Описание |
|-------|----------|----------|
| `GET` | `/api/storages` | Список своих хранилищ (с тегами) 🔒 |
| `GET` | `/api/storages/public` | Публичные хранилища других пользователей 🔒 |
| `GET` | `/api/storages/:id` | Получить хранилище 🔒 |
| `POST` | `/api/storages` | Создать хранилище 🔒 |
| `PUT` | `/api/storages/:id` | Обновить (название, видимость) 🔒 |
| `DELETE` | `/api/storages/:id` | Удалить хранилище и все заметки 🔒 |
| `GET` | `/api/storages/:id/tags` | Теги хранилища 🔒 |
| `POST` | `/api/storages/:id/tags/:tagId` | Добавить тег к хранилищу 🔒 |
| `DELETE` | `/api/storages/:id/tags/:tagId` | Убрать тег с хранилища 🔒 |

### Заметки

| Метод | Эндпоинт | Описание |
|-------|----------|----------|
| `GET` | `/api/notes?storageId=N` | Список заметок в хранилище 🔒 |
| `POST` | `/api/notes` | Создать заметку 🔒 |
| `GET` | `/api/notes/search?q=текст` | Полнотекстовый поиск в своих хранилищах 🔒 |
| `GET` | `/api/notes/:id` | Получить заметку (с тегами, обратными ссылками, файлами) 🔒 |
| `PUT` | `/api/notes/:id` | Обновить заметку (авто-парсинг вики-ссылок) 🔒 |
| `DELETE` | `/api/notes/:id` | Удалить заметку 🔒 |
| `GET` | `/api/notes/:id/backlinks` | Заметки, ссылающиеся на данную 🔒 |
| `GET` | `/api/notes/:noteId/files` | Файлы заметки 🔒 |

### Теги

| Метод | Эндпоинт | Описание |
|-------|----------|----------|
| `GET` | `/api/tags` | Все теги 🔒 |
| `POST` | `/api/tags` | Создать тег (или вернуть существующий) 🔒 |
| `PUT` | `/api/tags/:tagId` | Обновить тег (название, цвет) 🔒 |
| `DELETE` | `/api/tags/:tagId` | Удалить тег 🔒 |
| `POST` | `/api/notes/:noteId/tags/:tagId` | Добавить тег к заметке 🔒 |
| `DELETE` | `/api/notes/:noteId/tags/:tagId` | Убрать тег с заметки 🔒 |

### Файлы

| Метод | Эндпоинт | Описание |
|-------|----------|----------|
| `POST` | `/api/files` | Загрузить файл (`multipart/form-data`: `file`, `noteId`) 🔒 |
| `GET` | `/api/files/:id` | Скачать файл 🔒 |
| `DELETE` | `/api/files/:id` | Удалить файл 🔒 |

### Прочее

| Метод | Эндпоинт | Описание |
|-------|----------|----------|
| `GET` | `/api/healthz` | Проверка доступности |

---

## Функциональность

- **Splash-экран** — анимация при запуске приложения (один раз за сессию)
- **JWT-аутентификация** — регистрация и вход, пароли хэшируются через bcrypt
- **Хранилища** — несколько изолированных наборов заметок на одного пользователя
- **Публичные / приватные хранилища** — переключение видимости; публичные доступны другим пользователям **только для чтения**
- **Теги хранилищ** — цветные теги на уровне хранилища, отображаются на карточках в дашборде; поиск публичных хранилищ учитывает теги
- **Видимость заметок** — каждая заметка может быть публичной или приватной; в публичных хранилищах другие пользователи видят только публичные заметки
- **Markdown-редактор** — CodeMirror 6 с подсветкой синтаксиса и проверкой орфографии
- **Вики-ссылки** — синтаксис `[[Название заметки]]`; зелёный цвет — заметка существует, красный — нет
- **Обратные ссылки** — показывает все заметки, ссылающиеся на текущую
- **Теги заметок** — цветные теги с выбором из 12 цветов; создание прямо при добавлении
- **Фильтр по тегам** — фильтрация списка заметок по тегу
- **Поиск по заметкам** — текстовый поиск по заголовку и содержимому внутри хранилища
- **Файловые вложения** — загрузка любых файлов до 10 МБ, скачивание с авторизацией
- **Режимы отображения** — редактирование, разделённый вид, предпросмотр
- **Светлая и тёмная тема** — переключение кнопкой в шапке
- **Горячие клавиши** — `Ctrl+S` сохранить, `Ctrl+N` новая заметка

---

## Устранение неполадок

**Нет подключения к базе данных:**
- Проверьте `DATABASE_URL` в `backend/.env`
- Убедитесь что PostgreSQL запущен: `pg_isready -h localhost`

**Таблицы не созданы:**
- Запустите `npm run db:push` в директории `backend/`

**CORS-ошибки в браузере:**
- Установите `FRONTEND_URL=*` в `backend/.env` для разработки

**Файлы не загружаются:**
- Убедитесь что директория `backend/uploads/` существует и доступна для записи

---

## Стек технологий

| Слой | Технология |
|------|-----------|
| Фронтенд | React 19, TypeScript, Vite 6 |
| UI-компоненты | shadcn/ui (Radix UI + Tailwind CSS v4) |
| Редактор | CodeMirror 6 |
| Состояние | TanStack Query (React Query) v5 |
| Роутинг | Wouter |
| Формы | React Hook Form + Zod |
| Анимации | Framer Motion |
| Бекенд | Express.js 5, Node.js, TypeScript |
| ORM | Drizzle ORM |
| База данных | PostgreSQL |
| Аутентификация | JWT (jsonwebtoken) + bcryptjs |
| Загрузка файлов | Multer |
