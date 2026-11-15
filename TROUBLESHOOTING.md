# Troubleshooting — Neovim на Debian 13

Практические проверки из настройки Neovim 0.12.6, Python 3.13, Pyright, Ruff, Treesitter и lazy.nvim.

## 1. Neovim не запускается

```bash
command -v nvim
nvim --version | head -n 5
ls -l /usr/local/bin/nvim
ls -ld /opt/nvim-linux-x86_64
```

Проверь, что символьная ссылка указывает на существующий исполняемый файл. Не перезаписывай системный `nvim` без необходимости.

## 2. Ошибка Lua-конфигурации

```bash
nvim --headless "+lua print('Neovim config: OK')" +qa
```

Проверь каталоги `~/.config/nvim/init.lua`, `lua/config/` и `lua/plugins/`. При ошибке после изменения файла откати именно последнее изменение. Конфигурация хранится в Git, поэтому удобно использовать `git diff`.

## 3. Ошибка LuaRocks в `:checkhealth lazy`

В исходной установке lazy.nvim показывал ошибки недостающих `luarocks` и Lua 5.1, хотя плагины их не требовали. Убрали лишнюю проверку:

```lua
rocks = {
  enabled = false,
},
```

Это поле находится внутри `require("lazy").setup({ ... })` в `lua/config/lazy.lua`. **Не отключай LuaRocks**, если впоследствии добавишь плагины, которым он действительно нужен.

## 4. Treesitter CLI не найден

Исходное сообщение Fish:

```text
fish: Unknown command: tree-sitter
```

Tree-sitter CLI был установлен в `~/.local/bin/tree-sitter` (в исходной системе версия `0.27.2`).

```bash
~/.local/bin/tree-sitter --version
command -v tree-sitter
```

Для Fish, если путь отсутствует:

```fish
fish_add_path ~/.local/bin
```

Затем:

```vim
:checkhealth nvim-treesitter
```

Точки в таблице `Installed Languages` означают отсутствие отдельных запросов для языка, **а не обязательно ошибку**. На исходной машине парсеры Python, Bash, Lua, JSON, YAML, Markdown, Markdown inline, Vim и Vimdoc были установлены.

## 5. Pyright не запускается / загрузка Node.js прерывается

В ходе установки `pipx install pyright` команда `pyright --version` сначала сообщала о тайм-аутах скачивания Node.js, но затем завершилась строкой:

```text
pyright 1.1.414
```

Проверки:

```bash
command -v pyright
command -v pyright-langserver
pyright --version
```

Если `pyright --version` не завершился успешно, проверь сеть и повтори команду. Обёртка Pyright может самостоятельно скачать Node.js. Не устанавливай глобальный npm, пока это не требуется.

## 6. Ruff: invalid client settings

Сообщение:

```text
LSP[ruff] Ruff received invalid client settings - falling back to default client settings.
```

Причиной был пустой Lua-словарь:

```lua
init_options = { settings = {} }
```

Он может передаваться как JSON-массив вместо объекта. В `lua/config/lsp.lua` заменили его на непустую таблицу:

```lua
init_options = {
  settings = {
    configurationPreference = "filesystemFirst",
  },
},
```

Полностью перезапусти Neovim. Если предупреждение осталось — проверь другие места, где могут передаваться настройки Ruff.

## 7. Предупреждение LSP: разные position encodings

Исходный `:checkhealth vim.lsp` показывал Pyright с UTF-16 и Ruff с UTF-8. В оба LSP добавлены общие клиентские возможности:

```lua
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.general.positionEncodings = { "utf-16" }

-- В конфигурации каждого сервера:
capabilities = vim.deepcopy(capabilities),
```

После перезапуска **проверь фактический результат**, а не только отсутствие предупреждения:

```vim
:lua for _, c in ipairs(vim.lsp.get_clients({bufnr=0})) do print(c.name, c.offset_encoding) end
```

Предпочтительная конфигурация — совпадающая кодировка позиций у обоих серверов. Если сервер не поддерживает выбранную кодировку, потребуется дополнительная диагностика.

## 8. Pyright не видит пакеты из `.venv`

Проверь существование окружения:

```bash
ls -l .venv/bin/python
```

Для Python-проекта надёжнее явно создать `pyproject.toml`:

```toml
[tool.pyright]
venvPath = "."
venv = ".venv"
```

В исходной конфигурации есть автокоманда, передающая путь `.venv/bin/python` в настройку Pyright при `LspAttach`. Это **не гарантирует**, что Pyright выбрал именно этот интерпретатор, если у проекта есть собственная конфигурация. Проверяй диагностику на реальном импорте пакета из окружения.

Проверка корня клиентов:

```vim
:lua for _, c in ipairs(vim.lsp.get_clients({bufnr=0})) do print(c.name, c.root_dir) end
```

## 9. blink.cmp: предупреждение о providers

Сообщение:

```text
Some providers may show up as "disabled" but are enabled dynamically
```

Это информационное предупреждение. В исходной конфигурации библиотека `blink_cmp_fuzzy` была загружена, а `require("blink.cmp")` возвращал `true`.

```vim
:checkhealth blink.cmp
:lua print(require("blink.cmp") ~= nil)
```

Для фактической проверки набери в Python-файле `import pathlib`, затем `pathlib.` и посмотри на меню подсказок.

## 10. `Space → g → p` вставляет текст вместо Git-preview

В Normal mode одиночная `p` вставляет из буфера. Сочетание Gitsigns — **три последовательных нажатия** `Space`, `g`, `p`. В исходной системе привязка существовала:

```vim
:verbose nmap <Space>gp
```

Прямой вызов:

```vim
:Gitsigns preview_hunk
```

Gitsigns привязывает клавиши **локально к Git-буферу**. Открывай файл внутри Git-репозитория; `:Gitsigns preview_hunk` показывает изменения для текущего участка.

## 11. Что означает `Not Loaded` в `:Lazy`

Это штатно: Telescope, Gitsigns и зависимые плагины могут загружаться по запросу. `Not Loaded` не равнозначно ошибке. В исходном тесте lazy.nvim показывал **10 плагинов**, из которых **7 loaded и 3 not loaded** в пустом редакторе.

`lazy-lock.json` сохраняет ревизии плагинов. Для возврата к ним:

```vim
:Lazy restore
```

## 12. Скорость запуска

```bash
nvim --headless --startuptime /tmp/nvim-startup.log +qa
tail -n 5 /tmp/nvim-startup.log
```

В исходной проверке `NVIM STARTED` = **45.632 ms**. Это измерение одного запуска; результаты зависят от устройства, кэша и числа открываемых файлов.

## 13. Резервное копирование и восстановление

```bash
mkdir -p ~/backups
tar -czf ~/backups/nvim-config.tar.gz -C ~/.config nvim
```

Перед восстановлением всегда проверь содержимое:

```bash
tar -tzf ~/backups/nvim-config.tar.gz | head -n 20
```

Для восстановления на чистую систему:

```bash
mkdir -p ~/.config
tar -xzf ~/backups/nvim-config.tar.gz -C ~/.config
```

Если существующая конфигурация уже есть, сначала переименуй её или сделай копию: распаковка может перезаписать файлы.

## 14. Вопросы безопасности

- Не запускать чужие установочные скрипты с `curl | sh` без проверки.
- Не подключать Debian testing/unstable в стабильную систему только ради Neovim.
- Перед распаковкой релизов проверять происхождение и SHA-256 по официальному источнику.
- Не коммитить реальные `.venv`, ключи, токены, `.env`, персональные файлы.
- Делать изменения плагинов контролируемо и отслеживать `lazy-lock.json` в Git.
