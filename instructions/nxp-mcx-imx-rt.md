# NXP MCXN947 та i.MX RT1062

[До змісту](README.md)

## Вимоги й обмеження пристрою

Для MCXN947 визнач, чи потрібні обидва ядра, що вони обмінюють та коли запускається друге ядро. Для RT1062 задай обсяг буферів, тип зовнішньої NOR Flash і допустимий час холодного старту. Для обох цілей опиши відновлення після невдалого оновлення. [Архітектура MCX N](https://www.nxp.com/docs/en/data-sheet/MCXNP184M150F70.pdf), [i.MX RT1060 Datasheet](https://www.nxp.com/docs/en/nxp/data-sheets/IMXRT1060CEC.pdf)

## Цільова платформа

Для FRDM-MCXN947 почни з ядра `cm33_core0`, внутрішньої Flash та вбудованого MCU-Link. Для MIMXRT1060-EVKB на RT1062 використовуй FlexSPI NOR. [FRDM-MCXN947](https://www.nxp.com/document/guide/getting-started-with-frdm-mcxn947%3AGS-FRDM-MCXN947), [Апаратна довідка](../wiki/1-hardware-platforms.md#18-nxp-mcx--imx-rt)

### Підключення MIMXRT1060-EVKB

Перед увімкненням встанови перемикачі SW4 у положення `1 OFF, 2 OFF, 3 ON, 4 OFF` для завантаження з QSPI NOR. Для запису й налагодження під’єднай USB до J1 і використовуй вбудований OpenSDA на LPC4322 з прошивкою CMSIS-DAP. [Посібник NXP, таблиця 10](https://mm.digikey.com/Volume0/opasdata/d220001/medias/docus/5783/MIMXRT1060-EVKB.pdf#page=15), [Порт OpenSDA, розділ 2.19.1](https://mm.digikey.com/Volume0/opasdata/d220001/medias/docus/5783/MIMXRT1060-EVKB.pdf#page=26)

## Вибір стека прошивки

**MCUXpresso SDK** підходить, коли потрібно узгодити драйвери, плати, багатоядерний запуск або конфігурацію XIP. **Bare metal** має сенс для вузької функції з власним startup, якщо команда може перевірити образ і конкретний Boot ROM сценарій. [Розробка через MCUXpresso CLI](https://mcuxpresso.nxp.com/mcuxsdk/latest/gsd/cli.html), [Формат образу RT1060](https://mcuxpresso.nxp.com/mcuxsdk/25.06.00/html/middleware/mcu_bootloader/docs/iMXRT1060_Manufacturing_User_Guide/topics/imx_rt_bootable_image.html)

## Межі для розробника

Власник конфігурації плати визначає розміщення образів, час запуску ядер і налаштування Flash. Розробник змінює обробку даних через наявний інтерфейс. Зміни linker script, заголовка завантаження або спільної пам’яті видно в рев’ю і порівнянні карт секцій, а працездатність підтверджує холодний старт.

## Відтворюване середовище розробки

### Інструменти й workspace MCUXpresso

Для Ubuntu 22.04 x86-64 встанови Git, `python3-venv`, `ca-certificates`, Arm GNU Toolchain `14.2.Rel1` (`arm-none-eabi`) та LinkServer `26.09`. Додай каталог із `LinkServer` до `PATH` і виконай `export ARMGCC_DIR="/абсолютний/шлях/до/arm-gnu-toolchain"`, підставивши каталог установленого компілятора, у якому є `bin`. Отримай workspace MCUXpresso SDK `25.12.00`. [Встановлення інструментів SDK](https://mcuxpresso.nxp.com/mcuxsdk/25.12.00/html/gsd/installation.html), [LinkServer 26.09](https://mcuxpresso.nxp.com/linkserver/26.09/), [Маніфест v25.12.00](https://github.com/nxp-mcuxpresso/mcuxsdk-manifests/blob/v25.12.00/west.yml)

```bash
python3 -m venv .mcux-tools &&
source .mcux-tools/bin/activate &&
python -m pip install west==1.5.0 &&
west init -m https://github.com/nxp-mcuxpresso/mcuxsdk-manifests.git --mr v25.12.00 mcux-workspace &&
cd mcux-workspace &&
west update &&
cd mcuxsdk
```

Команди лишають активним `.mcux-tools`. У новому сеансі Bash активуй це середовище, повтори `export ARMGCC_DIR` із тим самим шляхом і перевір, що `LinkServer` є в `PATH`.

### Сетап через MCUXpresso SDK

**C із MCUXpresso SDK.**

1. Після [підготовки workspace](#інструменти-й-workspace-mcuxpresso) встанови curl та unzip. У `mcux-workspace/mcuxsdk` встанови CMake `3.31.6`, Ninja `1.12.1` і Python-залежності з checkout SDK. [CMake 3.31.6](https://pypi.org/project/cmake/3.31.6/), [Ninja 1.12.1](https://github.com/ninja-build/ninja/releases/tag/v1.12.1), [Python-залежності MCUXpresso SDK](https://github.com/nxp-mcuxpresso/mcuxsdk-core/blob/4e24c99227fc2b6995ada9ea2ebcbfd4857b9f6c/scripts/requirements-base.txt)

   ```bash
   python -m pip install cmake==3.31.6 &&
   curl -fsSLo "$VIRTUAL_ENV/ninja-linux.zip" \
     https://github.com/ninja-build/ninja/releases/download/v1.12.1/ninja-linux.zip &&
   printf '%s  %s\n' 6f98805688d19672bd699fbbfa2c2cf0fc054ac3df1f0e6a47664d963d530255 \
     "$VIRTUAL_ENV/ninja-linux.zip" | sha256sum -c &&
   unzip -o "$VIRTUAL_ENV/ninja-linux.zip" -d "$VIRTUAL_ENV/bin" &&
   test "$(ninja --version)" = 1.12.1 &&
   python -m pip install -r scripts/requirements-base.txt &&
   python -m pip check
   ```

2. Із `mcux-workspace/mcuxsdk` виконай `west list_project -p examples/demo_apps/hello_world`, потім вибери один із двох блоків нижче. На EVKB [підготуй плату до завантаження з QSPI](#підключення-mimxrt1060-evkb). У конфігурації `flexspi_nor_sdram_debug` секція `.text` міститься у FlexSPI NOR, а `.data` під час виконання — у SDRAM. `-p always` перебудовує типовий каталог збірки, тому в CI використовуй незалежні робочі каталоги для двох плат. [MCUXpresso CLI 25.12.00](https://mcuxpresso.nxp.com/mcuxsdk/25.12.00/html/gsd/cli.html), [Конфігурації `hello_world` з SDK 25.12.00](https://github.com/nxp-mcuxpresso/mcuxsdk-examples/blob/8bbe2c59cf419ea0222fd5309756a07483267c80/demo_apps/hello_world/example.yml), [Linker script FlexSPI NOR і SDRAM](https://github.com/nxp-mcuxpresso/mcux-devices-rt/blob/29b3e73812f8f2a194e7d4a7a370f645a0cd5484/RT1060/MIMXRT1062/gcc/MIMXRT1062xxxxx_flexspi_nor_sdram.ld)

   ```sh
   # Лише для FRDM-MCXN947
   west build -b frdmmcxn947 examples/demo_apps/hello_world --toolchain armgcc --config debug -Dcore_id=cm33_core0 -p always &&
   west flash -r linkserver
   ```

   ```sh
   # Лише для MIMXRT1060-EVKB
   west build -b evkbmimxrt1060 examples/demo_apps/hello_world --toolchain armgcc --config flexspi_nor_sdram_debug -p always &&
   west flash -r linkserver
   ```

3. Під’єднуй лише плату, для якої запускаєш блок. Після запису відкрий послідовний порт вбудованого програматора в моніторі з параметрами `115200` бод, `8N1`, без керування потоком. З відкритим монітором натисни кнопку Reset цільової плати й звір повідомлення `hello world.`, яке застосунок виводить один раз після запуску. Якщо повідомлення немає, звір вибраний послідовний порт і параметри монітора. Для налагодження запусти `west debug -r linkserver`. Для власного застосунку зафіксуй linker configuration, вхідні файли Config Tools за їх наявності та boot-конфігурацію. Для MCXN947 з кількома ядрами вкажи, яке ядро запускає інше і які образи потрібні для стенда. [Налагодження NXP](https://mcuxpresso.nxp.com/mcuxsdk/latest/gsd/cli.html#flashing-and-debugging), [Приклад EVKB з SDK 25.12.00](https://github.com/nxp-mcuxpresso/mcuxsdk-examples/blob/8bbe2c59cf419ea0222fd5309756a07483267c80/_boards/evkbmimxrt1060/demo_apps/hello_world/example_board_readme.md), [Вивід прикладу Hello World](https://github.com/nxp-mcuxpresso/mcuxsdk-examples/blob/8bbe2c59cf419ea0222fd5309756a07483267c80/demo_apps/hello_world/hello_world.c#L35-L46)

### Сетап без фреймворку

**C bare metal для FRDM-MCXN947 та MIMXRT1060-EVKB.**

1. [Підготуй Arm GNU Toolchain 14.2.Rel1 і workspace MCUXpresso SDK 25.12.00](#інструменти-й-workspace-mcuxpresso). Додай компілятор до `PATH` через `export PATH="$ARMGCC_DIR/bin:$PATH"` і звір версію через `arm-none-eabi-gcc --version`. У своєму каталозі створи `main.c` з тестом запуску нижче. Обидва мінімальні образи використовують внутрішню RAM та тактування після Boot ROM і reset. Вони пропускають `SystemInit`, а startup очищає `.bss` і передає керування `main`. Для продукту перевір вимоги до `SystemInit` і захисту окремо.

   ```c
   volatile unsigned int startup_marker;

   int main(void)
   {
       startup_marker = 0x4E585031u;
       for (;;) {}
   }
   ```

#### C bare metal на FRDM-MCXN947

Підготуй [інструменти й тестовий `main.c`](#сетап-без-фреймворку). Задай `MCX_DEVICE` як шлях до `devices/MCX/MCXN/MCXN947` у checkout SDK. Для виділеної плати в режимі незахищеного старту з внутрішньої Flash перевір джерело завантаження за документацією CMPA. У карті образу вектори мають починатися за `0x00000000`. [Пристроєві файли MCXN947](https://github.com/nxp-mcuxpresso/mcux-devices-mcx/tree/143c345eaa07b259ab93b06243fc5b64ab09552b/MCXN/MCXN947/gcc), [Завантаження MCX N Series](https://mcuxpresso.nxp.com/secure/26.09/06_processor_specific_workflow.html)

```sh
arm-none-eabi-gcc -mcpu=cortex-m33 -mthumb -mfloat-abi=soft -Os -g -ffreestanding \
  -D__START=main -D__STARTUP_CLEAR_BSS -D__NO_SYSTEM_INIT -nostdlib \
  -T "${MCX_DEVICE:?}/gcc/MCXN947_cm33_core0_flash.ld" \
  -Wl,-Map=mcxn947-register.map -o mcxn947-register.elf \
  "$MCX_DEVICE/gcc/startup_MCXN947_cm33_core0.S" main.c
```

[Запис і діагностика](#запис-і-діагностика-c-bare-metal).

#### C bare metal на MIMXRT1060-EVKB

Підготуй [інструменти й тестовий `main.c`](#сетап-без-фреймворку). Для QSPI NOR на EVKB використовуй Flash Configuration Block цієї плати та пристроєвий заголовок, який формує Image Vector Table (IVT) і Boot Data. Задай `RT_SERIES` як шлях до `devices/RT/RT1060`, `RT_XIP` — до `devices/RT/RT1050/MIMXRT1052/xip`, `EVKB_XIP` — до `examples/_boards/evkbmimxrt1060/xip`, `SDK_COMMON` — до `drivers/common`, `CMSIS_CORE_INCLUDE` — до `CMSIS/Core/Include` в `arch/arm/CMSIS`. У карті перевір базу XIP-образу `0x60000000` та IVT за `0x60001000`. У цьому тесті використовується внутрішня RAM, тому Device Configuration Data для зовнішньої SDRAM не потрібні. [Linker script RT1062](https://github.com/nxp-mcuxpresso/mcux-devices-rt/blob/29b3e73812f8f2a194e7d4a7a370f645a0cd5484/RT1060/MIMXRT1062/gcc/MIMXRT1062xxxxx_flexspi_nor.ld), [FCB для EVKB](https://github.com/nxp-mcuxpresso/mcuxsdk-examples/blob/8bbe2c59cf419ea0222fd5309756a07483267c80/_boards/evkbmimxrt1060/xip/evkbmimxrt1060_flexspi_nor_config.c), [Заголовок XIP](https://mcuxpresso.nxp.com/mcuxsdk/25.12.00/html/boards/RT/evkbmimxrt1060/gettingStarted/topics/how_to_add_or_remove_boot_header_for_xip_targets.html)

```sh
RT_DEVICE="${RT_SERIES:?}/MIMXRT1062" &&
arm-none-eabi-gcc -mcpu=cortex-m7 -mthumb -mfloat-abi=soft -Os -g -ffreestanding \
  -D__START=main -D__STARTUP_CLEAR_BSS -D__NO_SYSTEM_INIT -DXIP_BOOT_HEADER_ENABLE=1 \
  -DCPU_MIMXRT1062DVL6B -DBOARD_FLASH_SIZE=0x800000U -nostdlib \
  -I"$RT_DEVICE" -I"$RT_DEVICE/drivers" -I"$RT_SERIES/periph" \
  -I"${SDK_COMMON:?}" -I"${CMSIS_CORE_INCLUDE:?}" \
  -T "$RT_DEVICE/gcc/MIMXRT1062xxxxx_flexspi_nor.ld" \
  -Wl,-Map=rt1062-register.map -o rt1062-register.elf \
  "$RT_DEVICE/gcc/startup_MIMXRT1062.S" "${RT_XIP:?}/fsl_flexspi_nor_boot.c" \
  "${EVKB_XIP:?}/evkbmimxrt1060_flexspi_nor_config.c" main.c
```

[Запис і діагностика](#запис-і-діагностика-c-bare-metal).

#### Запис і діагностика C bare metal

Установи LinkServer `26.09` на підтримуваному хості, наприклад Ubuntu 22.04 x86-64, і додай `LinkServer` до `PATH`. Для EVKB [підготуй QSPI та OpenSDA](#підключення-mimxrt1060-evkb). Після успішної збірки задай `FIRMWARE_ELF` як шлях до свіжого ELF вибраної плати. Під’єднай програматор і виконай `LinkServer probes`. Зі стовпця `Serial` візьми `PROBE_SN`. Виконай `LinkServer devices --filter :frdm-mcxn947` для FRDM-MCXN947 або `LinkServer devices --filter :evkb` для MIMXRT1060-EVKB. З точного рядка для своєї плати склади `DEVICE` у форматі `Device:Board`. Через `LinkServer device "$DEVICE" info` звір діапазон пам’яті образу та прив’язаний до нього Flash driver. Якщо програматора немає в списку, спочатку перевір USB-підключення. [LinkServer 26.09](https://mcuxpresso.nxp.com/linkserver/26.09/), [Пошук програматора й цілі в LinkServer](https://mcuxpresso.nxp.com/linkserver/26.09/Readme.html#commands), [LinkServer Flash drivers](https://mcuxpresso.nxp.com/linkserver/26.09/FlashDrivers.html)

```sh
LinkServer flash --probe "${PROBE_SN:?Вкажи серійний номер програматора}" \
  "${DEVICE:?Вкажи пристрій і плату з LinkServer}" load "${FIRMWARE_ELF:?Вкажи ELF поточної збірки}" &&
LinkServer flash --probe "$PROBE_SN" "$DEVICE" verify "$FIRMWARE_ELF"
```

Після успішної звірки вимкни й увімкни плату. У VS Code з розширенням MCUXpresso імпортуй той самий ELF через **Import MCUXpresso for VS Code Project → Executable** та вкажи встановлений Arm GNU Toolchain. У контекстному меню проєкту запусти **Attach**. У діалогах першого сеансу обери LinkServer, той самий пристрій і програматор, а для MCXN947 — ядро `cm33_core0`. Attach під’єднує налагоджувач без завантаження образу й reset. Призупини виконання, додай `startup_marker` до **Watch** і звір значення `0x4e585031` (`1314410545`). Якщо значення інше, спочатку звір плату, джерело завантаження та ELF. [Імпорт ELF](https://docs.mcuxpresso.nxp.com/mcux-vscode/26.09/Project-Management.html#import-a-project-based-on-an-existing-executable-file), [Режим Attach](https://docs.mcuxpresso.nxp.com/mcux-vscode/26.09/Debug-Common-Operations.html#attach-to-target), [Вибір пристрою й ядра](https://docs.mcuxpresso.nxp.com/mcux-vscode/26.09/Debug-Common-Operations.html#debug-without-repository-information)

## Перевірка й фіксація рішення

На FRDM із двома активними ядрами перевір порядок старту, спільну пам’ять і відновлення після reset. На EVKB з XIP перевір холодний запуск із конкретної зовнішньої Flash і відновлення через передбачений режим Boot ROM. На стенді можна використати LinkServer Runner для запуску й збору результатів тесту. [LinkServer Runner](https://mcuxpresso.nxp.com/linkserver/26.09/Runner.html), [Boot-конфігурація RT1060](https://mcuxpresso.nxp.com/secure/26.09/06_processor_specific_workflow.html)

Запиши вибір стека, активні ядра, джерело завантаження й версію образу, з яким підтверджено холодний запуск.
