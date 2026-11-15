# Neovim на Debian 13 — рабочая конфигурация

Личная, минимальная конфигурация **Neovim 0.12.6** для **Debian GNU/Linux 13 (Trixie)**, KDE Plasma и терминала Fish. Основной фокус: **Python**, Bash, Lua, Markdown, JSON, YAML, Git и работа с проектами.

> Это документация для **моей проверенной конфигурации**, а не универсальный установщик. Актуальные настройки находятся в каталоге `nvim/` данного репозитория. Версии плагинов зафиксированы в `nvim/lazy-lock.json`.

## Возможности

| Задача | Компонент |
| --- | --- |
| Менеджер плагинов | [lazy.nvim](https://github.com/folke/lazy.nvim) |
| Подсветка синтаксиса | [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) |
| Анализ Python и переход к определениям | [Pyright](https://github.com/microsoft/pyright) + встроенный LSP |
| Линтинг и форматирование Python | [Ruff](https://docs.astral.sh/ruff/) |
| Автодополнение | [blink.cmp](https://github.com/Saghen/blink.cmp) |
| Файловый менеджер | [Oil.nvim](https://github.com/stevearc/oil.nvim) |
| Поиск файлов и текста | [Telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) + ripgrep |
| Git-изменения в редакторе | [Gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) |
| Тема | [Catppuccin Mocha](https://github.com/catppuccin/nvim) |
| Строка состояния | [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) |

Дополнительно используются `plenary.nvim` и `nvim-web-devicons` как зависимости других плагинов. По результатам настройки lazy.nvim показывал **10 плагинов всего**, из них некоторые загружаются только по необходимости.

## Принципы

- Не подключать Debian testing/unstable и случайные сторонние APT-репозитории ради редактора.
- Устанавливать системные утилиты через официальный APT, а Neovim — из официального релиза разработчиков в `/opt`.
- Не вмешиваться в системный Python: Pyright установлен через `pipx`, Ruff уже находился в `~/.local/bin`.
- Не устанавливать Mason и LuaRocks без необходимости. Поддержка LuaRocks в lazy.nvim отключена.
- Хранить конфигурацию в Git как обычные файлы, а не только в архиве.
- Не запускать неконтролируемые обновления: `lazy-lock.json` отслеживается в Git.

## Быстрый старт

Подробная установка: **[INSTALL.md](INSTALL.md)**. Клавиши: **[KEYMAP.md](KEYMAP.md)**. Диагностика: **[TROUBLESHOOTING.md](TROUBLESHOOTING.md)**.

После установки необходимых утилит и самого Neovim:

```bash
mkdir -p ~/.config
cp -a ./nvim ~/.config/nvim
nvim
```

В Neovim:

```vim
:Lazy sync
:checkhealth
```

Для восстановления именно зафиксированных версий плагинов предпочтительно использовать `:Lazy restore` **после** того, как файл `lazy-lock.json` скопирован вместе с конфигурацией. `:Lazy sync` может выполнять операции обновления в зависимости от состояния установки — перед его применением ознакомься с изменениями.

## Структура репозитория

```text
neovim-config/
├── README.md
├── INSTALL.md
├── KEYMAP.md
├── TROUBLESHOOTING.md
├── .gitignore
└── nvim/
    ├── init.lua
    ├── lazy-lock.json
    └── lua/
        ├── config/
        │   ├── options.lua
        │   ├── keymaps.lua
        │   ├── lazy.lua
        │   └── lsp.lua
        └── plugins/
            ├── init.lua
            ├── treesitter.lua
            ├── blink.lua
            ├── oil.lua
            ├── telescope.lua
            ├── gitsigns.lua
            ├── catppuccin.lua
            └── lualine.lua
```

> Список выше описывает структуру, собранную во время настройки. Если локально файлы отличаются, **источником истины служит скопированный каталог `~/.config/nvim/`**.

## Python-проекты

Рекомендуемый шаблон:

```text
my-project/
├── .venv/
├── pyproject.toml
└── main.py
```

Создание окружения:

```bash
cd ~/projects/my-project
python3 -m venv .venv
```

В `pyproject.toml` можно явно указать среду Pyright:

```toml
[tool.pyright]
venvPath = "."
venv = ".venv"
typeCheckingMode = "basic"

[tool.ruff]
line-length = 88
target-version = "py313"
```

Во время настройки была добавлена попытка автоматической передачи `.venv/bin/python` Pyright при подключении LSP. **Не считай это проверкой активного интерпретатора во всех проектах**: Pyright может отдавать приоритет настройкам проекта. Для воспроизводимости явно указывай `venvPath`/`venv` в `pyproject.toml` и проверяй окружение, если диагностика ведёт себя странно.

## Обновления и резервная копия

Выполнять обновления вручную через `:Lazy update` и после проверки фиксировать новый `lazy-lock.json` в Git. Для возврата к закреплённым версиям: `:Lazy restore`.

```bash
mkdir -p ~/backups
tar -czf ~/backups/nvim-config.tar.gz -C ~/.config nvim
```

Для первого запуска и проверки смотри [INSTALL.md](INSTALL.md).
