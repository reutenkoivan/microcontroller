# База знань про розробку для мікроконтролерів

Україномовний тематичний довідник про мікроконтролери та розробку вбудованих систем.

## Інструкції з налаштування розробки прошивок

- [Спільний процес розробки й випуску прошивок](instructions/firmware-development.md)
- [Налаштування за платформами](instructions/README.md)

## Зміст

### [1. Апаратні платформи](wiki/1-hardware-platforms.md)

<details>
<summary>Платформи й критерії вибору</summary>

- [1.1. Порівняння платформ](wiki/1-hardware-platforms.md#11-порівняння-платформ)
- [1.2. ESP32](wiki/1-hardware-platforms.md#12-esp32)
- [1.3. STM32](wiki/1-hardware-platforms.md#13-stm32)
- [1.4. Raspberry Pi RP2040 та RP2350](wiki/1-hardware-platforms.md#14-raspberry-pi-rp2040-та-rp2350)
- [1.5. Nordic nRF](wiki/1-hardware-platforms.md#15-nordic-nrf)
- [1.6. AVR / ATmega](wiki/1-hardware-platforms.md#16-avr--atmega)
- [1.7. PIC / dsPIC](wiki/1-hardware-platforms.md#17-pic--dspic)
- [1.8. NXP MCX / i.MX RT](wiki/1-hardware-platforms.md#18-nxp-mcx--imx-rt)
- [1.9. TI MSP430 / SimpleLink](wiki/1-hardware-platforms.md#19-ti-msp430--simplelink)
- [1.10. WCH CH32](wiki/1-hardware-platforms.md#110-wch-ch32)
- [1.11. Спільне оснащення для роботи з платою](wiki/1-hardware-platforms.md#111-спільне-оснащення-для-роботи-з-платою)
- [1.12. Перевірка перед вибором](wiki/1-hardware-platforms.md#112-перевірка-перед-вибором)
- [1.13. Межі для розробника](wiki/1-hardware-platforms.md#113-межі-для-розробника)

</details>

### [2. RTOS для мікроконтролерів](wiki/2-rtos.md)

<details>
<summary>Моделі виконання та вибір RTOS</summary>

- [2.1. Вибір між основним циклом, Embassy та RTOS](wiki/2-rtos.md#21-вибір-між-основним-циклом-embassy-та-rtos)
- [2.2. Види вимог реального часу](wiki/2-rtos.md#22-види-вимог-реального-часу)
- [2.3. Вибір RTOS](wiki/2-rtos.md#23-вибір-rtos)
- [2.4. Межі для розробника](wiki/2-rtos.md#24-межі-для-розробника)
- [2.5. Перевірка рішення](wiki/2-rtos.md#25-перевірка-рішення)

</details>

### [3. Rust для мікроконтролерів](wiki/development/rust/3-rust.md)

<details>
<summary>Теми розробки на Rust</summary>

- [3.1. Системний дизайн прошивки та середовище розробки](wiki/development/rust/3.1-development-environment.md#31-системний-дизайн-прошивки-та-середовище-розробки)
  - [3.1.1. Вимоги й обмеження пристрою](wiki/development/rust/3.1-development-environment.md#311-вимоги-й-обмеження-пристрою)
  - [3.1.2. Цільова платформа](wiki/development/rust/3.1-development-environment.md#312-цільова-платформа)
  - [3.1.3. Вибір стека прошивки](wiki/development/rust/3.1-development-environment.md#313-вибір-стека-прошивки)
  - [3.1.4. Межі для розробника](wiki/development/rust/3.1-development-environment.md#314-межі-для-розробника)
  - [3.1.5. Відтворюване середовище розробки](wiki/development/rust/3.1-development-environment.md#315-відтворюване-середовище-розробки)
  - [3.1.6. Перевірка й фіксація рішення](wiki/development/rust/3.1-development-environment.md#316-перевірка-й-фіксація-рішення)
- [3.2. Середовище виконання та `no_std`](wiki/development/rust/3.2-runtime-no-std.md#32-середовище-виконання-та-no_std)
  - [3.2.1. Вибір між `no_std` і `std`](wiki/development/rust/3.2-runtime-no-std.md#321-вибір-між-no_std-і-std)
  - [3.2.2. Межі для розробника](wiki/development/rust/3.2-runtime-no-std.md#322-межі-для-розробника)
  - [3.2.3. Перевірка рішення](wiki/development/rust/3.2-runtime-no-std.md#323-перевірка-рішення)
- [3.3. Доступ до периферії та `embedded-hal`](wiki/development/rust/3.3-peripherals-embedded-hal.md#33-доступ-до-периферії-та-embedded-hal)
  - [3.3.1. Вибір між PAC, HAL і BSP](wiki/development/rust/3.3-peripherals-embedded-hal.md#331-вибір-між-pac-hal-і-bsp)
  - [3.3.2. Де використовувати `embedded-hal`](wiki/development/rust/3.3-peripherals-embedded-hal.md#332-де-використовувати-embedded-hal)
  - [3.3.3. Межі для розробника](wiki/development/rust/3.3-peripherals-embedded-hal.md#333-межі-для-розробника)
  - [3.3.4. Перевірка рішення](wiki/development/rust/3.3-peripherals-embedded-hal.md#334-перевірка-рішення)
- [3.4. Переривання, асинхронність та Embassy](wiki/development/rust/3.4-interrupts-async-embassy.md#34-переривання-асинхронність-та-embassy)
  - [3.4.1. Вибір моделі виконання](wiki/development/rust/3.4-interrupts-async-embassy.md#341-вибір-моделі-виконання)
  - [3.4.2. Розподіл роботи між перериваннями й задачами](wiki/development/rust/3.4-interrupts-async-embassy.md#342-розподіл-роботи-між-перериваннями-й-задачами)
  - [3.4.3. Межі для розробника](wiki/development/rust/3.4-interrupts-async-embassy.md#343-межі-для-розробника)
  - [3.4.4. Перевірка рішення](wiki/development/rust/3.4-interrupts-async-embassy.md#344-перевірка-рішення)
- [3.5. Підтримка ESP32, STM32, Raspberry Pi Pico та Nordic nRF](wiki/development/rust/3.5-platform-support.md#35-підтримка-esp32-stm32-raspberry-pi-pico-та-nordic-nrf)
  - [3.5.1. Коли обирати кожну платформу](wiki/development/rust/3.5-platform-support.md#351-коли-обирати-кожну-платформу)
  - [3.5.2. Перевірка перед вибором](wiki/development/rust/3.5-platform-support.md#352-перевірка-перед-вибором)
  - [3.5.3. Межі для розробника](wiki/development/rust/3.5-platform-support.md#353-межі-для-розробника)
- [3.6. Збірка, прошивання й налагодження](wiki/development/rust/3.6-build-flash-debug.md#36-збірка-прошивання-й-налагодження)
  - [3.6.1. Вибір інструментів](wiki/development/rust/3.6-build-flash-debug.md#361-вибір-інструментів)
  - [3.6.2. Відтворювана збірка й прошивання](wiki/development/rust/3.6-build-flash-debug.md#362-відтворювана-збірка-й-прошивання)
  - [3.6.3. Локалізація збою](wiki/development/rust/3.6-build-flash-debug.md#363-локалізація-збою)
  - [3.6.4. Межі для розробника](wiki/development/rust/3.6-build-flash-debug.md#364-межі-для-розробника)
- [3.7. Написання коду прошивки](wiki/development/rust/3.7-firmware-code.md#37-написання-коду-прошивки)
  - [3.7.1. Відповідальність і контракт модуля](wiki/development/rust/3.7-firmware-code.md#371-відповідальність-і-контракт-модуля)
  - [3.7.2. Типи, стан і пам’ять](wiki/development/rust/3.7-firmware-code.md#372-типи-стан-і-память)
  - [3.7.3. Помилки й побічні ефекти](wiki/development/rust/3.7-firmware-code.md#373-помилки-й-побічні-ефекти)
  - [3.7.4. Перевірки й межі на рев’ю](wiki/development/rust/3.7-firmware-code.md#374-перевірки-й-межі-на-ревю)
- [3.8. Структура репозиторію прошивки](wiki/development/rust/3.8-firmware-repository-structure.md#38-структура-репозиторію-прошивки)
  - [3.8.1. Одна прошивка для однієї плати](wiki/development/rust/3.8-firmware-repository-structure.md#381-одна-прошивка-для-однієї-плати)
  - [3.8.2. Коли виділяти модуль або крейт](wiki/development/rust/3.8-firmware-repository-structure.md#382-коли-виділяти-модуль-або-крейт)
  - [3.8.3. Репозиторій із кількома пакетами](wiki/development/rust/3.8-firmware-repository-structure.md#383-репозиторій-із-кількома-пакетами)
  - [3.8.4. Очікувані зміни та перевірки](wiki/development/rust/3.8-firmware-repository-structure.md#384-очікувані-зміни-та-перевірки)
  - [3.8.5. Структура прошивки на Rust і C](wiki/development/rust/3.8-firmware-repository-structure.md#385-структура-прошивки-на-rust-і-c)

</details>

### [4. C для мікроконтролерів](wiki/development/c/4-c.md)

<details>
<summary>Теми розробки на C</summary>

- [4.1. Системний дизайн прошивки та середовище розробки](wiki/development/c/4.1-development-environment.md#41-системний-дизайн-прошивки-та-середовище-розробки)
  - [4.1.1. Вимоги й обмеження пристрою](wiki/development/c/4.1-development-environment.md#411-вимоги-й-обмеження-пристрою)
  - [4.1.2. Цільова платформа](wiki/development/c/4.1-development-environment.md#412-цільова-платформа)
  - [4.1.3. Вибір стека прошивки](wiki/development/c/4.1-development-environment.md#413-вибір-стека-прошивки)
  - [4.1.4. Межі для розробника](wiki/development/c/4.1-development-environment.md#414-межі-для-розробника)
  - [4.1.5. Відтворюване середовище розробки](wiki/development/c/4.1-development-environment.md#415-відтворюване-середовище-розробки)
  - [4.1.6. Перевірка й фіксація рішення](wiki/development/c/4.1-development-environment.md#416-перевірка-й-фіксація-рішення)
- [4.2. Середовище виконання та freestanding C](wiki/development/c/4.2-runtime-freestanding.md#42-середовище-виконання-та-freestanding-c)
  - [4.2.1. Freestanding, hosted і бібліотека C](wiki/development/c/4.2-runtime-freestanding.md#421-freestanding-hosted-і-бібліотека-c)
  - [4.2.2. Запуск і карта пам’яті](wiki/development/c/4.2-runtime-freestanding.md#422-запуск-і-карта-памяті)
  - [4.2.3. Перевірка рішення](wiki/development/c/4.2-runtime-freestanding.md#423-перевірка-рішення)
- [4.3. Доступ до периферії та HAL](wiki/development/c/4.3-peripherals-hal.md#43-доступ-до-периферії-та-hal)
  - [4.3.1. Вибір між регістрами, HAL і BSP](wiki/development/c/4.3-peripherals-hal.md#431-вибір-між-регістрами-hal-і-bsp)
  - [4.3.2. Межа між драйвером і платформою](wiki/development/c/4.3-peripherals-hal.md#432-межа-між-драйвером-і-платформою)
  - [4.3.3. Межі для розробника](wiki/development/c/4.3-peripherals-hal.md#433-межі-для-розробника)
  - [4.3.4. Перевірка рішення](wiki/development/c/4.3-peripherals-hal.md#434-перевірка-рішення)
- [4.4. Переривання й модель виконання](wiki/development/c/4.4-interrupts-execution.md#44-переривання-й-модель-виконання)
  - [4.4.1. Вибір моделі виконання](wiki/development/c/4.4-interrupts-execution.md#441-вибір-моделі-виконання)
  - [4.4.2. Розподіл роботи між перериваннями й задачами](wiki/development/c/4.4-interrupts-execution.md#442-розподіл-роботи-між-перериваннями-й-задачами)
  - [4.4.3. Межі для розробника](wiki/development/c/4.4-interrupts-execution.md#443-межі-для-розробника)
  - [4.4.4. Перевірка рішення](wiki/development/c/4.4-interrupts-execution.md#444-перевірка-рішення)
- [4.5. Підтримка ESP32, STM32, Raspberry Pi Pico та Nordic nRF](wiki/development/c/4.5-platform-support.md#45-підтримка-esp32-stm32-raspberry-pi-pico-та-nordic-nrf)
  - [4.5.1. Коли обирати кожну платформу](wiki/development/c/4.5-platform-support.md#451-коли-обирати-кожну-платформу)
  - [4.5.2. Перевірка перед вибором](wiki/development/c/4.5-platform-support.md#452-перевірка-перед-вибором)
  - [4.5.3. Межі для розробника](wiki/development/c/4.5-platform-support.md#453-межі-для-розробника)
- [4.6. Збірка, прошивання й налагодження](wiki/development/c/4.6-build-flash-debug.md#46-збірка-прошивання-й-налагодження)
  - [4.6.1. Вибір інструментів](wiki/development/c/4.6-build-flash-debug.md#461-вибір-інструментів)
  - [4.6.2. Відтворювана збірка й прошивання](wiki/development/c/4.6-build-flash-debug.md#462-відтворювана-збірка-й-прошивання)
  - [4.6.3. Локалізація збою](wiki/development/c/4.6-build-flash-debug.md#463-локалізація-збою)
  - [4.6.4. Межі для розробника](wiki/development/c/4.6-build-flash-debug.md#464-межі-для-розробника)
- [4.7. Написання коду прошивки](wiki/development/c/4.7-firmware-code.md#47-написання-коду-прошивки)
  - [4.7.1. Відповідальність і контракт модуля](wiki/development/c/4.7-firmware-code.md#471-відповідальність-і-контракт-модуля)
  - [4.7.2. Типи, стан і пам’ять](wiki/development/c/4.7-firmware-code.md#472-типи-стан-і-память)
  - [4.7.3. Помилки й побічні ефекти](wiki/development/c/4.7-firmware-code.md#473-помилки-й-побічні-ефекти)
  - [4.7.4. Перевірки й межі на рев’ю](wiki/development/c/4.7-firmware-code.md#474-перевірки-й-межі-на-ревю)
- [4.8. Структура репозиторію прошивки](wiki/development/c/4.8-firmware-repository-structure.md#48-структура-репозиторію-прошивки)
  - [4.8.1. Одна прошивка для однієї плати](wiki/development/c/4.8-firmware-repository-structure.md#481-одна-прошивка-для-однієї-плати)
  - [4.8.2. Коли виділяти модуль або бібліотеку](wiki/development/c/4.8-firmware-repository-structure.md#482-коли-виділяти-модуль-або-бібліотеку)
  - [4.8.3. Репозиторій із кількома цілями](wiki/development/c/4.8-firmware-repository-structure.md#483-репозиторій-із-кількома-цілями)
  - [4.8.4. Очікувані зміни та перевірки](wiki/development/c/4.8-firmware-repository-structure.md#484-очікувані-зміни-та-перевірки)
  - [4.8.5. Підключення Rust-модуля до C-прошивки](wiki/development/c/4.8-firmware-repository-structure.md#485-підключення-rust-модуля-до-c-прошивки)

</details>

## Структура репозиторію

- [`instructions/`](instructions/README.md) — практичні гайди з налаштування командної розробки й випуску прошивок для кожної апаратної платформи.
- [`wiki/`](wiki/) — статті й довідкові матеріали про мікроконтролери та вбудовану розробку.
- [`docs/`](docs/) — документація про структуру репозиторію, його правила та робочі процеси.
