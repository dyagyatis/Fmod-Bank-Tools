# Fmod Bank Tools (Windows & Linux)

**Language:** [English](#english) | [Русский](#русский)

---

## English

A cross-platform tool for extracting and rebuilding FMOD Studio `.bank` audio archives, built with **Qt 6** and **FMOD Engine 2.02.36** for **Windows** and **Linux**.

### Download (Releases)
Pre-built archives are available on the **[Releases](https://github.com/dyagyatis/Fmod-Bank-Tools/releases)** page:
* **Windows (x64):** [Fmod-Bank-Tools-Windows-x64.zip](https://github.com/dyagyatis/Fmod-Bank-Tools/releases/latest/download/Fmod-Bank-Tools-Windows-x64.zip)
* **Linux (x64):** [Fmod-Bank-Tools-Linux-x64.tar.gz](https://github.com/dyagyatis/Fmod-Bank-Tools/releases/latest/download/Fmod-Bank-Tools-Linux-x64.tar.gz)

### Running on Linux
Extract the archive and launch the binary (keep the `lib/` folder next to the executable):
```bash
tar -xzf Fmod-Bank-Tools-Linux-x64.tar.gz
chmod +x Fmod_Bank_Tools
./Fmod_Bank_Tools
```

### How to Use
1. **Extract:** Put target `.bank` files into the `bank` folder (skip `Master.bank` and `Master.strings.bank`), then click **Extract**. Extracted `.wav` files and track lists appear in `wav/<BankName>/`.
2. **Rebuild:** Replace `.wav` files in `wav/<BankName>/` with audio matching the exact format, sample rate, bitrate, and channels (**duration must be equal or shorter**). Click **Rebuild** to generate the new `.bank` inside `build`.
3. **Encrypted Banks:** Place a `.txt` file with only the key inside `bank` (`<BankName>.txt` for one archive or `password.txt` for all).

### Build from Source
Requires **Qt 6** (`qmake6`) and a C++17 compiler:
```bash
git clone https://github.com/dyagyatis/Fmod-Bank-Tools.git
cd Fmod-Bank-Tools
qmake6 Fmod_Bank_Tools.pro
make -j$(nproc)
```

---

## Русский

Кроссплатформенная утилита для распаковки и обратной сборки звуковых архивов `.bank` (FMOD Studio), собранная на **Qt 6** и **FMOD Engine 2.02.36** для **Windows** и **Linux**.

### Скачать (Releases)
Готовые архивы доступны на странице **[Releases](https://github.com/dyagyatis/Fmod-Bank-Tools/releases)**:
* **Windows (x64):** [Fmod-Bank-Tools-Windows-x64.zip](https://github.com/dyagyatis/Fmod-Bank-Tools/releases/latest/download/Fmod-Bank-Tools-Windows-x64.zip)
* **Linux (x64):** [Fmod-Bank-Tools-Linux-x64.tar.gz](https://github.com/dyagyatis/Fmod-Bank-Tools/releases/latest/download/Fmod-Bank-Tools-Linux-x64.tar.gz)

### Запуск на Linux
Распакуйте архив и запустите программу (папка `lib/` должна лежать рядом с бинарником):
```bash
tar -xzf Fmod-Bank-Tools-Linux-x64.tar.gz
chmod +x Fmod_Bank_Tools
./Fmod_Bank_Tools
```

### Как пользоваться
1. **Распаковка (Extract):** Положите нужные `.bank`-файлы в папку `bank` (без `Master.bank` и `Master.strings.bank`) и нажмите **Extract**. Файлы `.wav` и список треков появятся в `wav/<Имя_банка>/`.
2. **Обратная сборка (Rebuild):** Замените `.wav` в `wav/<Имя_банка>/` на свои файлы с теми же параметрами звука (**длительность должна быть равна или меньше** оригинала). Нажмите **Rebuild** — готовый архив появится в папке `build`.
3. **Шифрование:** Создайте в папке `bank` текстовый файл с ключом (`<Имя_банка>.txt` для конкретного файла или `password.txt` для всех сразу).

### Сборка из исходников
Потребуются **Qt 6** (`qmake6`) и компилятор C++17:
```bash
git clone https://github.com/dyagyatis/Fmod-Bank-Tools.git
cd Fmod-Bank-Tools
qmake6 Fmod_Bank_Tools.pro
make -j$(nproc)
```
