-- ============================================================
-- SmysloGraf — Инициализация тестовых данных (расширенная версия)
-- ============================================================
-- Пользователи:
--   aleksei@example.com  / Demo1234!
--   marina@example.com   / Secret99!
--   dmitry@example.com   / Pass2024!
--   sofia@example.com    / Hello2025!
--   ivan@example.com     / Qwerty321!
-- ============================================================

BEGIN;

TRUNCATE TABLE "File", "Link", "NoteTag", "StorageTag", "SavedStorage",
              "Note", "Tag", "Storage", "User"
RESTART IDENTITY CASCADE;

-- ============================================================
-- 1. ПОЛЬЗОВАТЕЛИ
-- ============================================================
INSERT INTO "User" (id, email, password_hash, first_name, last_name, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES
  (1, 'aleksei@example.com', '$2b$10$SEeo.BXAi7hsbQRZI8/3XeImgLWB7GysY1nTO.8PH0PO.SdZ4sKO6', 'Алексей',  'Петров',   NOW() - INTERVAL '90 days', NOW() - INTERVAL '1 day'),
  (2, 'marina@example.com',  '$2b$10$PTGHsHW0T9uA6QOcc6EEHu/OppHSrcBsM/mLxs6g/RpBGxjMkwq66', 'Марина',   'Соколова', NOW() - INTERVAL '75 days', NOW() - INTERVAL '2 days'),
  (3, 'dmitry@example.com',  '$2b$10$X7UMyAYnDhKaPad0e4yu3OkvdiJPKHtY/rSrmPp3eKEACtRjs1Ek6', 'Дмитрий',  'Волков',   NOW() - INTERVAL '60 days', NOW() - INTERVAL '3 hours'),
  (4, 'sofia@example.com',   '$2b$10$dJ1t4ADKytJBJPgzR4bBeOS7Kq60kxlLNiBYCEYPnHLhPb5UxKI5C', 'София',    'Белова',   NOW() - INTERVAL '45 days', NOW() - INTERVAL '30 minutes'),
  (5, 'ivan@example.com',    '$2b$10$DvHnQ0rvGt324UWJNbj4H.eWAgwpSiuhlBUEhkLQaqE2e0xj1kmaK', 'Иван',     'Козлов',   NOW() - INTERVAL '30 days', NOW() - INTERVAL '4 hours');

SELECT setval('"User_id_seq"', 5);

-- ============================================================
-- 2. ТЕГИ
-- ============================================================
INSERT INTO "Tag" (id, name, color, created_at) OVERRIDING SYSTEM VALUE VALUES
  (1,  'Программирование', '#6366f1', NOW() - INTERVAL '89 days'),
  (2,  'Наука',            '#22c55e', NOW() - INTERVAL '88 days'),
  (3,  'История',          '#f59e0b', NOW() - INTERVAL '87 days'),
  (4,  'Личное',           '#ec4899', NOW() - INTERVAL '86 days'),
  (5,  'Работа',           '#3b82f6', NOW() - INTERVAL '85 days'),
  (6,  'Книги',            '#8b5cf6', NOW() - INTERVAL '84 days'),
  (7,  'Идеи',             '#f97316', NOW() - INTERVAL '83 days'),
  (8,  'Философия',        '#14b8a6', NOW() - INTERVAL '82 days'),
  (9,  'Математика',       '#06b6d4', NOW() - INTERVAL '81 days'),
  (10, 'Искусство',        '#e11d48', NOW() - INTERVAL '80 days'),
  (11, 'Биология',         '#84cc16', NOW() - INTERVAL '79 days'),
  (12, 'Физика',           '#a855f7', NOW() - INTERVAL '78 days'),
  (13, 'Python',           '#facc15', NOW() - INTERVAL '77 days'),
  (14, 'TypeScript',       '#38bdf8', NOW() - INTERVAL '76 days'),
  (15, 'Алгоритмы',        '#fb923c', NOW() - INTERVAL '75 days'),
  (16, 'Продуктивность',   '#4ade80', NOW() - INTERVAL '74 days'),
  (17, 'Проект',           '#f472b6', NOW() - INTERVAL '73 days'),
  (18, 'Дизайн',           '#d946ef', NOW() - INTERVAL '44 days'),
  (19, 'Путешествия',      '#0ea5e9', NOW() - INTERVAL '43 days'),
  (20, 'Литература',       '#dc2626', NOW() - INTERVAL '42 days'),
  (21, 'Психология',       '#7c3aed', NOW() - INTERVAL '41 days'),
  (22, 'Экономика',        '#059669', NOW() - INTERVAL '40 days'),
  (23, 'Архитектура',      '#b45309', NOW() - INTERVAL '39 days'),
  (24, 'Музыка',           '#0d9488', NOW() - INTERVAL '38 days'),
  (25, 'Кино',             '#1d4ed8', NOW() - INTERVAL '37 days');

SELECT setval('"Tag_id_seq"', 25);

-- ============================================================
-- 3. ХРАНИЛИЩА
-- ============================================================
INSERT INTO "Storage" (id, name, path, is_public, owner_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES
  (1,  'Программирование и разработка', '/dev',        TRUE,  1, NOW() - INTERVAL '89 days', NOW() - INTERVAL '1 day'),
  (2,  'Личный дневник',                '/diary',      FALSE, 1, NOW() - INTERVAL '80 days', NOW() - INTERVAL '12 hours'),
  (3,  'Наука и технологии',            '/science',    TRUE,  2, NOW() - INTERVAL '74 days', NOW() - INTERVAL '2 days'),
  (4,  'Рабочие задачи и проекты',      '/work',       FALSE, 2, NOW() - INTERVAL '70 days', NOW() - INTERVAL '5 hours'),
  (5,  'Философия и размышления',        '/phil',      TRUE,  3, NOW() - INTERVAL '59 days', NOW() - INTERVAL '3 hours'),
  (6,  'Математика и физика',            '/mathphys',  TRUE,  3, NOW() - INTERVAL '58 days', NOW() - INTERVAL '1 day'),
  (7,  'Дизайн и искусство',             '/design',    TRUE,  4, NOW() - INTERVAL '44 days', NOW() - INTERVAL '30 minutes'),
  (8,  'Путевые заметки',                '/travel',    TRUE,  4, NOW() - INTERVAL '40 days', NOW() - INTERVAL '2 hours'),
  (9,  'История и цивилизации',          '/history',   TRUE,  5, NOW() - INTERVAL '29 days', NOW() - INTERVAL '4 hours'),
  (10, 'Литература и книги',             '/literature',TRUE,  5, NOW() - INTERVAL '28 days', NOW() - INTERVAL '1 hour'),
  (11, 'Продуктивность и GTD',           '/gtd',       TRUE,  1, NOW() - INTERVAL '50 days', NOW() - INTERVAL '6 hours'),
  (12, 'Черновики',                      '/drafts',    FALSE, 3, NOW() - INTERVAL '55 days', NOW() - INTERVAL '8 hours');

SELECT setval('"Storage_id_seq"', 12);

-- ============================================================
-- 4. ТЕГИ ХРАНИЛИЩ
-- ============================================================
INSERT INTO "StorageTag" (storage_id, tag_id, created_at) VALUES
  (1,  1,  NOW() - INTERVAL '88 days'),
  (1,  13, NOW() - INTERVAL '88 days'),
  (1,  14, NOW() - INTERVAL '88 days'),
  (1,  15, NOW() - INTERVAL '88 days'),
  (2,  4,  NOW() - INTERVAL '79 days'),
  (2,  16, NOW() - INTERVAL '79 days'),
  (3,  2,  NOW() - INTERVAL '73 days'),
  (3,  11, NOW() - INTERVAL '73 days'),
  (3,  12, NOW() - INTERVAL '73 days'),
  (4,  5,  NOW() - INTERVAL '69 days'),
  (4,  17, NOW() - INTERVAL '69 days'),
  (5,  8,  NOW() - INTERVAL '58 days'),
  (5,  6,  NOW() - INTERVAL '58 days'),
  (5,  21, NOW() - INTERVAL '58 days'),
  (6,  9,  NOW() - INTERVAL '57 days'),
  (6,  12, NOW() - INTERVAL '57 days'),
  (7,  18, NOW() - INTERVAL '43 days'),
  (7,  10, NOW() - INTERVAL '43 days'),
  (7,  23, NOW() - INTERVAL '43 days'),
  (8,  19, NOW() - INTERVAL '39 days'),
  (8,  4,  NOW() - INTERVAL '39 days'),
  (9,  3,  NOW() - INTERVAL '28 days'),
  (9,  6,  NOW() - INTERVAL '28 days'),
  (10, 20, NOW() - INTERVAL '27 days'),
  (10, 6,  NOW() - INTERVAL '27 days'),
  (11, 16, NOW() - INTERVAL '49 days'),
  (11, 7,  NOW() - INTERVAL '49 days'),
  (12, 8,  NOW() - INTERVAL '54 days');

-- ============================================================
-- 5. ЗАМЕТКИ
-- ============================================================

-- --- Хранилище 1: Программирование (Алексей) ---
INSERT INTO "Note" (id, title, content, is_public, storage_id, author_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES

(1, 'Введение в алгоритмы', E'# Введение в алгоритмы\n\nАлгоритм — это конечная последовательность чётко определённых инструкций для решения задачи.\n\n## Основные характеристики\n\n- **Конечность** — алгоритм должен завершаться\n- **Определённость** — каждый шаг должен быть точно определён\n- **Ввод/Вывод** — алгоритм принимает данные и возвращает результат\n- **Эффективность** — шаги должны быть выполнимы за конечное время\n\n## Сложность алгоритмов\n\n| Сложность  | Название          | Пример                    |\n|------------|-------------------|---------------------------|\n| O(1)       | Константная       | Доступ к элементу массива |\n| O(log n)   | Логарифмическая   | [[Бинарный поиск]]        |\n| O(n)       | Линейная          | Линейный поиск            |\n| O(n log n) | Линейно-лог.      | [[Быстрая сортировка]]    |\n| O(n²)      | Квадратичная      | [[Сортировка пузырьком]]  |\n\n## Пример: алгоритм Евклида\n\n```python\ndef gcd(a, b):\n    while b:\n        a, b = b, a % b\n    return a\n\nprint(gcd(48, 18))  # 6\n```\n\nСм. также: [[Структуры данных]], [[Python для начинающих]]',
 TRUE, 1, 1, NOW() - INTERVAL '88 days', NOW() - INTERVAL '10 days'),

(2, 'Сортировка пузырьком', E'# Сортировка пузырьком\n\nПростейший алгоритм сортировки. Хорош для обучения, неэффективен на больших данных.\n\n```python\ndef bubble_sort(arr):\n    n = len(arr)\n    for i in range(n):\n        swapped = False\n        for j in range(0, n - i - 1):\n            if arr[j] > arr[j + 1]:\n                arr[j], arr[j + 1] = arr[j + 1], arr[j]\n                swapped = True\n        if not swapped:\n            break  # Оптимизация: массив уже отсортирован\n    return arr\n```\n\n## Сложность\n\n| Случай      | Время | Память |\n|-------------|-------|--------|\n| Лучший      | O(n)  | O(1)   |\n| Средний     | O(n²) | O(1)   |\n| Худший      | O(n²) | O(1)   |\n\nСм. также: [[Введение в алгоритмы]], [[Быстрая сортировка]]',
 TRUE, 1, 1, NOW() - INTERVAL '87 days', NOW() - INTERVAL '20 days'),

(3, 'Быстрая сортировка', E'# Быстрая сортировка (QuickSort)\n\nОдин из самых эффективных алгоритмов сортировки на практике.\n\n## Идея разделяй и властвуй\n\n1. Выбрать опорный элемент (pivot)\n2. Разделить массив: меньше pivot — левая часть, больше — правая\n3. Рекурсивно отсортировать обе части\n\n```python\ndef quicksort(arr):\n    if len(arr) <= 1:\n        return arr\n    pivot = arr[len(arr) // 2]\n    left = [x for x in arr if x < pivot]\n    middle = [x for x in arr if x == pivot]\n    right = [x for x in arr if x > pivot]\n    return quicksort(left) + middle + quicksort(right)\n```\n\n## Выбор pivot\n\n- **Первый/последний элемент** — плохо для почти отсортированных массивов\n- **Случайный элемент** — хороший выбор\n- **Медиана трёх** — лучший выбор\n\n## Сложность\n\n| Случай  | Время      |\n|---------|------------|\n| Лучший  | O(n log n) |\n| Средний | O(n log n) |\n| Худший  | O(n²)      |\n\nСм. также: [[Введение в алгоритмы]], [[Сортировка пузырьком]]',
 TRUE, 1, 1, NOW() - INTERVAL '86 days', NOW() - INTERVAL '15 days'),

(4, 'Бинарный поиск', E'# Бинарный поиск\n\nЭффективный алгоритм поиска в **отсортированном** массиве за O(log n).\n\n## Итеративная реализация\n\n```python\ndef binary_search(arr, target):\n    left, right = 0, len(arr) - 1\n    while left <= right:\n        mid = (left + right) // 2\n        if arr[mid] == target:\n            return mid\n        elif arr[mid] < target:\n            left = mid + 1\n        else:\n            right = mid - 1\n    return -1\n```\n\n## Рекурсивная реализация\n\n```python\ndef binary_search_rec(arr, target, left, right):\n    if left > right:\n        return -1\n    mid = (left + right) // 2\n    if arr[mid] == target:\n        return mid\n    elif arr[mid] < target:\n        return binary_search_rec(arr, target, mid + 1, right)\n    else:\n        return binary_search_rec(arr, target, left, mid - 1)\n```\n\n## Применения\n\n- Поиск в отсортированном массиве\n- Поиск минимума функции на интервале\n- Задачи типа "найди первый x, для которого f(x) = true"\n\nСм. также: [[Введение в алгоритмы]], [[Структуры данных]]',
 TRUE, 1, 1, NOW() - INTERVAL '85 days', NOW() - INTERVAL '12 days'),

(5, 'Структуры данных', E'# Структуры данных\n\nСтруктура данных — способ организации и хранения данных.\n\n## Линейные структуры\n\n### Массив\n- Доступ: O(1), вставка/удаление: O(n)\n- Применение: матрицы, буферы\n\n### Связный список\n- Доступ: O(n), вставка/удаление: O(1)\n- Однонаправленный, двунаправленный, кольцевой\n\n### Стек (Stack) — LIFO\n```python\nstack = []\nstack.append(1)  # push\nstack.pop()      # pop\n```\n- Применение: отмена действий (Undo), рекурсия, DFS\n\n### Очередь (Queue) — FIFO\n```python\nfrom collections import deque\nq = deque()\nq.append(1)   # enqueue\nq.popleft()   # dequeue\n```\n- Применение: BFS, планировщик задач, буферы\n\n## Нелинейные структуры\n\n### Хэш-таблица\n- Среднее: O(1) для всех операций\n- Коллизии: chaining, open addressing\n\n### Дерево\n- BST: вставка/поиск/удаление O(log n)\n- AVL, Red-Black Tree — самобалансирующиеся\n- Применение: базы данных, файловые системы\n\n### Куча (Heap)\n- Max-heap, Min-heap\n- Вставка: O(log n), извлечение максимума: O(log n)\n- Применение: Priority Queue, [[Алгоритм Дейкстры]]\n\n### Граф\n- Представление: матрица смежности, список смежности\n- Применение: соцсети, маршруты, зависимости\n\nСм. также: [[Введение в алгоритмы]], [[Алгоритм Дейкстры]], [[Python для начинающих]]',
 TRUE, 1, 1, NOW() - INTERVAL '84 days', NOW() - INTERVAL '8 days'),

(6, 'Python для начинающих', E'# Python для начинающих\n\nPython — высокоуровневый язык с чистым синтаксисом и огромной экосистемой.\n\n## Базовые концепции\n\n```python\n# Типы данных\nname: str = "Алексей"\nage: int = 30\npi: float = 3.14159\nactive: bool = True\n\n# Коллекции\nfruits = ["яблоко", "банан"]           # list — изменяемый\ncolors = ("красный", "синий")          # tuple — неизменяемый\nunique = {1, 2, 3}                      # set — уникальные элементы\nperson = {"имя": "Алексей", "возр": 30} # dict — ключ: значение\n\n# Функции\ndef greet(name: str, greeting: str = "Привет") -> str:\n    return f"{greeting}, {name}!"\n\n# Lambda\nsquare = lambda x: x ** 2\n\n# List comprehension\nsquares = [x**2 for x in range(10) if x % 2 == 0]\n\n# Генераторы\ndef fibonacci():\n    a, b = 0, 1\n    while True:\n        yield a\n        a, b = b, a + b\n```\n\n## Декораторы\n\n```python\nimport time\n\ndef timer(func):\n    def wrapper(*args, **kwargs):\n        start = time.time()\n        result = func(*args, **kwargs)\n        print(f"Время: {time.time() - start:.4f}с")\n        return result\n    return wrapper\n\n@timer\ndef slow_function():\n    time.sleep(1)\n```\n\n## Классы\n\n```python\nclass Animal:\n    def __init__(self, name: str, sound: str):\n        self.name = name\n        self.sound = sound\n\n    def speak(self) -> str:\n        return f"{self.name} говорит {self.sound}!"\n\n    def __repr__(self) -> str:\n        return f"Animal({self.name!r})"\n\nclass Dog(Animal):\n    def __init__(self, name: str):\n        super().__init__(name, "гав")\n\n    def fetch(self) -> str:\n        return f"{self.name} принёс мяч!"\n```\n\nСм. также: [[Структуры данных]], [[Введение в алгоритмы]], [[Паттерны проектирования]]',
 TRUE, 1, 1, NOW() - INTERVAL '83 days', NOW() - INTERVAL '5 days'),

(7, 'Паттерны проектирования', E'# Паттерны проектирования\n\nТиповые решения повторяющихся проблем в проектировании ПО. Книга «Банды четырёх» (GoF) выделяет 23 паттерна.\n\n## Порождающие (Creational)\n\n### Singleton\n```python\nclass Singleton:\n    _instance = None\n\n    def __new__(cls):\n        if cls._instance is None:\n            cls._instance = super().__new__(cls)\n        return cls._instance\n```\n\n### Factory Method\n```python\nfrom abc import ABC, abstractmethod\n\nclass Creator(ABC):\n    @abstractmethod\n    def create_product(self): ...\n\nclass ConcreteCreator(Creator):\n    def create_product(self):\n        return ConcreteProduct()\n```\n\n## Структурные (Structural)\n\n### Decorator\n```python\nclass TextProcessor:\n    def process(self, text: str) -> str:\n        return text\n\nclass UpperCaseDecorator:\n    def __init__(self, processor):\n        self._processor = processor\n    def process(self, text: str) -> str:\n        return self._processor.process(text).upper()\n```\n\n## Поведенческие (Behavioral)\n\n### Observer\n```python\nclass EventEmitter:\n    def __init__(self):\n        self._listeners = []\n\n    def on(self, listener):\n        self._listeners.append(listener)\n\n    def emit(self, event):\n        for listener in self._listeners:\n            listener(event)\n```\n\n### Strategy\n```python\nclass Sorter:\n    def __init__(self, strategy):\n        self._strategy = strategy\n\n    def sort(self, data):\n        return self._strategy(data)\n\nsorter = Sorter(sorted)\nprint(sorter.sort([3, 1, 2]))\n```\n\nСм. также: [[Python для начинающих]], [[REST API и HTTP]], [[TypeScript основы]]',
 TRUE, 1, 1, NOW() - INTERVAL '82 days', NOW() - INTERVAL '3 days'),

(8, 'REST API и HTTP', E'# REST API и HTTP\n\nREST (Representational State Transfer) — архитектурный стиль для веб-сервисов.\n\n## Принципы REST\n\n1. **Клиент-сервер** — разделение ответственности\n2. **Stateless** — каждый запрос содержит всю необходимую информацию\n3. **Кэшируемость** — ответы помечаются как кэшируемые или нет\n4. **Единообразие интерфейса** — стандартные методы HTTP\n5. **Многоуровневость** — клиент не знает, общается ли он с сервером напрямую\n\n## HTTP-методы\n\n| Метод  | Семантика      | Идемпотентный | Безопасный |\n|--------|----------------|---------------|------------|\n| GET    | Получение      | ✅            | ✅         |\n| POST   | Создание       | ❌            | ❌         |\n| PUT    | Замена         | ✅            | ❌         |\n| PATCH  | Частичное обн. | ❌            | ❌         |\n| DELETE | Удаление       | ✅            | ❌         |\n| HEAD   | Метаданные     | ✅            | ✅         |\n\n## HTTP-коды\n\n- **200 OK** — всё хорошо\n- **201 Created** — ресурс создан\n- **204 No Content** — успех, нет тела\n- **400 Bad Request** — ошибка клиента\n- **401 Unauthorized** — нет аутентификации\n- **403 Forbidden** — нет прав\n- **404 Not Found** — ресурс не найден\n- **409 Conflict** — конфликт данных\n- **422 Unprocessable Entity** — невалидные данные\n- **500 Internal Server Error** — ошибка сервера\n- **503 Service Unavailable** — сервис недоступен\n\n## Пример REST API\n\n```\nGET    /api/users         — список пользователей\nPOST   /api/users         — создать пользователя\nGET    /api/users/:id     — получить пользователя\nPUT    /api/users/:id     — обновить пользователя\nDELETE /api/users/:id     — удалить пользователя\n```\n\n## Аутентификация\n\n- **Basic Auth** — base64(login:password) в заголовке\n- **Bearer Token (JWT)** — токен в заголовке Authorization\n- **API Key** — ключ в заголовке или параметре\n- **OAuth 2.0** — делегированный доступ\n\nСм. также: [[TypeScript основы]], [[Паттерны проектирования]], [[SQL и базы данных]]',
 TRUE, 1, 1, NOW() - INTERVAL '81 days', NOW() - INTERVAL '2 days'),

(9, 'TypeScript основы', E'# TypeScript — основы\n\nTypeScript — строго типизированный суперсет JavaScript от Microsoft.\n\n## Система типов\n\n```typescript\n// Примитивы\nlet name: string = "Алексей";\nlet age: number = 30;\nlet active: boolean = true;\nlet nothing: null = null;\nlet undef: undefined = undefined;\n\n// Массивы\nlet nums: number[] = [1, 2, 3];\nlet strs: Array<string> = ["a", "b"];\n\n// Кортежи\nlet pair: [string, number] = ["key", 42];\n\n// Union\ntype ID = string | number;\ntype Status = "active" | "inactive" | "pending";\n\n// Intersection\ntype AdminUser = User & Admin;\n```\n\n## Интерфейсы и типы\n\n```typescript\ninterface User {\n  readonly id: number;\n  name: string;\n  email: string;\n  age?: number;           // опциональное\n  greet(): string;\n}\n\ntype ApiResponse<T> = {\n  data: T;\n  status: number;\n  message: string;\n};\n```\n\n## Generics\n\n```typescript\nfunction first<T>(arr: T[]): T | undefined {\n  return arr[0];\n}\n\nclass Repository<T extends { id: number }> {\n  private items: T[] = [];\n\n  add(item: T): void {\n    this.items.push(item);\n  }\n\n  findById(id: number): T | undefined {\n    return this.items.find(i => i.id === id);\n  }\n}\n```\n\n## Utility Types\n\n```typescript\ntype PartialUser = Partial<User>;           // все поля опциональны\ntype RequiredUser = Required<User>;          // все поля обязательны\ntype ReadonlyUser = Readonly<User>;          // все поля readonly\ntype PickUser = Pick<User, "id" | "name">;  // только id и name\ntype OmitUser = Omit<User, "age">;          // без поля age\ntype RecordMap = Record<string, number>;     // словарь\n```\n\n## Декораторы\n\n```typescript\nfunction Log(target: any, key: string, descriptor: PropertyDescriptor) {\n  const original = descriptor.value;\n  descriptor.value = function (...args: any[]) {\n    console.log(`Вызов ${key}(${args})`);\n    return original.apply(this, args);\n  };\n  return descriptor;\n}\n```\n\nСм. также: [[REST API и HTTP]], [[Паттерны проектирования]]',
 TRUE, 1, 1, NOW() - INTERVAL '80 days', NOW() - INTERVAL '1 day'),

(10, 'Git и контроль версий', E'# Git — система контроля версий\n\nGit — распределённая СКВ, созданная Линусом Торвальдсом в 2005 году.\n\n## Основной рабочий процесс\n\n```bash\ngit init                          # инициализация\ngit clone <url>                   # клонировать\ngit status                        # состояние\ngit add .                         # добавить всё\ngit commit -m "feat: add auth"    # коммит\ngit push origin main              # отправить\ngit pull --rebase                 # получить (с rebase)\n```\n\n## Ветки\n\n```bash\ngit branch feature/login          # создать\ngit switch feature/login          # переключиться\ngit switch -c hotfix/bug          # создать и переключиться\ngit merge feature/login           # слить\ngit rebase main                   # перебазировать\ngit branch -d feature/login       # удалить\n```\n\n## Полезные команды\n\n```bash\ngit log --oneline --graph --all   # красивый граф\ngit diff HEAD~1                   # изменения последнего коммита\ngit stash                         # спрятать изменения\ngit stash pop                     # восстановить\ngit cherry-pick <hash>            # перенести коммит\ngit bisect start                  # поиск бага бинарным поиском\n```\n\n## Conventional Commits\n\n```\nfeat:     новая функциональность\nfix:      исправление бага\ndocs:     документация\nstyle:    форматирование\nrefactor: рефакторинг\ntest:     тесты\nchore:    обслуживание\n```\n\n## .gitignore\n\n```\nnode_modules/\n.env\n.env.local\n*.log\ndist/\nbuild/\n.DS_Store\n```\n\nСм. также: [[REST API и HTTP]], [[Docker и контейнеризация]]',
 TRUE, 1, 1, NOW() - INTERVAL '79 days', NOW() - INTERVAL '4 days'),

(11, 'Docker и контейнеризация', E'# Docker и контейнеризация\n\nDocker — платформа для разработки, доставки и запуска приложений в контейнерах.\n\n## Ключевые концепции\n\n- **Image** — шаблон (read-only слои файловой системы)\n- **Container** — запущенный экземпляр image\n- **Dockerfile** — инструкции для сборки image\n- **Registry** — хранилище images (Docker Hub, GHCR)\n- **Volume** — персистентное хранилище данных\n- **Network** — сеть между контейнерами\n\n## Dockerfile\n\n```dockerfile\n# Многоэтапная сборка\nFROM node:20-alpine AS builder\nWORKDIR /app\nCOPY package*.json ./\nRUN npm ci --only=production\nCOPY . .\nRUN npm run build\n\nFROM node:20-alpine AS runner\nWORKDIR /app\nCOPY --from=builder /app/dist ./dist\nCOPY --from=builder /app/node_modules ./node_modules\nEXPOSE 3000\nCMD ["node", "dist/index.js"]\n```\n\n## Docker Compose\n\n```yaml\nservices:\n  app:\n    build: .\n    ports:\n      - "3000:3000"\n    environment:\n      - DATABASE_URL=postgresql://postgres:pass@db:5432/mydb\n    depends_on:\n      db:\n        condition: service_healthy\n\n  db:\n    image: postgres:16-alpine\n    environment:\n      POSTGRES_PASSWORD: pass\n      POSTGRES_DB: mydb\n    volumes:\n      - pgdata:/var/lib/postgresql/data\n    healthcheck:\n      test: ["CMD-SHELL", "pg_isready -U postgres"]\n      interval: 5s\n      retries: 5\n\nvolumes:\n  pgdata:\n```\n\n## Основные команды\n\n```bash\ndocker build -t myapp .           # собрать образ\ndocker run -p 3000:3000 myapp     # запустить\ndocker compose up -d              # запустить стек\ndocker compose down               # остановить\ndocker logs -f <container>        # логи\ndocker exec -it <container> sh    # войти в контейнер\ndocker system prune               # очистить\n```\n\nСм. также: [[Git и контроль версий]], [[SQL и базы данных]]',
 TRUE, 1, 1, NOW() - INTERVAL '78 days', NOW() - INTERVAL '6 days'),

(12, 'SQL и базы данных', E'# SQL и базы данных\n\nSQL (Structured Query Language) — стандартный язык для работы с реляционными СУБД.\n\n## Основные команды\n\n```sql\n-- DDL: определение структуры\nCREATE TABLE users (\n  id      SERIAL PRIMARY KEY,\n  email   VARCHAR(255) UNIQUE NOT NULL,\n  name    VARCHAR(100),\n  role    VARCHAR(20) DEFAULT ''user'',\n  created_at TIMESTAMP DEFAULT NOW()\n);\n\n-- DML: манипуляция данными\nINSERT INTO users (email, name) VALUES (''alex@example.com'', ''Алексей'');\nSELECT id, name, email FROM users WHERE role = ''admin'';\nUPDATE users SET role = ''admin'' WHERE id = 1;\nDELETE FROM users WHERE created_at < NOW() - INTERVAL ''1 year'';\n```\n\n## JOIN\n\n```sql\n-- INNER JOIN: только совпадения\nSELECT u.name, p.title\nFROM users u\nINNER JOIN posts p ON p.author_id = u.id;\n\n-- LEFT JOIN: все из users + совпадения из posts\nSELECT u.name, COUNT(p.id) AS post_count\nFROM users u\nLEFT JOIN posts p ON p.author_id = u.id\nGROUP BY u.id, u.name\nORDER BY post_count DESC;\n```\n\n## Индексы\n\n```sql\n-- Простой индекс\nCREATE INDEX idx_users_email ON users(email);\n\n-- Составной индекс\nCREATE INDEX idx_posts_author_created\n  ON posts(author_id, created_at DESC);\n\n-- Уникальный индекс\nCREATE UNIQUE INDEX idx_users_email_unique ON users(email);\n\n-- EXPLAIN ANALYZE для анализа запроса\nEXPLAIN ANALYZE SELECT * FROM users WHERE email = ''test@test.com'';\n```\n\n## Транзакции\n\n```sql\nBEGIN;\n  UPDATE accounts SET balance = balance - 500 WHERE id = 1;\n  UPDATE accounts SET balance = balance + 500 WHERE id = 2;\nCOMMIT;  -- или ROLLBACK при ошибке\n```\n\n## PostgreSQL-специфика\n\n```sql\n-- JSONB\nSELECT data->>''name'' FROM documents WHERE data @> ''{\"status\": \"active\"}'';\n\n-- Full-text search\nSELECT * FROM notes WHERE to_tsvector(''russian'', content) @@ plainto_tsquery(''russian'', ''алгоритм'');\n\n-- CTE (Common Table Expression)\nWITH ranked AS (\n  SELECT *, ROW_NUMBER() OVER (PARTITION BY author_id ORDER BY created_at DESC) AS rn\n  FROM posts\n)\nSELECT * FROM ranked WHERE rn = 1;\n```\n\nСм. также: [[REST API и HTTP]], [[Docker и контейнеризация]]',
 TRUE, 1, 1, NOW() - INTERVAL '77 days', NOW() - INTERVAL '3 days'),

(13, 'Алгоритм Дейкстры', E'# Алгоритм Дейкстры\n\nАлгоритм нахождения кратчайших путей от одной вершины до всех остальных в графе с неотрицательными весами.\n\n## Идея\n\n1. Начать с исходной вершины, расстояние до неё = 0\n2. Для всех остальных вершин расстояние = ∞\n3. На каждом шаге выбирать непосещённую вершину с минимальным расстоянием\n4. Обновлять расстояния до соседей\n5. Повторять до посещения всех вершин\n\n## Реализация (с Priority Queue)\n\n```python\nimport heapq\n\ndef dijkstra(graph, start):\n    distances = {node: float(''inf'') for node in graph}\n    distances[start] = 0\n    pq = [(0, start)]  # (distance, node)\n\n    while pq:\n        current_dist, current = heapq.heappop(pq)\n\n        if current_dist > distances[current]:\n            continue\n\n        for neighbor, weight in graph[current].items():\n            distance = current_dist + weight\n            if distance < distances[neighbor]:\n                distances[neighbor] = distance\n                heapq.heappush(pq, (distance, neighbor))\n\n    return distances\n\n# Граф: {вершина: {сосед: вес}}\ngraph = {\n    ''A'': {''B'': 1, ''C'': 4},\n    ''B'': {''C'': 2, ''D'': 5},\n    ''C'': {''D'': 1},\n    ''D'': {}\n}\nprint(dijkstra(graph, ''A''))\n# {''A'': 0, ''B'': 1, ''C'': 3, ''D'': 4}\n```\n\n## Сложность\n\n- Простая реализация: O(V²)\n- С бинарной кучей: O((V + E) log V)\n- С кучей Фибоначчи: O(V log V + E)\n\n## Ограничение\n\nНе работает с отрицательными весами рёбер. Для этого есть алгоритм Беллмана-Форда.\n\nСм. также: [[Структуры данных]], [[Введение в алгоритмы]]',
 TRUE, 1, 1, NOW() - INTERVAL '76 days', NOW() - INTERVAL '7 days'),

(14, 'Функциональное программирование', E'# Функциональное программирование\n\nПарадигма, основанная на вычислении функций и избегании изменяемого состояния.\n\n## Основные концепции\n\n### Чистые функции\nВсегда возвращают одинаковый результат при одинаковых аргументах, без побочных эффектов.\n\n```python\n# Нечистая функция (зависит от внешнего состояния)\ntax_rate = 0.2\ndef calculate_tax_impure(price):\n    return price * tax_rate  # зависит от внешней переменной\n\n# Чистая функция\ndef calculate_tax(price: float, tax_rate: float) -> float:\n    return price * tax_rate\n```\n\n### Неизменяемость (Immutability)\n\n```python\n# Вместо изменения — создаём новое\noriginal = (1, 2, 3)\nnew = original + (4,)  # кортежи неизменяемы\n```\n\n### Функции высшего порядка\n\n```python\nfrom functools import reduce\n\nnumbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]\n\nevens = list(filter(lambda x: x % 2 == 0, numbers))  # [2,4,6,8,10]\nsquared = list(map(lambda x: x ** 2, numbers))        # [1,4,9,16,...]\ntotal = reduce(lambda acc, x: acc + x, numbers)        # 55\n\n# Цепочка с functools\nfrom functools import partial\n\ndef power(exp, base):\n    return base ** exp\n\nsquare = partial(power, 2)  # фиксируем exp=2\ncube = partial(power, 3)\n```\n\n### Каррирование\n\n```python\ndef curry_add(x):\n    def inner(y):\n        return x + y\n    return inner\n\nadd5 = curry_add(5)\nprint(add5(3))   # 8\nprint(add5(10))  # 15\n```\n\n## Монады (упрощённо)\n\nКонтейнеры для значений с определённым поведением:\n- **Maybe/Option** — обработка None\n- **Result/Either** — обработка ошибок\n- **List** — недетерминированные вычисления\n\n```python\nfrom typing import Optional\n\ndef safe_divide(a: float, b: float) -> Optional[float]:\n    if b == 0:\n        return None\n    return a / b\n\nresult = safe_divide(10, 2)\nif result is not None:\n    print(result * 2)\n```\n\nСм. также: [[Python для начинающих]], [[Паттерны проектирования]]',
 TRUE, 1, 1, NOW() - INTERVAL '75 days', NOW() - INTERVAL '9 days'),

(15, 'Тестирование ПО', E'# Тестирование программного обеспечения\n\n## Пирамида тестирования\n\n```\n         /\\  E2E Tests (мало, медленно)\n        /  \\\n       /----\\\n      / Integ \\  Integration Tests\n     /----------\\\n    / Unit Tests  \\  (много, быстро)\n   /--------------\\\n```\n\n## Unit-тесты на Python (pytest)\n\n```python\nimport pytest\n\ndef add(a: int, b: int) -> int:\n    return a + b\n\nclass TestAdd:\n    def test_positive_numbers(self):\n        assert add(2, 3) == 5\n\n    def test_negative_numbers(self):\n        assert add(-1, -2) == -3\n\n    def test_zero(self):\n        assert add(0, 5) == 5\n\n    @pytest.mark.parametrize("a, b, expected", [\n        (1, 2, 3),\n        (0, 0, 0),\n        (-1, 1, 0),\n    ])\n    def test_parametrized(self, a, b, expected):\n        assert add(a, b) == expected\n```\n\n## Моки и фикстуры\n\n```python\nfrom unittest.mock import MagicMock, patch\n\ndef test_send_email():\n    with patch(''smtplib.SMTP'') as mock_smtp:\n        mock_server = MagicMock()\n        mock_smtp.return_value.__enter__.return_value = mock_server\n\n        send_email("test@test.com", "Привет")\n\n        mock_server.sendmail.assert_called_once()\n```\n\n## TDD (Test-Driven Development)\n\n1. **Red** — написать тест, который падает\n2. **Green** — написать минимальный код, чтобы тест прошёл\n3. **Refactor** — улучшить код без изменения поведения\n\n## Метрики качества\n\n- **Code Coverage** — процент покрытого тестами кода\n- **Mutation Testing** — проверка качества тестов\n- **Cyclomatic Complexity** — сложность кода\n\nСм. также: [[Python для начинающих]], [[Git и контроль версий]]',
 TRUE, 1, 1, NOW() - INTERVAL '74 days', NOW() - INTERVAL '11 days'),

-- Личный дневник Алексея (приватное хранилище)
(16, 'Мои цели на год', E'# Цели на 2025 год\n\n## Карьера\n\n- [ ] Освоить Rust и системное программирование\n- [x] Освоить TypeScript на продвинутом уровне\n- [ ] Получить повышение до Senior Developer\n- [ ] Выступить на конференции или митапе\n- [ ] Запустить pet-project\n\n## Образование\n\n- [x] Прочитать Clean Code\n- [x] Прочитать Clean Architecture\n- [ ] Прочитать DDIA (Designing Data-Intensive Applications)\n- [ ] Пройти курс по Machine Learning\n- [ ] Получить сертификат AWS Solutions Architect\n\n## Здоровье и личное\n\n- [ ] Заниматься спортом 3 раза в неделю\n- [ ] Медитировать каждый день\n- [ ] Путешествие (Япония или Исландия)\n\n## Прогресс по кварталам\n\n| Цель                    | Q1 | Q2 | Q3 | Q4 |\n|-------------------------|----|----|----|----|---|\n| TypeScript              | ✅ | —  | —  | —  |\n| Clean Code              | ✅ | —  | —  | —  |\n| Спорт                   | 🔄 | 🔄 | ⏳ | ⏳ |\n| Pet-project             | ❌ | 🔄 | ⏳ | ⏳ |\n\nСм. также: [[Личные заметки]], [[Продуктивность — система]]',
 FALSE, 2, 1, NOW() - INTERVAL '60 days', NOW() - INTERVAL '5 days'),

(17, 'Личные заметки', E'# Личные заметки\n\n## О программировании\n\n> «Любой дурак может написать код, который понимает компьютер. Хороший программист пишет код, который понимает человек.» — Мартин Фаулер\n\n> «Сначала сделай так, чтобы работало. Потом — правильно. Потом — быстро.» — Кент Бек\n\n> «Простота — необходимое условие надёжности.» — Эдсгер Дейкстра\n\n## Книги в очереди\n\n1. ✅ Clean Code — Martin\n2. ✅ Clean Architecture — Martin\n3. 🔄 DDIA — Kleppmann\n4. ⏳ The Pragmatic Programmer\n5. ⏳ SICP — Abelson & Sussman\n6. ⏳ Programming Rust — Blandy\n\n## Идеи для pet-projects\n\n- CLI-инструмент для управления задачами\n- Telegram-бот для учёта расходов\n- Статический генератор сайтов\n- Реализация HTTP-сервера с нуля\n\n## Размышления\n\nПродуктивность — это не о том, чтобы делать больше, а о том, чтобы делать правильные вещи в правильное время.\n\nСм. также: [[Мои цели на год]]',
 FALSE, 2, 1, NOW() - INTERVAL '55 days', NOW() - INTERVAL '2 days');

-- --- Хранилище 3: Наука (Марина) ---
INSERT INTO "Note" (id, title, content, is_public, storage_id, author_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES

(18, 'Клетка — основа жизни', E'# Клетка — основа жизни\n\nКлетка — структурная и функциональная единица всего живого.\n\n## Прокариоты vs Эукариоты\n\n| Признак         | Прокариоты       | Эукариоты              |\n|-----------------|------------------|------------------------|\n| Ядро            | Нет              | Есть, с оболочкой      |\n| Размер          | 1–10 мкм         | 10–100 мкм             |\n| Митохондрии     | Нет              | Есть                   |\n| ДНК             | Кольцевая        | Линейная в хромосомах  |\n| Примеры         | Бактерии, arqueи | Грибы, растения, животные |\n\n## Органеллы эукариотической клетки\n\n| Органелла         | Функция                                |\n|-------------------|----------------------------------------|\n| Ядро              | Хранение ДНК, управление              |\n| Митохондрия       | Производство АТФ (дыхание)            |\n| Рибосома          | Синтез белков                          |\n| ЭПС (шерох.)      | Синтез белков, транспорт              |\n| ЭПС (гладк.)      | Синтез липидов, детоксикация          |\n| Аппарат Гольджи   | Упаковка и секреция веществ           |\n| Лизосома          | Переваривание и утилизация            |\n| Пероксисома       | Обезвреживание H₂O₂                   |\n| Хлоропласт        | Фотосинтез (только у растений)        |\n| Цитоскелет        | Поддержание формы, движение           |\n\n## Клеточный цикл\n\n```\nG1 (рост) → S (репликация ДНК) → G2 (подготовка) → M (митоз)\n                ↑                                          |\n                └──────────────────────────────────────────┘\n```\n\n**Митоз:** профаза → метафаза → анафаза → телофаза → цитокинез\n**Мейоз:** два деления, образование гамет с n хромосомами\n\nСм. также: [[ДНК и генетика]], [[Эволюция и естественный отбор]]',
 TRUE, 3, 2, NOW() - INTERVAL '73 days', NOW() - INTERVAL '7 days'),

(19, 'ДНК и генетика', E'# ДНК и генетика\n\n## Структура ДНК\n\n- Двойная спираль (Уотсон и Крик, 1953)\n- Мономер: нуклеотид = сахар + фосфат + основание\n- Основания: **А-Т** (2 связи), **Г-Ц** (3 связи)\n- Антипараллельные цепи (5′→3′ и 3′→5′)\n\n## Центральная догма\n\n```\nДНК ──[транскрипция]──► мРНК ──[трансляция]──► Белок\n ↑\n[репликация]\n```\n\n## Репликация\n\n- Полуконсервативная: каждая новая молекула содержит одну старую цепь\n- Фермент: ДНК-полимераза (работает только в направлении 5′→3′)\n- Ведущая нить (непрерывно) и отстающая нить (фрагменты Оказаки)\n\n## Генетический код\n\n- 64 кодона → 20 аминокислот (вырожденность)\n- Старт-кодон: AUG (метионин)\n- Стоп-кодоны: UAA, UAG, UGA\n\n## Законы Менделя\n\n1. **Закон единообразия:** F1 от двух гомозигот — единообразен\n2. **Закон расщепления:** F2 — расщепление 3:1\n3. **Закон независимого наследования:** гены разных хромосом наследуются независимо\n\n## CRISPR-Cas9\n\nРедактирование генома:\n1. gRNA направляет Cas9 к нужному участку ДНК\n2. Cas9 делает двухцепочечный разрыв\n3. Клетка восстанавливает разрыв (с ошибками = нокаут, или точно по шаблону)\n\nПрименения: генная терапия, устойчивые культуры, биомедицина.\n\nСм. также: [[Клетка — основа жизни]], [[Эволюция и естественный отбор]], [[Нейронные сети и ИИ]]',
 TRUE, 3, 2, NOW() - INTERVAL '72 days', NOW() - INTERVAL '6 days'),

(20, 'Эволюция и естественный отбор', E'# Эволюция и естественный отбор\n\n## Дарвин и «Происхождение видов» (1859)\n\nЧетыре условия естественного отбора:\n1. **Вариация** — особи различаются по признакам\n2. **Наследование** — признаки передаются потомкам\n3. **Репродуктивный успех** — признаки влияют на выживаемость\n4. **Время** — процесс идёт поколениями\n\n## Механизмы эволюции\n\n| Механизм                | Описание                                  |\n|-------------------------|-------------------------------------------|\n| Естественный отбор      | Адаптивные признаки распространяются     |\n| Половой отбор           | Признаки, увеличивающие репродукцию      |\n| Дрейф генов             | Случайные изменения частот аллелей       |\n| Мутации                 | Источник новой изменчивости              |\n| Рекомбинация            | Перетасовка генов при мейозе             |\n| Поток генов             | Обмен генами между популяциями          |\n\n## Доказательства эволюции\n\n- **Палеонтология:** ископаемые останки, переходные формы\n- **Сравнительная анатомия:** гомологичные органы (рука человека, крыло птицы, плавник кита)\n- **Молекулярная биология:** сходство ДНК и белков\n- **Биогеография:** эндемики Галапагос\n- **Прямые наблюдения:** резистентность бактерий, вьюрки Дарвина\n\n## Видообразование\n\n- **Аллопатрическое:** географическая изоляция\n- **Симпатрическое:** изоляция без географии (поведение, экология)\n- **Полиплоидия:** у растений — удвоение хромосом\n\nСм. также: [[Клетка — основа жизни]], [[ДНК и генетика]], [[Квантовая физика]]',
 TRUE, 3, 2, NOW() - INTERVAL '71 days', NOW() - INTERVAL '5 days'),

(21, 'Квантовая физика', E'# Квантовая физика\n\nОбласть физики, описывающая поведение материи и энергии на масштабах атомов и субатомных частиц.\n\n## Ключевые принципы\n\n### Квантование\nЭнергия дискретна: E = hν (постоянная Планка h = 6.626×10⁻³⁴ Дж·с)\n\n### Корпускулярно-волновой дуализм\nЧастицы ведут себя и как волны, и как частицы. Длина волны де Бройля:\n```\nλ = h / mv\n```\n\n### Принцип неопределённости Гейзенберга\n```\nΔx · Δp ≥ ℏ/2\nΔE · Δt ≥ ℏ/2\n```\n\n### Суперпозиция и коллапс волновой функции\n- Система в суперпозиции состояний до измерения\n- Измерение «схлопывает» волновую функцию в одно состояние\n\n### Квантовая запутанность\n- Частицы могут быть связаны мгновенно на любом расстоянии\n- Не нарушает принцип относительности (нет передачи информации)\n\n## Уравнение Шрёдингера\n\n```\niℏ ∂Ψ/∂t = ĤΨ\n```\n\n## Интерпретации\n\n- **Копенгагенская:** волновая функция — вероятности, не реальность\n- **Многомировая (Эверетт):** все исходы происходят в разных мирах\n- **Пилотная волна (Бом):** частица + направляющая волна\n\n## Применения\n\n- Лазеры, светодиоды\n- Транзисторы, полупроводники\n- МРТ\n- Квантовые компьютеры (кубиты)\n- Квантовая криптография\n\nСм. также: [[Теория относительности]], [[Термодинамика]]',
 TRUE, 3, 2, NOW() - INTERVAL '70 days', NOW() - INTERVAL '4 days'),

(22, 'Теория относительности', E'# Теория относительности\n\n## Специальная теория относительности (1905)\n\n### Два постулата\n1. Законы физики одинаковы во всех инерциальных системах отсчёта\n2. Скорость света c ≈ 3×10⁸ м/с постоянна и не зависит от движения источника\n\n### Релятивистские эффекты\n\n**Замедление времени:**\n```\nt′ = t · γ,  где γ = 1/√(1 − v²/c²)\n```\n\n**Сокращение длины:**\n```\nL′ = L / γ\n```\n\n**Релятивистская масса и E = mc²:**\n```\nE² = (pc)² + (m₀c²)²\nE = m₀c² (для покоящегося тела)\n```\n\n**Практика:** GPS-спутники движутся со скоростью 14000 км/ч — за сутки их часы отстают на ~7 мкс относительно земных.\n\n## Общая теория относительности (1915)\n\nГравитация — не сила, а **искривление пространства-времени** массой и энергией.\n\n```\nGμν = 8πG/c⁴ · Tμν\n```\n\n### Предсказания ОТО\n- Отклонение света вблизи Солнца (подтверждено Эддингтоном, 1919)\n- Гравитационное красное смещение\n- Прецессия орбиты Меркурия\n- Гравитационные волны (LIGO, 2015)\n- Чёрные дыры и горизонт событий\n- Расширение Вселенной (Фридман, Хаббл)\n\n## Парадоксы\n\n**Парадокс близнецов:** один из близнецов летит к звезде и обратно — по возвращении он моложе. Подтверждено экспериментами с атомными часами.\n\nСм. также: [[Квантовая физика]], [[Термодинамика]]',
 TRUE, 3, 2, NOW() - INTERVAL '69 days', NOW() - INTERVAL '3 days'),

(23, 'Нейронные сети и ИИ', E'# Нейронные сети и искусственный интеллект\n\n## Биологическая аналогия\n\nИскусственный нейрон моделирует биологический:\n- Входы (дендриты) → взвешенная сумма → функция активации → выход (аксон)\n\n```python\nimport numpy as np\n\ndef neuron(inputs, weights, bias):\n    z = np.dot(inputs, weights) + bias\n    return sigmoid(z)\n\ndef sigmoid(x):\n    return 1 / (1 + np.exp(-x))\n```\n\n## Архитектуры\n\n### Полносвязные сети (MLP)\n- Входной слой → скрытые слои → выходной слой\n- Применение: классификация, регрессия\n\n### Свёрточные сети (CNN)\n- Свёртки для извлечения пространственных признаков\n- Применение: распознавание изображений (ResNet, VGG, EfficientNet)\n\n### Рекуррентные сети (RNN, LSTM, GRU)\n- Память о предыдущих состояниях\n- Применение: текст, временные ряды\n\n### Трансформеры\n- Механизм внимания (Attention)\n- Применение: NLP, GPT, BERT, Vision Transformer\n\n## Обучение\n\n```\n1. Прямой проход (forward pass): вычислить предсказание\n2. Вычислить функцию потерь (loss)\n3. Обратный проход (backpropagation): вычислить градиенты\n4. Обновить веса (SGD, Adam, AdamW)\n5. Повторить (эпоха за эпохой)\n```\n\n## Функции активации\n\n| Функция   | Формула           | Применение     |\n|-----------|-------------------|----------------|\n| Sigmoid   | 1/(1+e⁻ˣ)        | Бинарная класс.|\n| Tanh      | (eˣ−e⁻ˣ)/(eˣ+e⁻ˣ)| RNN           |\n| ReLU      | max(0, x)         | Скрытые слои  |\n| Softmax   | eˣᵢ/Σeˣⱼ         | Многокл. класс.|\n\n## Ключевые концепции\n\n- **Переобучение** → регуляризация (L1/L2, Dropout, BatchNorm)\n- **Недообучение** → больше данных, сложнее модель\n- **Transfer Learning** — дообучение предобученных моделей\n\nСм. также: [[ДНК и генетика]], [[Квантовая физика]]',
 TRUE, 3, 2, NOW() - INTERVAL '68 days', NOW() - INTERVAL '8 days'),

(24, 'Термодинамика', E'# Термодинамика\n\nНаука о тепле, работе и их взаимных превращениях.\n\n## Четыре начала\n\n### Нулевое начало\nЕсли A и B в тепловом равновесии с C, то A и B тоже в равновесии. (Определяет температуру как физическую величину)\n\n### Первое начало (Сохранение энергии)\n```\nΔU = Q − W\n```\nИзменение внутренней энергии = теплота − совершённая работа.\n\n**Следствие:** вечный двигатель первого рода невозможен.\n\n### Второе начало\n```\nΔS ≥ 0 (для изолированных систем)\n```\nЭнтропия замкнутой системы не убывает.\n\n**Следствие:** теплота не переходит самопроизвольно от холодного тела к горячему. КПД теплового двигателя < 1.\n\n**Цикл Карно — максимальный КПД:**\n```\nη = 1 − T_cold/T_hot\n```\n\n### Третье начало (Теорема Нернста)\nПри T → 0 К энтропия кристаллического вещества → 0.\n\n## Энтропия и стрела времени\n\nВторое начало задаёт **направление времени**: прошлое → будущее — это направление роста энтропии Вселенной.\n\n## Статистическая механика\n\nБольцман: энтропия — логарифм числа микросостояний:\n```\nS = k_B · ln(W)\nk_B = 1.38×10⁻²³ Дж/К — постоянная Больцмана\n```\n\nСм. также: [[Квантовая физика]], [[Теория относительности]]',
 TRUE, 3, 2, NOW() - INTERVAL '67 days', NOW() - INTERVAL '9 days'),

-- Рабочие задачи Марины (приватное)
(25, 'Текущие проекты', E'# Текущие рабочие проекты\n\n## Проект А: Геномный анализ\n\n**Статус:** 🔄 В процессе | **Дедлайн:** конец квартала\n\n- [x] Настройка пайплайна обработки данных\n- [x] Первичный анализ выборки (n=200)\n- [ ] Статистическая обработка результатов\n- [ ] Написание статьи для журнала\n- [ ] Рецензирование\n\n## Проект Б: Онлайн-курс по биологии\n\n**Статус:** ✅ Завершён\n\nМатериалы опубликованы на платформе. 1200 студентов.\n\n## Проект В: Гравнт РФФИ\n\n**Статус:** ⏳ Планирование | **Подача:** следующий месяц\n\n- [ ] Подготовить научное обоснование\n- [ ] Составить бюджет\n- [ ] Собрать команду\n\n## Встречи\n\n| Дата       | Время | Тема                            |\n|------------|-------|----------------------------------|\n| Пн 10:00   | 1ч    | Планёрка лаборатории            |\n| Ср 14:00   | 2ч    | Обсуждение статьи с научруком   |\n| Пт 16:00   | 1ч    | Семинар кафедры                 |\n\n## Идеи для следующего проекта\n\n- Применение ML для предсказания структуры белков\n- Коллаборация с кафедрой биоинформатики\n- Участие в международном консорциуме',
 FALSE, 4, 2, NOW() - INTERVAL '50 days', NOW() - INTERVAL '1 day');

-- --- Хранилище 5: Философия (Дмитрий) ---
INSERT INTO "Note" (id, title, content, is_public, storage_id, author_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES

(26, 'Что такое сознание?', E'# Что такое сознание?\n\nСознание — одна из самых глубоких нерешённых загадок науки и философии.\n\n## «Трудная проблема» Чалмерса\n\n- **Лёгкие проблемы:** объяснить когнитивные функции — внимание, память, обучение\n- **Трудная проблема:** почему вообще существует субъективный опыт? Почему физические процессы порождают *квалиа*?\n\n> «Почему что-то ощущается как что-то?»\n\n## Основные теории\n\n### Дуализм (Декарт)\nСознание и тело — разные субстанции. *Res cogitans* и *res extensa*.\n\n*Проблема:* как они взаимодействуют? (психофизическая проблема)\n\n### Физикализм/Материализм\nСознание — физические процессы в мозге.\n- **Элиминативный материализм** (Черчленд): понятия сознания нужно устранить из науки\n- **Функционализм**: важна функциональная организация, а не субстрат\n\n### Панпсихизм\nСознание — фундаментальное свойство материи. Интегрированная информационная теория (IIT) Тонони.\n\n### Мистерианство (МакГинн)\nСознание реально, но человеческий разум когнитивно закрыт для его понимания.\n\n## Квалиа\n\n- **Мысленный эксперимент Мэри** (Джексон): Мэри знает всё о физике цвета, но никогда не видела красного. Узнаёт ли она что-то новое, увидев красное впервые?\n- **Обращённое спектры:** возможно, что ваш красный — мой зелёный?\n\n## Может ли ИИ быть сознательным?\n\n[[Мысленный эксперимент Китайская комната]] Сёрла показывает: синтаксис ≠ семантика. Но функционалист возразит...\n\nСм. также: [[Свобода воли и детерминизм]], [[Мысленный эксперимент Китайская комната]], [[Этика и мораль]]',
 TRUE, 5, 3, NOW() - INTERVAL '58 days', NOW() - INTERVAL '2 hours'),

(27, 'Свобода воли и детерминизм', E'# Свобода воли и детерминизм\n\n## Три позиции\n\n### Жёсткий детерминизм\nВсе события полностью определены предшествующими причинами. Свободы воли нет.\n\n*Аргумент от физики:* нейроны работают по физическим законам → решения детерминированы.\n\n### Жёсткий инкомпатибилизм\nНи детерминизм, ни индетерминизм (случайность) несовместимы с моральной ответственностью.\n\n### Компатибилизм\nСвобода воли совместима с детерминизмом. Свобода = действие согласно своим желаниям без внешнего принуждения.\n\n*Главные компатибилисты:* Юм, Кант, Франкфурт, Деннет.\n\n**Иерархическая теория Франкфурта:**\n- Желания 1-го порядка: «хочу покурить»\n- Желания 2-го порядка: «хочу не хотеть курить»\n- Воля свободна, если 2-й порядок соответствует 1-му\n\n## Нейронаука\n\n**Эксперименты Либета (1983):** потенциал готовности в мозге за 550 мс до действия, осознание желания — за 200 мс. Но:\n- Потенциал готовности ≠ необратимое решение\n- Возможность «вето» сохраняется\n\n**Деннет:** Либет обнаружил не отсутствие свободы воли, а то, что мозг работает быстрее сознания — и это нормально.\n\n## Практические следствия\n\nДаже если свободы воли нет, нам нельзя жить, не принимая решений. Понятие ответственности — необходимое социальное соглашение.\n\nСм. также: [[Что такое сознание?]], [[Этика и мораль]]',
 TRUE, 5, 3, NOW() - INTERVAL '57 days', NOW() - INTERVAL '1 day'),

(28, 'Этика и мораль', E'# Этика и мораль\n\nЭтика изучает вопросы: что хорошо? Что правильно? Как жить?\n\n## Нормативные теории\n\n### Утилитаризм (Бентам, Милль)\n\n> Наибольшее счастье наибольшего числа людей\n\n- **Действий** (Act): в каждой ситуации — действие, максимизирующее пользу\n- **Правил** (Rule): следование правилам, которые обычно максимизируют пользу\n\n*Проблемы:* обоснование убийства одного ради пятерых; измерение счастья\n\n### Деонтология (Кант)\n\n**Категорический императив:**\n1. «Поступай только согласно тому принципу, который ты мог бы хотеть сделать всеобщим законом»\n2. «Поступай так, чтобы ты всегда относился к человеку как к цели, и никогда как к средству»\n\n*Проблема:* что делать при конфликте долгов?\n\n### Этика добродетелей (Аристотель)\n\nНе «что делать», а «кем быть». Культивировать добродетели:\n- Мужество (мезотес между трусостью и безрассудством)\n- Справедливость\n- Рассудительность (*phronesis*)\n- Умеренность\n\n**Eudaimonia** — процветание/счастье как высшее благо.\n\n### Этика заботы (Гиллиган, Ноддингс)\nМораль основана на отношениях и контексте, а не абстрактных принципах.\n\n## Современные дилеммы\n\n- **Троллейбус:** 5 vs 1\n- **Этика ИИ:** права автономных систем, ответственность\n- **Биоэтика:** CRISPR, клонирование, эвтаназия\n- **Экологическая этика:** права природы и будущих поколений\n\nСм. также: [[Что такое сознание?]], [[Свобода воли и детерминизм]], [[Смысл жизни]]',
 TRUE, 5, 3, NOW() - INTERVAL '56 days', NOW() - INTERVAL '6 hours'),

(29, 'Смысл жизни', E'# Смысл жизни\n\n## Что за вопрос?\n\n1. Каков смысл человеческого существования? (объективный)\n2. Что придаёт ценность *моей* жизни? (субъективный)\n3. Каков замысел Вселенной? (космологический)\n\n## Нигилизм\n\nЖизнь не имеет объективного смысла. Но из этого не следует депрессия — это освобождение.\n\n**Ницше:** смерть Бога → нигилизм → преодоление → *Übermensch* создаёт ценности сам.\n\n## Экзистенциализм\n\n**Сартр:** «Существование предшествует сущности». Человек — проект, который создаёт себя сам. Это тяжело (осуждены на свободу) и прекрасно.\n\n**Камю:** Жизнь абсурдна (мы ищем смысл в безразличном мире). Три ответа на абсурд:\n- Физическое самоубийство ❌\n- Философское самоубийство (религия, идеология) ❌\n- **Бунт** — жить полностью, не отводя взгляд от абсурда ✅\n\n> «Нужно представить Сизифа счастливым»\n\n## Стоицизм\n\nЖить согласно природе и разуму. Различать то, что в нашей власти (*to eph'' hēmin*), и то, что нет.\n\n> «Ищи не того, чтобы то, что происходит, происходило, как ты желаешь, а желай, чтобы то, что происходит, происходило так, как оно есть — и будешь спокоен.» — Эпиктет\n\n## Буддизм\n\nСмысл — в освобождении от страдания через понимание природы реальности (непостоянство, отсутствие «я», страдание) и практику восьмеричного пути.\n\n## Мой взгляд\n\nСмысл не «находят» — его **создают** через:\n- Значимые отношения\n- Вклад в нечто большее себя\n- Творчество и самовыражение\n- Рост и преодоление\n\nСм. также: [[Этика и мораль]], [[Свобода воли и детерминизм]], [[Стоицизм — практика]]',
 TRUE, 5, 3, NOW() - INTERVAL '55 days', NOW() - INTERVAL '12 hours'),

(30, 'Мысленный эксперимент Китайская комната', E'# «Китайская комната» Джона Сёрла (1980)\n\n## Описание\n\nЧеловек сидит в комнате. Снаружи подают карточки с китайскими иероглифами. Человек не знает китайского, но у него есть точная инструкция: «при символе X отправь символ Y». Снаружи кажется, что комната понимает китайский.\n\n**Тезис Сёрла:** синтаксис (формальные символьные операции) ≠ семантика (понимание, значение). Программа не может иметь подлинного понимания.\n\n## Возражения и ответы\n\n### Ответ системы\n*Возражение:* понимает не человек, а вся система.\n*Сёрл:* если человек запомнит все правила, он сам станет системой — и всё равно не поймёт.\n\n### Ответ робота\n*Возражение:* подключим сенсоры к реальному миру.\n*Сёрл:* добавление восприятия не даёт понимания — робот всё равно обрабатывает символы.\n\n### Ответ симулятора мозга\n*Возражение:* если симулировать мозг нейрон за нейроном, должно появиться сознание.\n*Сёрл:* симуляция дождя не мочит. Симуляция пожара не жжёт.\n\n### Ответ других разумов\n*Возражение:* мы не знаем, понимают ли другие люди — по той же логике.\n*Сёрл:* у людей одинаковая биология; у программы — нет.\n\n## Значение\n\n- **Слабый ИИ:** машины могут *симулировать* разум — полезно\n- **Сильный ИИ:** машины могут *быть* разумными — под вопросом\n\nСовременные LLM — продвинутая китайская комната? Или что-то большее?\n\nСм. также: [[Что такое сознание?]], [[Этика и мораль]]',
 TRUE, 5, 3, NOW() - INTERVAL '54 days', NOW() - INTERVAL '3 hours'),

(31, 'Стоицизм — практика', E'# Стоицизм — практическая философия\n\nСтоицизм основан в Афинах (~300 до н.э.) Зеноном Китийским. Главный практический вопрос: **как жить хорошо?**\n\n## Три ключевых стоика\n\n- **Марк Аврелий** (121–180) — «Размышления»\n- **Эпиктет** (~50–135) — «Энхиридион», «Беседы»\n- **Сенека** (4 до н.э. – 65 н.э.) — «Письма к Луцилию»\n\n## Дихотомия контроля\n\n> «Одни вещи зависят от нас, другие — нет. От нас зависят: мнения, стремления, желания, уклонения. Не зависят: тело, слава, власть, богатства.» — Эпиктет\n\nПрактика: разделять каждую ситуацию на то, что в твоей власти, и то, что нет. Фокус только на первом.\n\n## Отрицательная визуализация\n\nПредставлять худший исход заранее — не для тревоги, а для **благодарности** и готовности.\n\n> «Помни, что ты смертен» (*memento mori*)\n\n## Amor Fati — «Люби судьбу»\n\nНе просто принимать происходящее, но любить его — видеть в каждом событии то, что нужно.\n\n## Premeditatio Malorum\n\nПредвидение трудностей заранее снижает их удар и помогает подготовиться.\n\n## Ежедневные практики\n\n- Утренняя рефлексия: что сегодня может пойти не так? Как я буду реагировать?\n- Вечерняя рефлексия: что я сделал хорошо? Что мог сделать лучше?\n- Memento mori: «Сегодня ты можешь умереть» — живи полностью\n\n## Стоицизм и современная психология\n\nКогнитивно-поведенческая терапия (КПТ) во многом основана на стоических идеях:\n- Не события, а **интерпретация** событий вызывает эмоции\n- Работа с когнитивными искажениями\n\nСм. также: [[Смысл жизни]], [[Этика и мораль]]',
 TRUE, 5, 3, NOW() - INTERVAL '53 days', NOW() - INTERVAL '5 hours');

-- --- Хранилище 6: Математика (Дмитрий) ---
INSERT INTO "Note" (id, title, content, is_public, storage_id, author_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES

(32, 'Теорема Гёделя о неполноте', E'# Теоремы Гёделя о неполноте (1931)\n\nКурт Гёдель доказал теоремы, которые потрясли основания математики.\n\n## Первая теорема\n\n> В любой непротиворечивой формальной системе, достаточно богатой для арифметики натуральных чисел, существуют истинные утверждения, которые нельзя ни доказать, ни опровергнуть внутри этой системы.\n\n### Нумерация Гёделя\n\nГёдель закодировал формулы числами (гёделизация), что позволило системе «говорить о себе».\n\n### Конструкция\n\nГёдель построил утверждение G: **«G недоказуемо в этой системе»**\n\n- Если G доказуемо → система доказывает ложь → противоречива\n- Если G недоказуемо → G истинно, но недоказуемо\n\n## Вторая теорема\n\n> Непротиворечивая система не может доказать свою собственную непротиворечивость.\n\nМечта Гильберта об абсолютном обосновании математики через финитные методы — неосуществима.\n\n## Следствия\n\n- Математика не может быть одновременно полной и непротиворечивой\n- Всегда найдутся истины, недостижимые в рамках данной системы\n- Связь с **проблемой остановки** Тьюринга: неразрешимые вопросы существуют\n\n## Философские интерпретации\n\n- **Лукас/Пенроуз:** разум не является формальной системой — мы можем видеть истинность G\n- **Деннет/Хофштадтер:** GEB — рекурсивные системы, самореференция и сознание\n\nСм. также: [[Основания математики]], [[Теория множеств Кантора]], [[Теория вероятностей]]',
 TRUE, 6, 3, NOW() - INTERVAL '57 days', NOW() - INTERVAL '1 day'),

(33, 'Теория множеств Кантора', E'# Теория множеств Кантора\n\nГеорг Кантор (1845–1918) создал теорию множеств и революционизировал понимание бесконечности.\n\n## Мощность множеств\n\nДва множества **равномощны**, если между ними существует биекция.\n\n### Счётная бесконечность ℵ₀\n\n|ℕ| = |ℤ| = |ℚ| = ℵ₀\n\nРациональные числа счётны! (диагональная нумерация Кантора)\n\n### Несчётная бесконечность\n\n**Диагональный аргумент:** предположим, все вещественные числа [0,1] перечислены:\n```\na₁ = 0.d₁₁ d₁₂ d₁₃ ...\na₂ = 0.d₂₁ d₂₂ d₂₃ ...\na₃ = 0.d₃₁ d₃₂ d₃₃ ...\n...\n```\nПостроим x: xₙ ≠ dₙₙ. Тогда x ≠ aₙ для всех n. Противоречие!\n\n**Вывод:** |ℝ| > |ℕ|, причём |ℝ| = 2^ℵ₀ = 𝔠 (мощность континуума)\n\n### Теорема Кантора\n|P(A)| > |A| для любого множества A. Бесконечный ряд бесконечностей: ℵ₀ < 2^ℵ₀ < 2^(2^ℵ₀) < ...\n\n## Континуум-гипотеза\n\nНет ли мощности между ℵ₀ и 𝔠?\n\n**Гёдель (1940):** CH не противоречит ZFC\n**Коэн (1963):** ¬CH не противоречит ZFC\n\n**Вывод:** CH **независима** от ZFC — её нельзя ни доказать, ни опровергнуть!\n\n## Парадоксы ранней теории множеств\n\n**Парадокс Рассела:** R = {x | x ∉ x}. Тогда R ∈ R ↔ R ∉ R.\n\nРешение: аксиоматика ZFC запрещает такие «множества всех множеств».\n\nСм. также: [[Теорема Гёделя о неполноте]], [[Основания математики]], [[Топология]]',
 TRUE, 6, 3, NOW() - INTERVAL '56 days', NOW() - INTERVAL '18 hours'),

(34, 'Основания математики', E'# Основания математики\n\n## Программа Гильберта\n\nДавид Гильберт (~1900–1930) хотел:\n1. Формализовать всю математику в виде аксиоматической системы\n2. Доказать непротиворечивость этой системы финитными методами\n3. Доказать полноту системы\n\n[[Теорема Гёделя о неполноте]] разрушила эту мечту.\n\n## Три школы\n\n### Логицизм (Фреге, Рассел, Уайтхед)\nМатематика сводима к логике. *Principia Mathematica* — монументальная попытка.\n\n*Проблема:* парадокс Рассела. Теория типов как решение.\n\n### Формализм (Гильберт)\nМатематика — формальная игра с символами по правилам. Математические объекты не «существуют» — только их описания.\n\n*Проблема:* теоремы Гёделя.\n\n### Интуиционизм (Брауэр, Гейтинг)\nМатематика — ментальная конструкция. Существует только то, что явно построено.\n\n*Следствие:*\n- Закон исключённого третьего (A ∨ ¬A) не принимается\n- Нет доказательств от противного без конструктивного вывода\n- «Неклассическая» логика\n\n## Система ZFC\n\nЗермело-Френкель с аксиомой выбора — современный стандарт.\n\n**Спорная аксиома выбора (AC):**\n> Для любого семейства непустых множеств существует функция выбора.\n\nСледствие: **парадокс Банаха-Тарского** — шар можно разбить на конечное число частей и сложить два шара того же размера!\n\nСм. также: [[Теорема Гёделя о неполноте]], [[Теория множеств Кантора]], [[Топология]]',
 TRUE, 6, 3, NOW() - INTERVAL '55 days', NOW() - INTERVAL '10 hours'),

(35, 'Теория вероятностей', E'# Теория вероятностей\n\n## Аксиомы Колмогорова (1933)\n\n1. P(A) ≥ 0\n2. P(Ω) = 1 (вероятность всего пространства = 1)\n3. Аддитивность: P(A ∪ B) = P(A) + P(B) для несовместных событий\n\n## Ключевые формулы\n\n```\nP(A ∩ B) = P(A) · P(B|A)          — умножения\nP(A ∪ B) = P(A) + P(B) − P(A ∩ B) — сложения\nP(A|B)   = P(B|A) · P(A) / P(B)   — Байеса\n```\n\n## Теорема Байеса\n\n```\nP(H|E) = P(E|H) · P(H) / P(E)\n```\n\n- **P(H)** — априорная вероятность гипотезы\n- **P(E|H)** — правдоподобие\n- **P(H|E)** — апостериорная вероятность\n\n**Пример (медицинский тест):**\n- Заболеваемость: 1% → P(H) = 0.01\n- Чувствительность: 99% → P(E|H) = 0.99\n- Ложноположительных: 5% → P(E|¬H) = 0.05\n- P(E) = 0.99×0.01 + 0.05×0.99 = 0.0594\n- P(H|E) = 0.99×0.01/0.0594 ≈ **17%**\n\nПоложительный тест не означает болезнь с вероятностью 99%!\n\n## Случайные величины\n\n```\nE[X] = Σ xᵢ · P(xᵢ)              — математическое ожидание\nVar[X] = E[(X − E[X])²]            — дисперсия\nσ = √Var[X]                        — стандартное отклонение\n```\n\n## Распределения\n\n| Распределение     | Параметры  | Применение               |\n|-------------------|------------|---------------------------|\n| Бернулли          | p          | 1 испытание               |\n| Биномиальное      | n, p       | n испытаний               |\n| Пуассона          | λ          | Редкие события            |\n| Нормальное        | μ, σ       | ЦПТ, ошибки измерений    |\n| Экспоненциальное  | λ          | Время ожидания            |\n\n**ЦПТ:** сумма n независимых одинаково распределённых случайных величин → нормальное при n → ∞\n\nСм. также: [[Теорема Гёделя о неполноте]], [[Нейронные сети и ИИ]]',
 TRUE, 6, 3, NOW() - INTERVAL '54 days', NOW() - INTERVAL '8 hours'),

(36, 'Топология', E'# Топология\n\nТопология изучает свойства пространств, сохраняющиеся при непрерывных деформациях (без разрывов и склеиваний).\n\n## Топологическая эквивалентность\n\nС точки зрения топологии кружка и бублик НЕ эквивалентны (у бублика одна «дыра»), а чашка и бублик — ЭКВИВАЛЕНТНЫ (оба с одной «дыркой»).\n\n**Гомеоморфизм:** непрерывное биективное отображение с непрерывным обратным.\n\n## Топологические инварианты\n\n### Эйлерова характеристика\n```\nχ = V − E + F\n```\nДля выпуклых многогранников: χ = 2 (теорема Эйлера)\n\n- Сфера: χ = 2\n- Тор: χ = 0\n- Двойной тор: χ = −2\n\n### Числа Бетти (bₙ) — «n-мерные дыры»\n\n- b₀ — число связных компонент\n- b₁ — число одномерных дыр (петель)\n- b₂ — число двумерных пустот\n\n## Необычные поверхности\n\n### Лист Мёбиуса\n- Одностороннее, неориентируемое\n- Одна граница, хотя выглядит как две\n- Топологически: проективная плоскость RP²\n\n### Бутылка Клейна\n- Замкнутая, неориентируемая поверхность\n- Не имеет края, не имеет «внутри» и «снаружи»\n- В 3D её нельзя реализовать без самопересечений\n\n## Теорема о неподвижной точке Брауэра\n\nЛюбое непрерывное отображение замкнутого шара в себя имеет хотя бы одну неподвижную точку.\n\n*Следствие:* если перемешать кофе в чашке, после остановки хотя бы одна молекула вернётся на место!\n\n## Применения\n\n- Анализ данных (топологический анализ данных, TDA)\n- Квантовая физика (топологические изоляторы)\n- Теория струн\n- Распознавание формы\n\nСм. также: [[Теория множеств Кантора]], [[Основания математики]]',
 TRUE, 6, 3, NOW() - INTERVAL '53 days', NOW() - INTERVAL '6 hours'),

-- Черновики Дмитрия (приватное)
(37, 'Черновик: статья о свободе воли', E'# Черновик: «Иллюзия агента: нейронаука и свобода воли»\n\n## Тезис\n\nСвобода воли в народном понимании — «я мог бы поступить иначе при тех же обстоятельствах» — несовместима с физикализмом. Но это не ведёт к нигилизму.\n\n## Структура статьи\n\n1. Введение: постановка вопроса\n2. Что говорит нейронаука (Либет, Хайнс)\n3. Компатибилистский ответ (Деннет, Франкфурт)\n4. Практические следствия\n5. Заключение\n\n## Черновые тезисы\n\n- Детерминизм не отменяет планирование и рефлексию\n- «Я» = нарративная конструкция, а не метафизический субъект\n- Ответственность как социальный институт\n\n## Цитаты для включения\n\n> «Мы — биологические машины, которые могут принимать лучшие или худшие решения. Называть это "свободой воли" — вопрос семантики.» — Деннет (parафраз)\n\n## TODO\n\n- [ ] Добавить эксперименты Хайнса 2008\n- [ ] Найти возражения на аргумент Пенроуза\n- [ ] Посмотреть последние статьи в PhilPapers\n- [ ] Написать введение заново\n\nСм. также: [[Свобода воли и детерминизм]]',
 FALSE, 12, 3, NOW() - INTERVAL '40 days', NOW() - INTERVAL '3 days'),

(38, 'Список книг для чтения', E'# Книги для чтения\n\n## Философия\n\n- [ ] Хайдеггер — «Бытие и время» (начат, тяжело)\n- [x] Камю — «Миф о Сизифе»\n- [x] Сартр — «Экзистенциализм — это гуманизм»\n- [ ] Деннет — «Опасная идея Дарвина»\n- [ ] Деннет — «Объясняя сознание»\n- [ ] Чалмерс — «Сознающий ум»\n- [ ] Нагель — «Что значит быть летучей мышью?»\n- [ ] Парфит — «Причины и личности»\n\n## Математика\n\n- [x] Хофштадтер — «Гёдель, Эшер, Бах»\n- [ ] Рассел — «Введение в математическую философию»\n- [ ] Лакатош — «Доказательства и опровержения»\n- [ ] Пойа — «Математика и правдоподобные рассуждения»\n\n## Наука\n\n- [x] Докинз — «Эгоистичный ген»\n- [ ] Пинкер — «Как работает разум»\n- [ ] Хокинг — «Краткая история времени»\n- [ ] Пенроуз — «Новый ум короля»\n\n## Художественное\n\n- [x] Кафка — «Процесс»\n- [x] Достоевский — «Братья Карамазовы»\n- [ ] Толстой — «Смерть Ивана Ильича»\n- [ ] Борхес — «Вымыслы»',
 FALSE, 12, 3, NOW() - INTERVAL '35 days', NOW() - INTERVAL '1 day');

-- --- Хранилище 7: Дизайн (София) ---
INSERT INTO "Note" (id, title, content, is_public, storage_id, author_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES

(39, 'Принципы UI/UX дизайна', E'# Принципы UI/UX дизайна\n\n## UI vs UX\n\n- **UI (User Interface):** как выглядит — цвета, типографика, иконки, кнопки\n- **UX (User Experience):** как работает — удобство, логика, путь пользователя\n\n> «UI — это седло, UX — это езда верхом.» — аналогия Don Norman\n\n## 10 эвристик Якоба Нильсена\n\n1. **Видимость состояния системы** — пользователь всегда знает, что происходит\n2. **Соответствие реальному миру** — говорите языком пользователя\n3. **Контроль и свобода** — выход всегда рядом\n4. **Согласованность** — одинаковые вещи выглядят одинаково\n5. **Предотвращение ошибок** — лучше не дать ошибиться, чем хорошо обработать\n6. **Узнавание вместо вспоминания** — показывайте варианты\n7. **Гибкость и эффективность** — shortcuts для экспертов\n8. **Минималистичный дизайн** — убирайте лишнее\n9. **Помощь при ошибках** — понятные сообщения об ошибках\n10. **Документация** — хотя лучше без неё\n\n## Закон Фитца\n\n```\nT = a + b · log₂(1 + D/W)\n```\n\nВремя достижения цели зависит от расстояния и размера. **Вывод:** кнопки должны быть большими и близкими.\n\n## Закон Хика\n\nВремя принятия решения растёт логарифмически с числом вариантов. **Вывод:** меньше выбора → быстрее решение.\n\nСм. также: [[Теория цвета]], [[Типографика]], [[Гештальт-принципы]], [[Дизайн-системы]]',
 TRUE, 7, 4, NOW() - INTERVAL '44 days', NOW() - INTERVAL '30 minutes'),

(40, 'Теория цвета', E'# Теория цвета в дизайне\n\n## Цветовые модели\n\n### RGB (аддитивная — для экранов)\n- Красный + Зелёный + Синий\n- Диапазон: 0–255 каждый\n- Белый = (255, 255, 255), Чёрный = (0, 0, 0)\n\n### CMYK (субтрактивная — для печати)\n- Cyan + Magenta + Yellow + Key (Black)\n- Белый = (0, 0, 0, 0), Чёрный = (0, 0, 0, 100)\n\n### HSL / HSB\n- **Hue** (оттенок): 0°–360°\n- **Saturation** (насыщенность): 0%–100%\n- **Lightness/Brightness**: 0%–100%\n\nHSL интуитивнее для дизайнеров.\n\n## Цветовые схемы\n\n| Схема            | Описание                          | Настроение        |\n|------------------|-----------------------------------|-------------------|\n| Монохроматическая| Один оттенок, разная светлота     | Спокойное, чистое |\n| Аналоговая       | Соседние цвета на колесе          | Гармоничное       |\n| Комплементарная  | Противоположные (напр. синий/оранжевый) | Контрастное |\n| Триадная         | Три равноудалённых                | Динамичное        |\n| Сплит-комплемент | Один + два соседних к дополнению  | Мягкий контраст   |\n\n## Психология цвета\n\n| Цвет    | Ассоциации                         |\n|---------|------------------------------------|\n| Красный | Энергия, срочность, опасность      |\n| Синий   | Доверие, профессионализм, покой    |\n| Зелёный | Природа, рост, безопасность        |\n| Жёлтый  | Оптимизм, внимание, предупреждение |\n| Фиолет. | Роскошь, творчество, духовность    |\n| Оранжевый| Дружелюбие, энтузиазм, призыв    |\n| Чёрный  | Элегантность, власть, роскошь      |\n| Белый   | Чистота, простота, пространство    |\n\n## Доступность (Accessibility)\n\n**WCAG 2.1:** минимальный контраст текст/фон:\n- Обычный текст: 4.5:1\n- Крупный текст (18px+): 3:1\n\nИнструмент: [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/)\n\nСм. также: [[Принципы UI/UX дизайна]], [[Типографика]], [[Дизайн-системы]]',
 TRUE, 7, 4, NOW() - INTERVAL '43 days', NOW() - INTERVAL '1 hour'),

(41, 'Типографика', E'# Типографика в цифровом дизайне\n\n## Базовые понятия\n\n- **Шрифт (typeface):** семейство (Arial, Georgia, Inter)\n- **Начертание (font):** конкретный вариант (Arial Bold Italic 16px)\n- **Засечки (serif):** Times, Georgia — традиционность, читаемость в печати\n- **Без засечек (sans-serif):** Arial, Inter, Helvetica — экраны, современность\n- **Моноширинный:** Courier, Fira Code — код\n- **Рукописный:** — акценты, не для длинных текстов\n\n## Шкала типографики\n\nМодульная шкала: каждый размер = предыдущий × коэффициент\n\nКоэффициент 1.25 (Major Third):\n```\n12 → 15 → 19 → 24 → 30 → 38 → 48 → 60px\n```\n\nПопулярные шкалы: 1.25, √2 (≈1.414), 1.5, 1.618 (золотое сечение)\n\n## Читаемость\n\n- **Межстрочный интервал (line-height):** 1.4–1.6 для основного текста\n- **Ширина строки:** 60–75 символов в строке (оптимум)\n- **Межбуквенный интервал (letter-spacing):** слегка увеличьте для КАПС\n- **Выравнивание:** по левому краю лучше для чтения, чем по ширине\n\n## Иерархия\n\n```\nH1: 48px, Bold — заголовок страницы\nH2: 36px, SemiBold — заголовок раздела\nH3: 24px, SemiBold — подзаголовок\nBody: 16px, Regular — основной текст\nSmall: 14px, Regular — подписи\nCaption: 12px, Regular — мелкий текст\n```\n\n## Популярные шрифты\n\n**Для интерфейсов:** Inter, SF Pro, Roboto, Geist\n**Для заголовков:** Playfair Display, Merriweather, DM Serif\n**Для кода:** JetBrains Mono, Fira Code, Cascadia Code\n\nСм. также: [[Принципы UI/UX дизайна]], [[Теория цвета]]',
 TRUE, 7, 4, NOW() - INTERVAL '42 days', NOW() - INTERVAL '2 hours'),

(42, 'Гештальт-принципы', E'# Гештальт-принципы в дизайне\n\nГештальтпсихология (Вертхаймер, Кёлер, Коффка, ~1920) изучает, как мозг организует визуальные элементы в единое целое.\n\n## Семь принципов\n\n### 1. Близость (Proximity)\nЭлементы, расположенные близко, воспринимаются как группа.\n\n*Применение:* группировка связанных элементов формы, карточки, отступы между секциями.\n\n### 2. Сходство (Similarity)\nПохожие элементы (цвет, форма, размер) воспринимаются вместе.\n\n*Применение:* единообразие кнопок одного типа, стиль ссылок.\n\n### 3. Непрерывность (Continuity)\nМозг продолжает линии и кривые за видимые границы.\n\n*Применение:* горизонтальные слайдеры, «ещё 3 карточки за краем».\n\n### 4. Замкнутость (Closure)\nМозг дополняет незавершённые фигуры до целых.\n\n*Применение:* иконки с незамкнутыми контурами, логотипы (WWF — панда).\n\n### 5. Фигура и фон (Figure/Ground)\nМозг разделяет изображение на объект и фон. Может быть неоднозначным (ваза Рубина).\n\n*Применение:* контраст карточек к фону, модальные окна.\n\n### 6. Общая судьба (Common Fate)\nЭлементы, движущиеся в одном направлении, воспринимаются вместе.\n\n*Применение:* анимации, hover-эффекты.\n\n### 7. Симметрия (Symmetry)\nСимметричные фигуры воспринимаются как единое целое.\n\n*Применение:* двухколоночные макеты, иконки.\n\nСм. также: [[Принципы UI/UX дизайна]], [[Дизайн-системы]]',
 TRUE, 7, 4, NOW() - INTERVAL '41 days', NOW() - INTERVAL '3 hours'),

(43, 'Дизайн-системы', E'# Дизайн-системы\n\nДизайн-система — набор переиспользуемых компонентов, руководств и принципов для создания согласованных продуктов.\n\n## Зачем?\n\n- Согласованность UI во всём продукте\n- Ускорение разработки\n- Единый язык между дизайнерами и разработчиками\n- Масштабируемость\n\n## Структура дизайн-системы\n\n### 1. Дизайн-токены\nАтомарные значения дизайна:\n```json\n{\n  "color": {\n    "primary": "#6366f1",\n    "primary-hover": "#4f46e5",\n    "text-primary": "#111827",\n    "text-secondary": "#6b7280"\n  },\n  "spacing": {\n    "xs": "4px", "sm": "8px", "md": "16px",\n    "lg": "24px", "xl": "32px", "2xl": "48px"\n  },\n  "radius": {\n    "sm": "4px", "md": "8px", "lg": "12px", "full": "9999px"\n  }\n}\n```\n\n### 2. Атомы\nБазовые элементы: кнопка, поле ввода, иконка, бейдж, аватар.\n\n### 3. Молекулы\nГруппы атомов: поле поиска = input + кнопка, карточка = изображение + заголовок + текст + кнопка.\n\n### 4. Организмы\nСложные компоненты: навигация, форма регистрации, таблица данных.\n\n### 5. Шаблоны и страницы\n\n## Известные дизайн-системы\n\n| Система       | Компания   | Технологии         |\n|---------------|------------|--------------------|\n| Material Design| Google    | Web, Android, iOS  |\n| Human Interface| Apple     | iOS, macOS         |\n| Fluent Design | Microsoft  | Windows, Web       |\n| Ant Design    | Alibaba    | React              |\n| Tailwind UI   | —          | Tailwind CSS       |\n| shadcn/ui     | —          | React + Tailwind   |\n\n## Tokens → Variables → Components\n\n```css\n/* Уровень 1: токены */\n--color-violet-600: #7c3aed;\n\n/* Уровень 2: семантические переменные */\n--color-primary: var(--color-violet-600);\n\n/* Уровень 3: компоненты */\n.btn-primary { background: var(--color-primary); }\n```\n\nСм. также: [[Принципы UI/UX дизайна]], [[Теория цвета]], [[Типографика]], [[Гештальт-принципы]]',
 TRUE, 7, 4, NOW() - INTERVAL '40 days', NOW() - INTERVAL '4 hours');

-- --- Хранилище 8: Путешествия (София) ---
INSERT INTO "Note" (id, title, content, is_public, storage_id, author_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES

(44, 'Япония — первые впечатления', E'# Япония — первые впечатления\n\n## Токио, апрель 2025\n\nПервое, что бросается в глаза — **тишина**. Огромный мегаполис с населением 14 миллионов, и в метро люди не говорят по телефону, не едят, не мусорят. Культурный шок наоборот.\n\n## Контрасты\n\nЯпония — это невероятное сосуществование:\n- Ультрасовременные небоскрёбы и деревянные храмы в двух шагах\n- Роботы-доставщики и дедушки в кимоно\n- Мгновенный фастфуд в Lawson и трёхчасовое чаепитие\n\n## Практические наблюдения\n\n### Еда\n- Даже самые простые рамен-лавки ошеломляют качеством\n- Конбини (Lawson, Family Mart) = полноценное питание за 500 йен\n- Онигири — спасение путешественника\n\n### Транспорт\n- Поезда приходят минута в минуту\n- IC Card (Suica/Pasmo) — обязательно купить в первый день\n- Синкансэн — самое приятное путешествие в моей жизни\n\n### Деньги\n- Япония всё ещё очень кэш-ориентирована\n- Йен поменять лучше до поездки или в аэропорту\n\n## Языковой барьер\n\nАнглийского почти нет, но Google Translate с камерой творит чудеса. Японцы невероятно добры к заблудившимся туристам — покажут, проводят, а иногда и отведут.\n\n## Что обязательно\n\n- [ ] Цукидзи рынок на рассвете\n- [x] Сибуя и её переход\n- [x] Акихабара для нёрдов\n- [x] Синдзюку — и днём, и ночью\n\nСм. также: [[Гастрономический гид Токио]], [[Киото — храмы и традиции]]',
 TRUE, 8, 4, NOW() - INTERVAL '35 days', NOW() - INTERVAL '2 hours'),

(45, 'Гастрономический гид Токио', E'# Гастрономический гид: Токио\n\n## Обязательные блюда\n\n### Рамен\nДесятки стилей, каждый регион — свой:\n- **Тонкоцу** (Хаката) — плотный свиной бульон, прямая лапша\n- **Сёю** (Токио) — соевый соус, прозрачный бульон\n- **Мисо** (Саппоро) — пастообразный, насыщенный\n- **Сио** — светлый, деликатный\n\n**Лучшее место:** Ichiran (есть везде, можно заказывать через автомат, каждый за перегородкой)\n\n### Суши и сашими\n- **Омакасе** — шеф решает, что подавать (от 5000 до 50000+ йен)\n- **Кайтэн-дзуси** — суши на конвейере (~150–200 йен за тарелку)\n- **Цукидзи** — утренний рынок, самый свежий тунец\n\n### Якитори\nКурица на гриле, все части — на шпажке, с пивом Sapporo.\n\n### Тэмпура\nЛёгкое кляре из рисовой муки, фритюр на кунжутном масле.\n\n### Онигири из конбини\nFamilyMart: тунец с майонезом, умэбоши, лосось — всё 150–200 йен.\n\n## Районы для гурманов\n\n| Район     | Специализация                        |\n|-----------|--------------------------------------|\n| Цукидзи   | Морепродукты, завтрак                |\n| Синдзюку  | Якитори,居酒屋 (изакая)               |\n| Сибуя     | Всё для молодёжи, современная кухня  |\n| Аскуса    | Традиционные закуски                 |\n| Роппонги  | Международная кухня, высокая кухня   |\n\n## Этикет\n\n- В ресторанах не оставляют чаевых — это может обидеть\n- Горячее полотенце (осибори) — для рук, не для лица\n- Готовьте деньги заранее, карты не везде принимают\n- Ешьте суши руками — это нормально!\n\nСм. также: [[Япония — первые впечатления]], [[Киото — храмы и традиции]]',
 TRUE, 8, 4, NOW() - INTERVAL '32 days', NOW() - INTERVAL '5 hours'),

(46, 'Киото — храмы и традиции', E'# Киото: храмы и традиции\n\nКиото — бывшая столица Японии (794–1869), культурное сердце страны. 1600 буддийских храмов и 400 синтоистских святилищ.\n\n## Must-see\n\n### Фусими Инари-тайся ⛩️\nТысячи красных ворот тории уходят в гору. Идти до вершины ~2 часа. **Выходи в 6 утра**, пока нет толп.\n\n### Арасияма — бамбуковая роща\nРанним утром — магия. Днём — толпы с телефонами. Рядом: обезьяний парк и дзэн-сад Тэнрю-дзи.\n\n### Золотой павильон (Кинкакудзи)\nОбязателен, несмотря на туристов. Лучший свет — утром.\n\n### Гион\nГейшевский квартал. Шанс увидеть майко (ученицу гейши) — около 18:00 на улице Хамамикодзи.\n\n### Философский путь\n2-километровая прогулка вдоль канала. Весной — под цветущей сакурой.\n\n## Японские традиции\n\n### Чайная церемония (Садо)\nМедитативный ритуал с матча. «Ити-го ити-э» — «одна встреча, одна возможность». Каждая церемония неповторима.\n\n### Икебана\nИскусство цветочной аранжировки. Минимализм и смысл каждой ветки.\n\n### Заzen\nМедитация сидя в дзэн-буддийской традиции. Некоторые храмы проводят сессии для иностранцев.\n\n## Практика\n\n- **Транспорт:** автобусы и JR Line. Дневной автобусный проездной ~600 йен\n- **Жильё:** рёкан (традиционная гостиница) + онсэн = незабываемо\n- **Еда:** обедать в **Нисики-рынке** («кухня Киото»)\n- **Сезон:** апрель (сакура) или ноябрь (алая листва) — пик красоты\n\nСм. также: [[Япония — первые впечатления]], [[Гастрономический гид Токио]]',
 TRUE, 8, 4, NOW() - INTERVAL '28 days', NOW() - INTERVAL '1 hour');

-- --- Хранилище 9: История (Иван) ---
INSERT INTO "Note" (id, title, content, is_public, storage_id, author_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES

(47, 'Падение Римской империи', E'# Падение Западной Римской империи (476 н.э.)\n\n## Хронология последних десятилетий\n\n- **395** — Разделение на Западную и Восточную (Феодосий I)\n- **410** — Разграбление Рима вестготами (Аларих)\n- **455** — Разграбление вандалами (Гейзерих)\n- **476** — Ромул Августул свергнут Одоакром. Конец Западной Римской империи\n\n## Причины падения (историческая дискуссия)\n\n### Военные\n- Давление варваров на всех границах (гунны, вестготы, вандалы, остготы)\n- Ухудшение боеспособности армии, варваризация\n- Наёмники не имели мотивации защищать Рим\n\n### Экономические\n- Исчерпание источников рабов (конец завоеваний)\n- Обесценивание денег (порча монеты)\n- Тяжёлые налоги и бегство населения\n\n### Политические\n- Кризис III века: 50 лет — ~50 императоров\n- Разделение власти, гражданские войны\n- Коррупция и слабость центральной власти\n\n### Социально-культурные\n- Гибберн: «Христианство подорвало воинский дух» (спорно)\n- Демографический кризис\n- «Свинцовая» гипотеза (неподтверждённая)\n\n## Что это было на самом деле?\n\nМноdern историки (Уорд-Перкинс, Хизер) — это действительно **катастрофа**: падение ВВП, грамотности, торговли, качества строительства.\n\nАльтернативный взгляд (Браун) — «трансформация»: Рим не пал, а преобразился в средневековую Европу.\n\n## Наследие\n\nВосточная Римская (Византийская) империя — до 1453 года!\n\nСм. также: [[Эпоха Возрождения]], [[Холодная война]]',
 TRUE, 9, 5, NOW() - INTERVAL '29 days', NOW() - INTERVAL '4 hours'),

(48, 'Эпоха Возрождения', E'# Эпоха Возрождения (XIV–XVII вв.)\n\n## Что такое Ренессанс?\n\nВозрождение (Renaissance) — культурное, художественное и интеллектуальное движение, начавшееся в Италии. Переосмысление античного наследия через гуманизм.\n\n**Хронология:**\n- Раннее Возрождение: XIV–XV вв. (Флоренция — Данте, Петрарка, Боккаччо)\n- Высокое Возрождение: к. XV – н. XVI вв. (Леонардо, Микеланджело, Рафаэль)\n- Позднее Возрождение / Маньеризм: сер. XVI в.\n- Северное Возрождение: Дюрер, Эразм, Шекспир\n\n## Гуманизм\n\n- Центр — **человек**, а не Бог (хотя противоречия нет)\n- Изучение классических текстов (Платон, Цицерон)\n- Достоинство и способности человека\n- «Что прекрасно то, что человечно» — Пико делла Мирандола\n\n## Ключевые фигуры\n\n### Леонардо да Винчи (1452–1519)\n- «Мона Лиза», «Тайная вечеря», «Витрувианский человек»\n- Анатомия, гидравлика, военные машины, полёты\n- Воплощение идеала *homo universalis*\n\n### Микеланджело (1475–1564)\n- Сикстинская капелла, «Давид», «Пьета»\n- Архитектор собора Св. Петра\n\n### Рафаэль (1483–1520)\n- «Афинская школа», Мадонны\n- Синтез Леонардо и Микеланджело\n\n### Галилей (1564–1642)\n- Гелиоцентризм, телескоп, падение тел\n- Начало научной революции\n\n## Значение\n\nВозрождение заложило основы:\n- Современной науки (научный метод)\n- Индивидуализма\n- Светского искусства\n- Книгопечатания (Гутенберг, ~1450)\n\nСм. также: [[Падение Римской империи]], [[Первая мировая война]]',
 TRUE, 9, 5, NOW() - INTERVAL '28 days', NOW() - INTERVAL '5 hours'),

(49, 'Первая мировая война', E'# Первая мировая война (1914–1918)\n\n## «Великая война»\n\nПервый конфликт индустриального масштаба — 20 миллионов погибших, крах четырёх империй.\n\n## Причины\n\n### Непосредственная\nУбийство эрцгерцога Франца Фердинанда в Сараево (28 июня 1914). Гаврило Принцип.\n\n### Структурные\n- **Альянсы:** Тройственный союз vs Антанта — война одной страны = война всех\n- **Милитаризм:** гонка вооружений, особенно флот Германии vs Британии\n- **Империализм:** соперничество за колонии\n- **Национализм:** балканский «пороховой погреб Европы»\n- **Мобилизационные планы:** план Шлиффена — неудержимый механизм\n\n## Ключевые театры и битвы\n\n| Битва                   | Год      | Потери (обе стороны) |\n|-------------------------|----------|----------------------|\n| Марна (остановила Германию)| 1914  | ~500 000             |\n| Верден                  | 1916     | ~700 000             |\n| Сомма (1-й день: 57к убитых)| 1916 | ~1 200 000           |\n| Пасшендейль             | 1917     | ~500 000             |\n\n## Новое оружие\n\n- **Пулемёты** — сделали кавалерию и пехотные атаки смертоносными\n- **Артиллерия** — 60% всех потерь\n- **Газ** — первое применение химоружия (ипрский хлор, 1915)\n- **Танки** — Британия, Сомма 1916\n- **Авиация** — разведка → бомбардировка → воздушный бой\n\n## Итоги\n\n- Крах Российской, Германской, Австро-Венгерской, Османской империй\n- Версальский договор 1919 — унижение Германии → предпосылка Второй мировой\n- Эпидемия испанского гриппа (50 млн жертв)\n- 1917 — вступление США, выход России (революция)\n\nСм. также: [[Эпоха Возрождения]], [[Холодная война]]',
 TRUE, 9, 5, NOW() - INTERVAL '27 days', NOW() - INTERVAL '6 hours'),

(50, 'Холодная война', E'# Холодная война (1947–1991)\n\nГеополитическое противостояние США и СССР, не переросшее в прямой вооружённый конфликт.\n\n## Хронология ключевых событий\n\n| Год  | Событие                                              |\n|------|------------------------------------------------------|\n| 1947 | «Доктрина Трумэна», план Маршалла                   |\n| 1949 | НАТО; СССР испытал ядерную бомбу                    |\n| 1950–53| Корейская война                                   |\n| 1957 | Спутник-1 → Космическая гонка                       |\n| 1961 | Берлинская стена; Гагарин                           |\n| 1962 | Карибский кризис — ближе всего к ядерной войне     |\n| 1969 | Аполлон-11, США на Луне                            |\n| 1979 | Советское вторжение в Афганистан                    |\n| 1983 | «Звёздные войны» Рейгана (СОИ)                     |\n| 1989 | Падение Берлинской стены                            |\n| 1991 | Распад СССР                                         |\n\n## Карибский кризис (1962) — 13 дней\n\n- СССР разместил ядерные ракеты на Кубе\n- США установили морскую блокаду\n- Кеннеди vs Хрущёв\n- Развязка: СССР убирает ракеты ← США убирают ракеты из Турции + не вторгнутся на Кубу\n- Рассекреченные документы: ядерная торпеда на подлодке Б-59 — один офицер (Арх. Савицкий) запретил применять\n\n## Гонка вооружений\n\n- **Взаимное гарантированное уничтожение (MAD):** у обоих — оружие для уничтожения друг друга несколько раз\n- Доктрина сдерживания: война невозможна, потому что обе стороны погибнут\n\n## Итог\n\n- «Победа» США? Или внутренний коллапс СССР под давлением экономики и Афганистана?\n- Горбачёв: гласность + перестройка → неожиданный конец\n\nСм. также: [[Первая мировая война]], [[Падение Римской империи]]',
 TRUE, 9, 5, NOW() - INTERVAL '26 days', NOW() - INTERVAL '7 hours');

-- --- Хранилище 10: Литература (Иван) ---
INSERT INTO "Note" (id, title, content, is_public, storage_id, author_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES

(51, 'Достоевский — Преступление и наказание', E'# Достоевский — «Преступление и наказание» (1866)\n\n## О чём книга (без спойлеров)\n\nСтудент Раскольников убивает старуху-процентщицу. Но роман — не детектив: убийца известен с первых страниц. Это **психологическая драма** о вине, гордыне, искуплении.\n\n## Теория «сверхчеловека»\n\nРаскольников делит людей на:\n- **«Тварей дрожащих»** — обычные люди, живут по законам\n- **«Право имеющих»** — исключительные (Наполеон), которые могут переступить\n\nВопрос романа: «Тварь ли я дрожащая или право имею?»\n\n## Система персонажей\n\n- **Раскольников** — гордыня и нищета\n- **Соня Мармеладова** — смирение и жертвенность (контраст)\n- **Порфирий Петрович** — следователь, психологический поединок\n- **Свидригайлов** — «двойник» Раскольникова без совести\n- **Дуня** — сестра, женская сила\n\n## Полифонический роман\n\nМихаил Бахтин: у Достоевского нет единого авторского голоса — каждый герой полноценный субъект, выражающий свою правду. Автор не судит — он показывает.\n\n## Христианский подтекст\n\nСоня читает Раскольникову притчу о воскрешении Лазаря. Путь героя: преступление → страдание → признание → воскресение.\n\n## Цитаты\n\n> «Нет ничего в мире труднее прямодушия и нет ничего легче лести.»\n\n> «Боль и страдание всегда обязательны для широкого сознания и глубокого сердца.»\n\nСм. также: [[Толстой — Война и мир]], [[Кафка — Процесс]], [[Экзистенциализм в литературе]]',
 TRUE, 10, 5, NOW() - INTERVAL '28 days', NOW() - INTERVAL '1 hour'),

(52, 'Толстой — Война и мир', E'# Толстой — «Война и мир» (1869)\n\n## Масштаб\n\n- ~580 000 слов (одна из самых длинных книг мировой литературы)\n- 1805–1820 годы, Наполеоновские войны\n- Более 500 персонажей\n- Семьи Болконских, Ростовых, Курагиных\n\n## Главные темы\n\n### История и личность\nТолстой полемизирует с историческими теориями о «великих людях». Наполеон и Кутузов — не вершители, а **пленники** исторических сил.\n\n> «Царь — раб истории»\n\n### Жизнь и смерть\nСмерть Prince Андрея — кульминация. «Небо Аустерлица» — момент просветления через близость смерти.\n\n### Духовный поиск\nПьер Безухов — центральный герой-искатель. Масонство, плен, опрощение → прийти к простой жизни.\n\n## Исторические взгляды Толстого\n\nЭссе в конце книги: история движется не волей личностей, а **миллионами малых воль**. «Рой» — метафора: никто не командует роем, но рой действует.\n\n## Бородинская битва (1812)\n\nОдно из лучших описаний сражения в мировой литературе. Толстой — участник Севастопольской кампании, знал войну изнутри.\n\n## Наташа Ростова\n\nОдин из самых живых женских образов в литературе — от 13-летней девочки до взрослой матери.\n\n## Цитаты\n\n> «Если допустить, что жизнь человеческая может управляться разумом, то уничтожится сама возможность жизни.»\n\nСм. также: [[Достоевский — Преступление и наказание]], [[Экзистенциализм в литературе]]',
 TRUE, 10, 5, NOW() - INTERVAL '27 days', NOW() - INTERVAL '2 hours'),

(53, 'Кафка — Процесс', E'# Кафка — «Процесс» (1925, посмертно)\n\n## Сюжет\n\nБанковский служащий Йозеф К. в день своего рождения арестован — без объяснения причин, без предъявления обвинения. Всю книгу он пытается разобраться в своём «Процессе».\n\n## Что такое «кафкианское»?\n\n**Кафкианский** — значит:\n- Бюрократический абсурд, парализующий человека\n- Анонимная власть, непостижимая и бессмысленная\n- Вина без преступления\n- Процедура важнее справедливости\n\nЭто слово вошло в словари — «Kafka-esque» — и означает именно этот мир.\n\n## Интерпретации\n\n### Экзистенциальная\nЧеловек брошен в мир без смысла, судим непостижимым законом (см. [[Экзистенциализм в литературе]]).\n\n### Психоаналитическая\nВина и страх наказания — интроецированный отцовский авторитет (Кафка и его отец).\n\n### Политическая\nПредсказание тоталитаризма: государство обвиняет без объяснений, человек виновен по умолчанию.\n\n### Теологическая (Вальтер Беньямин)\nБожественный суд непостижим, человек никогда не может знать, угоден ли он Богу.\n\n## «Притча о Законе»\n\nВнутри романа — знаменитая притча: человек всю жизнь ждёт у Врат Закона. Перед смертью узнаёт, что врата были только для него.\n\n## Кафка и его рукописи\n\nКафка просил Макса Брода сжечь все рукописи. Брод не выполнил волю друга — и мы получили «Процесс», «Замок», «Америку».\n\nСм. также: [[Достоевский — Преступление и наказание]], [[Экзистенциализм в литературе]]',
 TRUE, 10, 5, NOW() - INTERVAL '26 days', NOW() - INTERVAL '3 hours'),

(54, 'Экзистенциализм в литературе', E'# Экзистенциализм в литературе\n\nЭкзистенциализм — философское течение, исследующее существование человека: свободу, ответственность, тревогу, смерть, бессмысленность.\n\n## Ключевые авторы\n\n### Альбер Камю (1913–1960)\n\n**«Посторонний»** (1942) — Мёрсо убивает человека на пляже «из-за солнца». Приговорён не за убийство, а за то, что не плакал на похоронах матери.\n\n**«Чума»** (1947) — Оран в изоляции. Болезнь = нацизм, абсурд, ежедневный героизм маленьких людей.\n\n**«Миф о Сизифе»** — абсурд и единственно правильный ответ: бунт.\n\n### Жан-Поль Сартр (1905–1980)\n\n**«Тошнота»** (1938) — Антуан Рокантен осознаёт бессмысленность существования вещей и людей.\n\n**«Мухи»** — переработка мифа об Оресте. Свобода страшнее несвободы.\n\n> «Ад — это другие» (Les autres — «За закрытыми дверями»)\n\n### Симона де Бовуар (1908–1986)\n\n**«Второй пол»** — фундамент феминизма: «Женщиной не рождаются, ею становятся».\n\n### Франц Кафка (1883–1924)\n\nПредшественник экзистенциализма — см. [[Кафка — Процесс]].\n\n### Фёдор Достоевский (1821–1881)\n\nРусский «протоэкзистенциалист» — см. [[Достоевский — Преступление и наказание]].\n\n## Экзистенциальные темы в литературе\n\n1. **Абсурд** — разрыв между поиском смысла и молчанием мира\n2. **Заброшенность** — мы «брошены» в существование без выбора\n3. **Проект** — мы сами себя создаём через выборы\n4. **Тревога** — осознание радикальной свободы\n5. **Аутентичность** — жить своей, а не «они так говорят» жизнью\n\nСм. также: [[Кафка — Процесс]], [[Достоевский — Преступление и наказание]], [[Смысл жизни]]',
 TRUE, 10, 5, NOW() - INTERVAL '25 days', NOW() - INTERVAL '4 hours');

-- --- Хранилище 11: Продуктивность (Алексей) ---
INSERT INTO "Note" (id, title, content, is_public, storage_id, author_id, created_at, updated_at) OVERRIDING SYSTEM VALUE VALUES

(55, 'Метод GTD (Getting Things Done)', E'# Getting Things Done — Дэвид Аллен\n\nGTD — система управления задачами, которую описал Дэвид Аллен в книге 2001 года.\n\n## Пять этапов\n\n### 1. Захват (Capture)\nВсё, что требует внимания → единый «инбокс». Мозг — не для хранения, а для мышления.\n\n### 2. Прояснение (Clarify)\nДля каждого элемента инбокса:\n```\nЭто мусор? → Удалить\nНужна информация? → Справочник\nНужно действие? → Что конкретно нужно сделать?\n  └── Займёт < 2 минут? → Сделать сейчас\n  └── Не мне? → Делегировать\n  └── Мне, позже? → Отложить\n```\n\n### 3. Организация (Organize)\n- **Следующие действия** — что конкретно делать прямо сейчас\n- **Проекты** — всё, что требует > 1 действия\n- **Список ожидания** — делегированное, ждём ответа\n- **Когда-нибудь/может быть** — идеи без срока\n- **Календарь** — только с чёткой датой/временем\n\n### 4. Обзор (Reflect)\n- **Еженедельный обзор** — ключевой ритуал GTD\n  - Очистить инбокс\n  - Обновить списки\n  - Просмотреть проекты\n  - Просмотреть «когда-нибудь»\n\n### 5. Вовлечение (Engage)\nДелать правильное дело в правильный момент.\nВыбор задачи по: контексту, времени, энергии, приоритету.\n\n## Горизонты планирования\n\n| Горизонт | Описание                         |\n|----------|----------------------------------|\n| Земля    | Текущие действия                 |\n| 10 м     | Текущие проекты                  |\n| 500 м    | Зоны ответственности             |\n| 1000 м   | Цели на 1–2 года                 |\n| 3000 м   | Цели на 3–5 лет                  |\n| 50 000 м | Жизненная миссия и принципы      |\n\nСм. также: [[Техника Pomodoro]], [[Система Zettelkasten]], [[Deep Work — глубокая работа]]',
 TRUE, 11, 1, NOW() - INTERVAL '50 days', NOW() - INTERVAL '6 hours'),

(56, 'Техника Pomodoro', E'# Техника Pomodoro\n\nМетод управления временем, разработанный Франческо Чирилло в конце 1980-х. Назван по форме кухонного таймера-помидора.\n\n## Базовая техника\n\n1. Выбери задачу\n2. Установи таймер на **25 минут**\n3. Работай без отвлечений до звонка\n4. Сделай **короткий перерыв (5 мин)**\n5. Каждые 4 помодоро → **длинный перерыв (15–30 мин)**\n\n## Почему работает?\n\n- **Закон Паркинсона:** работа занимает всё отведённое время\n- **Преодоление прокрастинации:** «Просто 25 минут» — низкий психологический барьер\n- **Осознанность:** ты знаешь, сколько «помидоров» потратил\n- **Защита от перфекционизма:** работа завершается, когда звонит таймер\n\n## Адаптации\n\n### Короткие сессии (15/5)\nДля высококогнитивных задач — меньший спринт, меньше усталости.\n\n### Длинные сессии (50/10)\nДля работы, требующей разгона — глубокий фокус.\n\n### Техника «52/17»\nИсследование DeskTime: продуктивные работники работают 52 мин и отдыхают 17.\n\n## Ограничения\n\n- Не подходит для творческих состояний потока — прерывание разрушает концентрацию\n- Внешние встречи ломают систему\n- Нужна тихая среда\n\n## Отслеживание\n\nПосле каждого помидоро отмечай X. Каждое прерывание — апостроф.\nВ конце дня: сколько помидоров = сколько реальной работы.\n\nСм. также: [[Метод GTD (Getting Things Done)]], [[Deep Work — глубокая работа]]',
 TRUE, 11, 1, NOW() - INTERVAL '48 days', NOW() - INTERVAL '8 hours'),

(57, 'Система Zettelkasten', E'# Система Zettelkasten\n\nZettelkasten (нем. «ящик карточек») — метод ведения заметок, разработанный немецким социологом Никласом Луманом.\n\n## Луман и его Zettelkasten\n\nЛуман (1927–1998) написал более **70 книг** и **400 статей** с помощью системы из ~90 000 карточек. Он говорил, что разговаривает с ней, как с умным собеседником.\n\n## Принципы\n\n### Атомарность\nОдна заметка = одна идея. Маленькие, самодостаточные записи.\n\n### Связи важнее иерархии\nВместо папок — **ссылки**. Как в этой системе — `[[вики-ссылки]]`.\n\n### Собственными словами\nПисать только своими словами — это форсирует понимание.\n\n### Три типа заметок\n\n1. **Fleeting notes** — быстрые записи на ходу (потом обработать)\n2. **Literature notes** — заметки по источникам (кратко, своими словами + ссылка)\n3. **Permanent notes** — атомарные идеи, связанные с другими\n\n## Современные инструменты\n\n| Инструмент    | Тип           | Особенности              |\n|---------------|---------------|--------------------------|\n| Obsidian      | Локальный     | Markdown, граф связей    |\n| Roam Research | Облако        | Блоки, граф              |\n| Logseq        | Локальный     | Граф, открытый код       |\n| Notion        | Облако        | Базы данных              |\n| SmysloGraf    | Веб           | Вики-ссылки, теги, публичные хранилища |\n\n## Zettelkasten vs GTD\n\n- GTD — управление **задачами** и **действиями**\n- Zettelkasten — управление **знаниями** и **идеями**\n\nОни отлично дополняют друг друга: GTD даёт ясность, Zettelkasten даёт мышление.\n\nСм. также: [[Метод GTD (Getting Things Done)]], [[Deep Work — глубокая работа]]',
 TRUE, 11, 1, NOW() - INTERVAL '46 days', NOW() - INTERVAL '10 hours'),

(58, 'Deep Work — глубокая работа', E'# Deep Work — Кэл Ньюпорт\n\n> «Профессиональная деятельность, выполняемая в состоянии полной концентрации, без отвлечений, которая доводит когнитивные способности до предела и создаёт новую ценность.»\n\n## Глубокая vs Поверхностная работа\n\n| Глубокая работа              | Поверхностная работа           |\n|------------------------------|--------------------------------|\n| Высокая когнитивная нагрузка | Низкая когнитивная нагрузка   |\n| Создаёт ценность             | Поддерживает существующее      |\n| Сложно воспроизвести         | Легко воспроизвести            |\n| Примеры: написание кода, исследование | Примеры: email, встречи |\n\n## Четыре философии Deep Work\n\n### Монашеская\nРадикальное исключение поверхностной работы. Кнут Кнут — не принимает email.\n\n### Двухрежимная\nПериоды полного отшельничества чередуются с открытостью. Дни/недели глубокой работы.\n\n### Ритмичная\nЕжедневный фиксированный блок. Каждое утро 2–4 часа — самый практичный вариант.\n\n### Журналистская\nГлубокая работа по возможности, в любой момент. Требует тренировки.\n\n## Правила\n\n### 1. Работай в глубину\n- Фиксированное время и место\n- Ритуалы запуска\n- Грандиозные жесты (поездка ради работы)\n\n### 2. Принимай скуку\nСопротивляйся импульсу к отвлечению. Тренируй мозг концентрироваться.\n\n### 3. Откажись от соцсетей\n«Сети инструментов» — любой инструмент используй, только если польза > вред.\n\n### 4. Дренируй мелочёвку\n- Планируй каждый рабочий час\n- Конец рабочего дня — ритуал завершения\n\n## 4DX (Four Disciplines of Execution)\n\n1. Фокус на WIG (Wildly Important Goal)\n2. Действуй на опережающих метриках\n3. Веди убедительный счёт\n4. Еженедельный отчёт\n\nСм. также: [[Метод GTD (Getting Things Done)]], [[Техника Pomodoro]], [[Система Zettelkasten]]',
 TRUE, 11, 1, NOW() - INTERVAL '44 days', NOW() - INTERVAL '12 hours'),

(59, 'Управление вниманием', E'# Управление вниманием\n\n> «Внимание — это новая нефть. Компании борются за него.»\n\n## Экономика внимания\n\nСоцсети, новости, реклама — все борются за наше внимание. Алгоритмы оптимизированы на вовлечённость (→ дофамин → привычка).\n\n**Тристан Харрис:** «Нет смысла обвинять себя в слабоволии — против тебя работают лучшие инженеры мира».\n\n## Типы внимания\n\n- **Произвольное** — намеренный фокус (устаёт)\n- **Непроизвольное** — захват ярким стимулом\n- **Восстановительное** — природа, прогулки, мечтания\n\n## Что разрушает внимание\n\n1. **Уведомления** — прерывание стоит 23 минуты восстановления (исслед. Gloria Mark)\n2. **Переключение задач** — «налог на переключение» (~40% продуктивности)\n3. **Open-plan offices** — постоянный фоновый шум\n4. **Инфоперегрузка** — слишком много входящего\n\n## Стратегии защиты внимания\n\n### Батчинг\nГруппировать однотипные задачи: обработать все email раз в день, а не постоянно.\n\n### Async first\nПо умолчанию — асинхронная коммуникация. Синхронные встречи — только когда необходимо.\n\n### Цифровой минимализм\nКэл Ньюпорт: **30-дневный детокс** от опциональных технологий, затем осознанный выбор — возвращать ли.\n\n### Однозадачность\nРадикальная однозадачность: одна задача → полная концентрация → завершить.\n\n## «Поток» (Flow) — Чиксентмихайи\n\nСостояние полной погружённости = высокий вызов + высокий навык. В потоке:\n- Время растворяется\n- Исчезает самосознание\n- Максимальная продуктивность и удовольствие\n\nСм. также: [[Deep Work — глубокая работа]], [[Метод GTD (Getting Things Done)]], [[Техника Pomodoro]]',
 TRUE, 11, 1, NOW() - INTERVAL '42 days', NOW() - INTERVAL '14 hours');

SELECT setval('"Note_id_seq"', 59);

-- ============================================================
-- 6. ТЕГИ ЗАМЕТОК
-- ============================================================
INSERT INTO "NoteTag" (note_id, tag_id, created_at) VALUES
  -- Хранилище 1: Программирование
  (1,  1,  NOW() - INTERVAL '88 days'), (1,  15, NOW() - INTERVAL '88 days'),
  (2,  1,  NOW() - INTERVAL '87 days'), (2,  15, NOW() - INTERVAL '87 days'),
  (3,  1,  NOW() - INTERVAL '86 days'), (3,  15, NOW() - INTERVAL '86 days'),
  (4,  1,  NOW() - INTERVAL '85 days'), (4,  15, NOW() - INTERVAL '85 days'),
  (5,  1,  NOW() - INTERVAL '84 days'), (5,  15, NOW() - INTERVAL '84 days'),
  (6,  1,  NOW() - INTERVAL '83 days'), (6,  13, NOW() - INTERVAL '83 days'),
  (7,  1,  NOW() - INTERVAL '82 days'), (7,  7,  NOW() - INTERVAL '82 days'),
  (8,  1,  NOW() - INTERVAL '81 days'), (8,  5,  NOW() - INTERVAL '81 days'),
  (9,  1,  NOW() - INTERVAL '80 days'), (9,  14, NOW() - INTERVAL '80 days'),
  (10, 1,  NOW() - INTERVAL '79 days'), (10, 5,  NOW() - INTERVAL '79 days'),
  (11, 1,  NOW() - INTERVAL '78 days'), (11, 17, NOW() - INTERVAL '78 days'),
  (12, 1,  NOW() - INTERVAL '77 days'), (12, 9,  NOW() - INTERVAL '77 days'),
  (13, 1,  NOW() - INTERVAL '76 days'), (13, 15, NOW() - INTERVAL '76 days'),
  (14, 1,  NOW() - INTERVAL '75 days'), (14, 13, NOW() - INTERVAL '75 days'),
  (15, 1,  NOW() - INTERVAL '74 days'), (15, 5,  NOW() - INTERVAL '74 days'),
  -- Личный дневник (приватное)
  (16, 4,  NOW() - INTERVAL '60 days'), (16, 16, NOW() - INTERVAL '60 days'),
  (17, 4,  NOW() - INTERVAL '55 days'), (17, 6,  NOW() - INTERVAL '55 days'),
  -- Хранилище 3: Наука
  (18, 2,  NOW() - INTERVAL '73 days'), (18, 11, NOW() - INTERVAL '73 days'),
  (19, 2,  NOW() - INTERVAL '72 days'), (19, 11, NOW() - INTERVAL '72 days'),
  (20, 2,  NOW() - INTERVAL '71 days'), (20, 11, NOW() - INTERVAL '71 days'),
  (21, 2,  NOW() - INTERVAL '70 days'), (21, 12, NOW() - INTERVAL '70 days'),
  (22, 2,  NOW() - INTERVAL '69 days'), (22, 12, NOW() - INTERVAL '69 days'),
  (23, 2,  NOW() - INTERVAL '68 days'), (23, 1,  NOW() - INTERVAL '68 days'),
  (24, 2,  NOW() - INTERVAL '67 days'), (24, 12, NOW() - INTERVAL '67 days'),
  -- Хранилище 4: Рабочее (приватное)
  (25, 5,  NOW() - INTERVAL '50 days'), (25, 17, NOW() - INTERVAL '50 days'),
  -- Хранилище 5: Философия
  (26, 8,  NOW() - INTERVAL '58 days'), (26, 21, NOW() - INTERVAL '58 days'),
  (27, 8,  NOW() - INTERVAL '57 days'), (27, 21, NOW() - INTERVAL '57 days'),
  (28, 8,  NOW() - INTERVAL '56 days'), (28, 21, NOW() - INTERVAL '56 days'),
  (29, 8,  NOW() - INTERVAL '55 days'), (29, 6,  NOW() - INTERVAL '55 days'),
  (30, 8,  NOW() - INTERVAL '54 days'), (30, 7,  NOW() - INTERVAL '54 days'),
  (31, 8,  NOW() - INTERVAL '53 days'), (31, 16, NOW() - INTERVAL '53 days'),
  -- Хранилище 6: Математика
  (32, 9,  NOW() - INTERVAL '57 days'), (32, 8,  NOW() - INTERVAL '57 days'),
  (33, 9,  NOW() - INTERVAL '56 days'), (33, 2,  NOW() - INTERVAL '56 days'),
  (34, 9,  NOW() - INTERVAL '55 days'), (34, 8,  NOW() - INTERVAL '55 days'),
  (35, 9,  NOW() - INTERVAL '54 days'), (35, 2,  NOW() - INTERVAL '54 days'),
  (36, 9,  NOW() - INTERVAL '53 days'), (36, 2,  NOW() - INTERVAL '53 days'),
  -- Черновики (приватное)
  (37, 8,  NOW() - INTERVAL '40 days'), (37, 4,  NOW() - INTERVAL '40 days'),
  (38, 6,  NOW() - INTERVAL '35 days'), (38, 8,  NOW() - INTERVAL '35 days'),
  -- Хранилище 7: Дизайн
  (39, 18, NOW() - INTERVAL '44 days'), (39, 7,  NOW() - INTERVAL '44 days'),
  (40, 18, NOW() - INTERVAL '43 days'), (40, 10, NOW() - INTERVAL '43 days'),
  (41, 18, NOW() - INTERVAL '42 days'), (41, 10, NOW() - INTERVAL '42 days'),
  (42, 18, NOW() - INTERVAL '41 days'), (42, 21, NOW() - INTERVAL '41 days'),
  (43, 18, NOW() - INTERVAL '40 days'), (43, 1,  NOW() - INTERVAL '40 days'),
  -- Хранилище 8: Путешествия
  (44, 19, NOW() - INTERVAL '35 days'), (44, 4,  NOW() - INTERVAL '35 days'),
  (45, 19, NOW() - INTERVAL '32 days'),
  (46, 19, NOW() - INTERVAL '28 days'), (46, 3,  NOW() - INTERVAL '28 days'),
  -- Хранилище 9: История
  (47, 3,  NOW() - INTERVAL '29 days'), (47, 6,  NOW() - INTERVAL '29 days'),
  (48, 3,  NOW() - INTERVAL '28 days'), (48, 10, NOW() - INTERVAL '28 days'),
  (49, 3,  NOW() - INTERVAL '27 days'),
  (50, 3,  NOW() - INTERVAL '26 days'), (50, 5,  NOW() - INTERVAL '26 days'),
  -- Хранилище 10: Литература
  (51, 20, NOW() - INTERVAL '28 days'), (51, 6,  NOW() - INTERVAL '28 days'),
  (52, 20, NOW() - INTERVAL '27 days'), (52, 6,  NOW() - INTERVAL '27 days'),
  (53, 20, NOW() - INTERVAL '26 days'), (53, 8,  NOW() - INTERVAL '26 days'),
  (54, 20, NOW() - INTERVAL '25 days'), (54, 8,  NOW() - INTERVAL '25 days'),
  -- Хранилище 11: Продуктивность
  (55, 16, NOW() - INTERVAL '50 days'), (55, 7,  NOW() - INTERVAL '50 days'),
  (56, 16, NOW() - INTERVAL '48 days'),
  (57, 16, NOW() - INTERVAL '46 days'), (57, 7,  NOW() - INTERVAL '46 days'),
  (58, 16, NOW() - INTERVAL '44 days'), (58, 6,  NOW() - INTERVAL '44 days'),
  (59, 16, NOW() - INTERVAL '42 days'), (59, 21, NOW() - INTERVAL '42 days');

-- ============================================================
-- 7. ВИКИ-ССЫЛКИ (Links)
-- ============================================================
INSERT INTO "Link" (source_note_id, target_note_id, created_at) VALUES
  -- Хранилище 1: Программирование (граф алгоритмов)
  (1, 2,  NOW() - INTERVAL '10 days'),  -- Введение → Сортировка пузырьком
  (1, 3,  NOW() - INTERVAL '10 days'),  -- Введение → Быстрая сортировка
  (1, 4,  NOW() - INTERVAL '10 days'),  -- Введение → Бинарный поиск
  (1, 5,  NOW() - INTERVAL '10 days'),  -- Введение → Структуры данных
  (2, 1,  NOW() - INTERVAL '20 days'),
  (2, 3,  NOW() - INTERVAL '20 days'),
  (3, 1,  NOW() - INTERVAL '15 days'),
  (3, 2,  NOW() - INTERVAL '15 days'),
  (4, 1,  NOW() - INTERVAL '12 days'),
  (4, 5,  NOW() - INTERVAL '12 days'),
  (5, 1,  NOW() - INTERVAL '8 days'),
  (5, 4,  NOW() - INTERVAL '8 days'),
  (5, 6,  NOW() - INTERVAL '8 days'),
  (5, 13, NOW() - INTERVAL '8 days'),   -- Структуры → Дейкстра
  (6, 5,  NOW() - INTERVAL '5 days'),
  (6, 1,  NOW() - INTERVAL '5 days'),
  (6, 7,  NOW() - INTERVAL '5 days'),
  (7, 6,  NOW() - INTERVAL '3 days'),
  (7, 8,  NOW() - INTERVAL '3 days'),
  (7, 14, NOW() - INTERVAL '3 days'),   -- Паттерны → ФП
  (8, 7,  NOW() - INTERVAL '2 days'),
  (8, 9,  NOW() - INTERVAL '2 days'),
  (8, 12, NOW() - INTERVAL '2 days'),   -- REST → SQL
  (9, 8,  NOW() - INTERVAL '1 day'),
  (9, 7,  NOW() - INTERVAL '1 day'),
  (10, 8, NOW() - INTERVAL '4 days'),
  (10, 11, NOW() - INTERVAL '4 days'),  -- Git → Docker
  (11, 10, NOW() - INTERVAL '6 days'),
  (11, 12, NOW() - INTERVAL '6 days'),  -- Docker → SQL
  (12, 8,  NOW() - INTERVAL '3 days'),
  (12, 11, NOW() - INTERVAL '3 days'),
  (13, 5,  NOW() - INTERVAL '7 days'),  -- Дейкстра → Структуры данных
  (13, 1,  NOW() - INTERVAL '7 days'),
  (14, 6,  NOW() - INTERVAL '9 days'),  -- ФП → Python
  (14, 7,  NOW() - INTERVAL '9 days'),
  (15, 6,  NOW() - INTERVAL '11 days'), -- Тестирование → Python
  (15, 10, NOW() - INTERVAL '11 days'),
  -- Личный дневник
  (16, 17, NOW() - INTERVAL '5 days'),
  (17, 16, NOW() - INTERVAL '2 days'),
  -- Хранилище 3: Наука
  (18, 19, NOW() - INTERVAL '7 days'),  -- Клетка → ДНК
  (18, 20, NOW() - INTERVAL '7 days'),  -- Клетка → Эволюция
  (19, 18, NOW() - INTERVAL '6 days'),
  (19, 20, NOW() - INTERVAL '6 days'),
  (19, 23, NOW() - INTERVAL '6 days'),  -- ДНК → Нейросети
  (20, 18, NOW() - INTERVAL '5 days'),
  (20, 19, NOW() - INTERVAL '5 days'),
  (20, 21, NOW() - INTERVAL '5 days'),  -- Эволюция → Квантовая
  (21, 22, NOW() - INTERVAL '4 days'),  -- Квантовая → Относительность
  (21, 24, NOW() - INTERVAL '4 days'),  -- Квантовая → Термодинамика
  (22, 21, NOW() - INTERVAL '3 days'),
  (22, 24, NOW() - INTERVAL '3 days'),
  (23, 19, NOW() - INTERVAL '8 days'),  -- Нейросети → ДНК
  (23, 21, NOW() - INTERVAL '8 days'),
  (24, 21, NOW() - INTERVAL '9 days'),
  (24, 22, NOW() - INTERVAL '9 days'),
  -- Хранилище 5: Философия
  (26, 27, NOW() - INTERVAL '2 hours'),
  (26, 28, NOW() - INTERVAL '2 hours'),
  (26, 30, NOW() - INTERVAL '2 hours'),
  (27, 26, NOW() - INTERVAL '1 day'),
  (27, 28, NOW() - INTERVAL '1 day'),
  (28, 26, NOW() - INTERVAL '6 hours'),
  (28, 27, NOW() - INTERVAL '6 hours'),
  (28, 29, NOW() - INTERVAL '6 hours'),
  (28, 31, NOW() - INTERVAL '6 hours'),
  (29, 28, NOW() - INTERVAL '12 hours'),
  (29, 27, NOW() - INTERVAL '12 hours'),
  (29, 31, NOW() - INTERVAL '12 hours'),
  (30, 26, NOW() - INTERVAL '3 hours'),
  (30, 28, NOW() - INTERVAL '3 hours'),
  (31, 29, NOW() - INTERVAL '5 hours'),
  (31, 28, NOW() - INTERVAL '5 hours'),
  -- Хранилище 6: Математика
  (32, 33, NOW() - INTERVAL '1 day'),
  (32, 34, NOW() - INTERVAL '1 day'),
  (32, 35, NOW() - INTERVAL '1 day'),
  (33, 32, NOW() - INTERVAL '18 hours'),
  (33, 34, NOW() - INTERVAL '18 hours'),
  (33, 36, NOW() - INTERVAL '18 hours'),
  (34, 32, NOW() - INTERVAL '10 hours'),
  (34, 33, NOW() - INTERVAL '10 hours'),
  (34, 36, NOW() - INTERVAL '10 hours'),
  (35, 32, NOW() - INTERVAL '8 hours'),
  (36, 33, NOW() - INTERVAL '6 hours'),
  (36, 34, NOW() - INTERVAL '6 hours'),
  -- Черновики
  (37, 27, NOW() - INTERVAL '3 days'),
  (38, 29, NOW() - INTERVAL '1 day'),   -- Список книг → Смысл жизни
  -- Хранилище 7: Дизайн
  (39, 40, NOW() - INTERVAL '30 minutes'),
  (39, 41, NOW() - INTERVAL '30 minutes'),
  (39, 42, NOW() - INTERVAL '30 minutes'),
  (39, 43, NOW() - INTERVAL '30 minutes'),
  (40, 39, NOW() - INTERVAL '1 hour'),
  (40, 41, NOW() - INTERVAL '1 hour'),
  (40, 43, NOW() - INTERVAL '1 hour'),
  (41, 39, NOW() - INTERVAL '2 hours'),
  (41, 40, NOW() - INTERVAL '2 hours'),
  (42, 39, NOW() - INTERVAL '3 hours'),
  (42, 43, NOW() - INTERVAL '3 hours'),
  (43, 39, NOW() - INTERVAL '4 hours'),
  (43, 40, NOW() - INTERVAL '4 hours'),
  (43, 41, NOW() - INTERVAL '4 hours'),
  (43, 42, NOW() - INTERVAL '4 hours'),
  -- Хранилище 8: Путешествия
  (44, 45, NOW() - INTERVAL '2 hours'),
  (44, 46, NOW() - INTERVAL '2 hours'),
  (45, 44, NOW() - INTERVAL '5 hours'),
  (45, 46, NOW() - INTERVAL '5 hours'),
  (46, 44, NOW() - INTERVAL '1 hour'),
  (46, 45, NOW() - INTERVAL '1 hour'),
  -- Хранилище 9: История
  (47, 48, NOW() - INTERVAL '4 hours'),
  (47, 50, NOW() - INTERVAL '4 hours'),
  (48, 47, NOW() - INTERVAL '5 hours'),
  (48, 49, NOW() - INTERVAL '5 hours'),
  (49, 48, NOW() - INTERVAL '6 hours'),
  (49, 50, NOW() - INTERVAL '6 hours'),
  (50, 47, NOW() - INTERVAL '7 hours'),
  (50, 49, NOW() - INTERVAL '7 hours'),
  -- Хранилище 10: Литература
  (51, 52, NOW() - INTERVAL '1 hour'),
  (51, 53, NOW() - INTERVAL '1 hour'),
  (51, 54, NOW() - INTERVAL '1 hour'),
  (52, 51, NOW() - INTERVAL '2 hours'),
  (52, 54, NOW() - INTERVAL '2 hours'),
  (53, 51, NOW() - INTERVAL '3 hours'),
  (53, 54, NOW() - INTERVAL '3 hours'),
  (54, 51, NOW() - INTERVAL '4 hours'),
  (54, 52, NOW() - INTERVAL '4 hours'),
  (54, 53, NOW() - INTERVAL '4 hours'),
  -- Перекрёстные ссылки между хранилищами
  (54, 29, NOW() - INTERVAL '4 hours'), -- Экзист. лит-ра → Смысл жизни (философия)
  (35, 23, NOW() - INTERVAL '8 hours'), -- уже выше, ок
  -- Хранилище 11: Продуктивность
  (55, 56, NOW() - INTERVAL '6 hours'),
  (55, 57, NOW() - INTERVAL '6 hours'),
  (55, 58, NOW() - INTERVAL '6 hours'),
  (56, 55, NOW() - INTERVAL '8 hours'),
  (56, 58, NOW() - INTERVAL '8 hours'),
  (57, 55, NOW() - INTERVAL '10 hours'),
  (57, 58, NOW() - INTERVAL '10 hours'),
  (58, 55, NOW() - INTERVAL '12 hours'),
  (58, 56, NOW() - INTERVAL '12 hours'),
  (58, 57, NOW() - INTERVAL '12 hours'),
  (59, 55, NOW() - INTERVAL '14 hours'),
  (59, 56, NOW() - INTERVAL '14 hours'),
  (59, 58, NOW() - INTERVAL '14 hours');

-- ============================================================
-- 8. СОХРАНЁННЫЕ ХРАНИЛИЩА
-- ============================================================
INSERT INTO "SavedStorage" (user_id, storage_id, saved_at) VALUES
  -- Марина сохраняет
  (2, 1,  NOW() - INTERVAL '55 days'),  -- Марина → Программирование (Алексей)
  (2, 5,  NOW() - INTERVAL '40 days'),  -- Марина → Философия (Дмитрий)
  (2, 6,  NOW() - INTERVAL '35 days'),  -- Марина → Математика (Дмитрий)
  -- Дмитрий сохраняет
  (3, 1,  NOW() - INTERVAL '40 days'),  -- Дмитрий → Программирование (Алексей)
  (3, 3,  NOW() - INTERVAL '30 days'),  -- Дмитрий → Наука (Марина)
  (3, 11, NOW() - INTERVAL '20 days'),  -- Дмитрий → Продуктивность (Алексей)
  -- Алексей сохраняет
  (1, 3,  NOW() - INTERVAL '50 days'),  -- Алексей → Наука (Марина)
  (1, 5,  NOW() - INTERVAL '35 days'),  -- Алексей → Философия (Дмитрий)
  (1, 7,  NOW() - INTERVAL '20 days'),  -- Алексей → Дизайн (София)
  (1, 9,  NOW() - INTERVAL '15 days'),  -- Алексей → История (Иван)
  -- София сохраняет
  (4, 11, NOW() - INTERVAL '25 days'),  -- София → Продуктивность (Алексей)
  (4, 5,  NOW() - INTERVAL '20 days'),  -- София → Философия (Дмитрий)
  (4, 10, NOW() - INTERVAL '15 days'),  -- София → Литература (Иван)
  -- Иван сохраняет
  (5, 5,  NOW() - INTERVAL '20 days'),  -- Иван → Философия (Дмитрий)
  (5, 3,  NOW() - INTERVAL '15 days'),  -- Иван → Наука (Марина)
  (5, 6,  NOW() - INTERVAL '10 days'),  -- Иван → Математика (Дмитрий)
  (5, 11, NOW() - INTERVAL '5 days');   -- Иван → Продуктивность (Алексей)

COMMIT;

-- ============================================================
-- Итоговая статистика
-- ============================================================
SELECT 'Users'         AS tbl, COUNT(*) AS cnt FROM "User"
UNION ALL SELECT 'Tags',          COUNT(*) FROM "Tag"
UNION ALL SELECT 'Storages',      COUNT(*) FROM "Storage"
UNION ALL SELECT 'StorageTags',   COUNT(*) FROM "StorageTag"
UNION ALL SELECT 'Notes',         COUNT(*) FROM "Note"
UNION ALL SELECT 'NoteTags',      COUNT(*) FROM "NoteTag"
UNION ALL SELECT 'Links',         COUNT(*) FROM "Link"
UNION ALL SELECT 'SavedStorages', COUNT(*) FROM "SavedStorage"
ORDER BY tbl;
