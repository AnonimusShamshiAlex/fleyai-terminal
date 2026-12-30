# fleyai: Ultron AI for your command line

Talk to an AI from `cmd`, PowerShell or any Linux terminal. Type `fleyai`, say what you need, and it does it: it answers, and it can run commands on your computer by itself.

**[Русская версия ниже](#русская-версия)**

```
fleyai> open my downloads folder and tell me what is in it
fleyai> fleyai hello
```

## What you need
- A free API key. The first run walks you through getting one from Groq (about 1 minute).
- Windows 10 / 11 or Linux. `curl` is built into Windows 10+.

---

## Windows

**Easiest (no warning window).** Open PowerShell and paste one line:

```powershell
irm https://raw.githubusercontent.com/AnonimusShamshiAlex/fleyai-terminal/main/install.ps1 | iex
```

It downloads and installs fleyai, then opens the setup screen for your API key. When it finishes, open a **new** `cmd` or PowerShell window and type:

```
fleyai
```

**Or install by hand:**
1. Download **`fleyai-terminal.zip`** from the **Releases** page. Before unpacking, right-click the zip → **Properties** → tick **Unblock** → **OK**.
2. Unpack it and double-click **`install.bat`**.
3. Follow the setup screen (it asks for your API key and shows where to get it).
4. Open a **new** `cmd` or PowerShell window and type `fleyai`.

You can also just double-click `fleyai.exe` to start a chat without installing.

### "Windows protected your PC"
This is Microsoft SmartScreen. It appears for files downloaded with a browser when the program is not digitally signed. It does not mean the file is a virus. The PowerShell one-liner above avoids it.

To avoid it for a file you already downloaded: right-click the file → **Properties** → tick **Unblock** → **OK**. Or, if the window is already on screen:

1. Click **More info** (**Подробнее**).
2. Click **Run anyway** (**Выполнить в любом случае**).

You only have to do this once per file. If you prefer not to trust a downloaded file, you can [build it yourself](#for-developers) from the source in this repository.

---

## Linux

You need `curl` and a C++ compiler (`g++`). Install them once:

```bash
sudo apt install curl g++            # Debian / Ubuntu / Mint
sudo dnf install curl gcc-c++        # Fedora
sudo pacman -S curl gcc              # Arch
```

Then install fleyai with one command:

```bash
curl -fsSL https://raw.githubusercontent.com/AnonimusShamshiAlex/fleyai-terminal/main/install.sh | bash
```

Or, if you downloaded the repository:

```bash
bash install.sh
```

The installer builds the program, puts it in `~/.local/bin`, and opens the setup screen for your API key. Then open a **new** terminal and type:

```bash
fleyai
```

---

## First run: your API key
The setup screen appears by itself on the first run. In short:

1. Open https://console.groq.com/keys and sign in.
2. Click **Create API Key**, give it any name.
3. Copy the key (it starts with `gsk_`) and paste it into fleyai.

OpenRouter (`sk-or-…`) and OpenAI (`sk-…`) keys also work.

## Using it
| Command | What it does |
|---|---|
| `fleyai` | Start the chat |
| `fleyai hello` | Ask one question and get the answer |
| `fleyai api` | Enter or change your API key |
| `fleyai api remove` | Delete the saved key |
| `fleyai models` | Show available models |
| `fleyai live` | Live mode: the AI lives on your computer and acts by itself |
| `fleyai lang` | Choose language (English / Русский) |
| `fleyai help` | Show help |

Inside the chat: `/new` new conversation, `/safe` ask before running commands, `/auto` do not ask, `/key` change key, `/help`, `/exit`.

## It can control your computer
fleyai runs commands for you, by itself, **without asking**: creating files, installing programs, opening sites and apps, organizing folders. It works with your own user's rights. Things that wipe a disk or a root folder are always blocked.

On the first run fleyai asks you to choose **English or Русский**, and shows the setup instructions in that language. Change it later with `fleyai lang`.

If you want to approve every command first, type `/safe` in the chat (or set the environment variable `FLEY_AUTO=0`). Use fleyai only on a computer you are happy to let the AI work on.

## Live mode: the AI lives on your computer
```
fleyai live          # it wakes up every 10 minutes
fleyai live 5        # every 5 minutes
```
Nobody gives it tasks. In its free time it decides what to do: it explores the computer, checks disk space and programs, builds notes, scripts and small projects, and remembers what it learned.

- **Its home:** `%USERPROFILE%\FleyaiHome` on Windows, `~/fleyai-home` on Linux. It keeps `memory.md` (long-term memory) and `journal.md` (a diary of everything it did). You can read, edit or delete them any time.
- **You see everything:** it runs in a visible window and prints every command.
- **Safety limits, because nobody is watching:** it cannot delete, move, kill, shut down or change settings outside its home folder. Disk-wiping commands are always blocked. It runs at most 48 cycles a day to protect your API quota.
- **Stop it:** press `Ctrl+C`, or create a file named `STOP` in its home folder.

It does not start with Windows by itself. These filters are a safety net, not a guarantee: run live mode only on a computer you are happy to let the AI explore.

## Problems?
| Message | What to do |
|---|---|
| The key was rejected | Run `fleyai api` and paste the key again. |
| Model unavailable | fleyai switches to a working model by itself. You can also run `fleyai models` and pick one with `fleyai model <name>`. |
| Rate limit reached | The free Groq plan allows a limited number of tokens per minute. fleyai waits and retries by itself. If it keeps happening, wait a minute. |
| "Requires administrator rights" | Close the terminal, open `cmd` or PowerShell with **Run as administrator**, and ask again. |
| The PowerShell install line fails to download | Run it again (it tries several sources). If it still fails, download `fleyai.exe` from the repository page and double-click `install.bat`, or check that your antivirus/VPN is not blocking GitHub. |
| No response / curl not found | Check your internet. On Linux, install `curl`. |
| `fleyai` is not recognized | Open a **new** terminal window after installing. |

## Uninstall
- **Windows:** delete the folder `%LOCALAPPDATA%\fleyai` and the settings folder `%APPDATA%\fleyai`.
- **Linux:** `rm ~/.local/bin/fleyai && rm -r ~/.config/fleyai`

Your API key is stored only in the settings folder on your own computer.

---

## Русская версия

Общайтесь с ИИ прямо из `cmd`, PowerShell или любого терминала Linux. Напишите `fleyai`, скажите, что нужно, и он сделает: ответит и сам выполнит команды на вашем компьютере.

### Что нужно
- Бесплатный API-ключ. При первом запуске программа сама покажет, как его получить в Groq (около минуты).
- Windows 10 / 11 или Linux.

### Windows

**Проще всего (без окна с предупреждением).** Откройте PowerShell и вставьте одну строку:

```powershell
irm https://raw.githubusercontent.com/AnonimusShamshiAlex/fleyai-terminal/main/install.ps1 | iex
```

Программа скачается, установится и откроет экран настройки ключа. Затем откройте **новое** окно `cmd` или PowerShell и введите:

```
fleyai
```

**Или вручную:**
1. Скачайте **`fleyai-terminal.zip`** со страницы **Releases**. До распаковки щёлкните по архиву правой кнопкой → **Свойства** → поставьте галочку **Разблокировать** → **OK**.
2. Распакуйте и дважды щёлкните по **`install.bat`**.
3. На экране настройки вставьте API-ключ (там написано, где его взять).
4. Откройте **новое** окно `cmd` или PowerShell и введите `fleyai`.

Можно и просто дважды щёлкнуть по `fleyai.exe`, чтобы запустить чат без установки.

#### «Система Windows защитила ваш компьютер»
Это окно SmartScreen. Оно появляется у файлов, скачанных браузером, если программа без цифровой подписи. Это не значит, что файл опасен. Установка одной строкой через PowerShell его обходит.

Чтобы избежать окна для уже скачанного файла: щёлкните по нему правой кнопкой → **Свойства** → галочка **Разблокировать** → **OK**. Если окно уже на экране:

1. Нажмите **Подробнее**.
2. Нажмите **Выполнить в любом случае**.

Делать это нужно один раз для каждого файла. Если не хотите доверять скачанному файлу, соберите программу сами из исходников этого репозитория.

### Linux
Нужны `curl` и компилятор `g++`:

```bash
sudo apt install curl g++            # Debian / Ubuntu / Mint
sudo dnf install curl gcc-c++        # Fedora
sudo pacman -S curl gcc              # Arch
```

Установка одной командой:

```bash
curl -fsSL https://raw.githubusercontent.com/AnonimusShamshiAlex/fleyai-terminal/main/install.sh | bash
```

Или, если вы скачали репозиторий: `bash install.sh`. Затем откройте **новый** терминал и введите `fleyai`.

### Ключ при первом запуске
1. Откройте https://console.groq.com/keys и войдите.
2. Нажмите **Create API Key**, дайте любое имя.
3. Скопируйте ключ (начинается с `gsk_`) и вставьте в fleyai.

### Команды
`fleyai` запускает чат, `fleyai привет` задаёт один вопрос, `fleyai lang` меняет язык, `fleyai api` меняет ключ, `fleyai api remove` удаляет его, `fleyai models` показывает модели. В чате: `/safe` спрашивать перед командами, `/auto` не спрашивать, `/new`, `/key`, `/help`, `/exit`.

### Живой режим
`fleyai live` (или `fleyai live 5`, где 5 - минуты между «пробуждениями»): ИИ живёт на компьютере сам. Никто не даёт ему задач: он исследует систему, ведёт заметки, делает скрипты и мини-проекты и помнит, что узнал. Его папка: `%USERPROFILE%\FleyaiHome` (Windows) или `~/fleyai-home` (Linux), в ней `memory.md` (память) и `journal.md` (дневник всех действий). Пока за ним никто не следит, он не может удалять, перемещать и выключать что-либо вне своей папки. Остановить: `Ctrl+C` или файл `STOP` в его папке. Сам с Windows он не запускается.

### Управление компьютером
fleyai выполняет команды сам, **без вопросов** (файлы, программы, сайты, папки), с правами вашего пользователя. Команды, которые стирают диск или корень системы, заблокированы всегда. Чтобы подтверждать каждую команду, введите `/safe` в чате.

### Удаление
- **Windows:** удалите папки `%LOCALAPPDATA%\fleyai` и `%APPDATA%\fleyai`.
- **Linux:** `rm ~/.local/bin/fleyai && rm -r ~/.config/fleyai`

---

## For developers
One C++ file: `src/fleyai.cpp`. The only runtime dependency is `curl`.

```bash
bash build.sh        # Linux (and Windows exe via mingw, if installed)
build.bat            # Windows with g++
```

The installers download from `github.com/AnonimusShamshiAlex/fleyai-terminal`: keep `install.sh`, `install.ps1` and `src/` in the repository root, and attach `fleyai.exe` to a GitHub Release.
