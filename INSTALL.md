# Установка Neovim и восстановление конфигурации — Debian 13

Инструкция повторяет настроенную систему: **Debian 13 (Trixie), x86_64, KDE Plasma, Fish, Neovim 0.12.6**.

## 0. Проверки и резервная копия

```bash
cat /etc/os-release
uname -m
command -v nvim
```

Если Neovim уже настроен, сначала сохрани каталог:

```bash
mkdir -p ~/backups
tar -czf ~/backups/nvim-before-restore.tar.gz -C ~/.config nvim
```

При отсутствии `~/.config/nvim` архивировать нечего — этот шаг можно пропустить.

## 1. Установка системных инструментов

```bash
sudo apt update
sudo apt install -y \
  curl git unzip ripgrep fd-find \
  build-essential python3-venv pipx
```

Проверка:

```bash
git --version
rg --version
fdfind --version
python3 --version
```

`fd-find` в Debian предоставляет команду `fdfind`; для Telescope мы настроили поиск через `rg`, поэтому символьную ссылку `fd` создавать необязательно.

## 2. Neovim из официального релиза

В основной конфигурации Neovim был установлен из архива в `/opt`, а команда доступна через `/usr/local/bin/nvim`.

**Безопасный порядок:** открыть [страницу релизов Neovim](https://github.com/neovim/neovim/releases), выбрать стабильную версию для Linux x86_64, скачать архив из **официального проекта**, сравнить SHA-256 с опубликованной разработчиками суммой (если доступна) и только затем распаковать. Не используй произвольные контрольные суммы из сторонних руководств.

Пример для официального архива `nvim-linux-x86_64.tar.gz` после проверки его целостности:

```bash
cd /tmp
# СКАЧАЙ архив с официальной страницы и проверь SHA-256 до продолжения.
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -s /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
nvim --version | head -n 5
command -v nvim
```

Если файл или каталог релиза назван иначе, скорректируй пути. Если `/usr/local/bin/nvim` уже существует, **не создавай поверх него ссылку вслепую**: проверь через `ls -l /usr/local/bin/nvim`. На настроенной машине проверенная версия — `NVIM v0.12.6`.

Официальный сайт: <https://neovim.io/>

## 3. Tree-sitter CLI

Для установленной ветки `nvim-treesitter` использовался отдельный CLI **0.27.2**, без Cargo и без установки из Debian testing.

Официальный проект: <https://github.com/tree-sitter/tree-sitter/releases>

Скачай архив `tree-sitter-cli-linux-x64.zip` из выбранного официального релиза и проверь его контрольную сумму по официальным данным. Пример для уже проверенного файла в `/tmp`:

```bash
cd /tmp
unzip -l tree-sitter-cli-linux-x64.zip
mkdir -p ~/.local/bin
unzip -o tree-sitter-cli-linux-x64.zip tree-sitter -d ~/.local/bin
chmod 755 ~/.local/bin/tree-sitter
~/.local/bin/tree-sitter --version
```

Для Fish, если `~/.local/bin` ещё не в `$PATH`:

```fish
fish_add_path ~/.local/bin
```

Проверка:

```bash
command -v tree-sitter
tree-sitter --version
```

## 4. Pyright и Ruff

**Pyright:** установлен через `pipx`; это не изменяет системные пакеты Python.

```bash
pipx install pyright
pyright --version
command -v pyright-langserver
```

Python-обёртка Pyright может скачать отдельный Node.js при первом запуске. В нашем случае после повторных попыток загрузки команда показала `pyright 1.1.414`. При сетевых ошибках повтори `pyright --version` и проверь доступность Node.js; не делай вывод об успехе по одному факту существования исполняемого файла.

**Ruff** уже был установлен в `~/.local/bin`. На новой машине можно использовать изолированную установку:

```bash
pipx install ruff
ruff --version
command -v ruff
```

Если `ruff` уже существует, сначала выясни источник и версию (`ruff --version`, `command -v ruff`), чтобы не создавать конфликтующие копии.

## 5. Копирование конфигурации

Находясь в корне клонированного репозитория:

```bash
mkdir -p ~/.config
cp -a nvim ~/.config/nvim
```

Если там уже существует каталог `~/.config/nvim`, заранее сохрани его и реши, нужно ли объединять конфигурации или полностью заменить одну другой. Простое `cp -a` поверх существующего каталога может создать вложенную директорию вместо ожидаемой структуры.

Проверка:

```bash
ls ~/.config/nvim/init.lua
ls ~/.config/nvim/lazy-lock.json
```

## 6. Плагины lazy.nvim

В исходной настройке `lazy.nvim` клонировали вручную:

```bash
git clone --filter=blob:none --branch=stable \
  https://github.com/folke/lazy.nvim.git \
  ~/.local/share/nvim/lazy/lazy.nvim
```

Если каталог уже существует, не клонируй повторно. В `~/.config/nvim/lua/config/lazy.lua` автопроверка обновлений отключена, поддержка LuaRocks — также.

Запуск:

```bash
nvim
```

В Neovim:

```vim
:Lazy
:Lazy restore
```

`restore` использует зафиксированные ревизии `lazy-lock.json`. При первой установке убедись, что все плагины установились. Если понадобится синхронизация — `:Lazy sync`, но помни, что она может изменить состояние установки.

## 7. Проверка Python LSP

```bash
mkdir -p ~/projects/nvim-python-test
cd ~/projects/nvim-python-test
python3 -m venv .venv
```

Создай `pyproject.toml`:

```toml
[tool.pyright]
venvPath = "."
venv = ".venv"
typeCheckingMode = "basic"

[tool.ruff]
line-length = 88
target-version = "py313"
```

Открой `nvim main.py`, введи `import pathlib` и `pathlib.` для проверки подсказок, а затем выполни:

```vim
:checkhealth vim.lsp
:lua for _, c in ipairs(vim.lsp.get_clients({bufnr=0})) do print(c.name, c.root_dir, c.offset_encoding) end
```

Ожидаются подключённые клиенты `pyright` и `ruff` с корректным корнем проекта. Для проверки текущего значения, переданного Pyright:

```vim
:lua for _, c in ipairs(vim.lsp.get_clients({bufnr=0})) do if c.name == "pyright" then print(vim.inspect(c.settings.python and c.settings.python.pythonPath)) end end
```

Значение в `client.settings` подтверждает **переданную настройку**, но не гарантирует, что Pyright использует именно этот интерпретатор с учётом конфигурации проекта.

## 8. Финальная проверка

```bash
nvim --headless "+lua print('Neovim config: OK')" +qa
nvim --headless --startuptime /tmp/nvim-startup.log +qa
tail -n 5 /tmp/nvim-startup.log
```

На исходной машине время запуска до `NVIM STARTED` составило **45.632 мс** (разовый локальный замер, не гарантия для другого компьютера).

Внутри Neovim:

```vim
:checkhealth
:Lazy
```

В проверенной установке все 10 плагинов были `already up to date`. Три из них отображались как `Not Loaded` из-за ленивой загрузки — это штатно.

## 9. Сохранение в GitHub

В репозиторий следует коммитить **папку `nvim/` и документацию**, включая `nvim/lazy-lock.json`. Не коммить `~/.local/share/nvim`, установленные бинарники, `.venv` и личные данные.

Обновление конфигурации в локальном репозитории:

```bash
# Выполняй из корня репозитория, если nvim/ уже существует:
cp -a ~/.config/nvim/. ./nvim/
git status
```

После просмотра изменений:

```bash
git add README.md INSTALL.md KEYMAP.md TROUBLESHOOTING.md nvim .gitignore
git commit -m "Document Neovim setup"
```

Выкладывать на GitHub можно позже; команды `git push` здесь намеренно нет.
