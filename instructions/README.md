# Налаштування командної розробки прошивок

Почни зі [спільного процесу](firmware-development.md) й вибери процедуру для своєї плати та стека. У колонці Rust окремо позначено покрокову процедуру й огляд підтримки. Позначка «Гайда у вікі немає» стосується наявності покрокової процедури.

| Плата | SDK або фреймворк | C bare metal | Rust |
| --- | --- | --- | --- |
| ESP32-C3-DevKitM-1 | [C · ESP-IDF](esp32.md#c-на-esp32-c3-через-esp-idf) | [Гайд](esp32.md#c-bare-metal-на-esp32-c3) | [Пілот ESP32-C3](../wiki/development/rust/3.6-build-flash-debug.md#rust-на-esp32-c3-devkitm-1) |
| Waveshare ESP32-S3-Zero | [C · ESP-IDF](esp32.md#c-на-esp32-s3-через-esp-idf) | [Гайд](esp32.md#c-bare-metal-на-esp32-s3) | Гайда у вікі немає · [Огляд підтримки](../wiki/development/rust/3.5-platform-support.md#351-коли-обирати-кожну-платформу) |
| NUCLEO-G474RE | [C · STM32CubeG4](stm32.md#сетап-через-stm32cubeg4) | [Гайд](stm32.md#сетап-без-фреймворку) | Гайда у вікі немає · [Огляд підтримки](../wiki/development/rust/3.5-platform-support.md#351-коли-обирати-кожну-платформу) |
| Pico (RP2040) | [C · Pico SDK](raspberry-pi-rp2040-rp2350.md#сетап-через-pico-cc-sdk) | [Гайд](raspberry-pi-rp2040-rp2350.md#c-bare-metal-на-pico) | Гайда у вікі немає · [Огляд підтримки](../wiki/development/rust/3.5-platform-support.md#351-коли-обирати-кожну-платформу) |
| Pico 2 (RP2350) | [C · Pico SDK](raspberry-pi-rp2040-rp2350.md#сетап-через-pico-cc-sdk) | [Гайд для Arm](raspberry-pi-rp2040-rp2350.md#c-bare-metal-на-pico-2-arm) | Гайда у вікі немає · [Огляд підтримки](../wiki/development/rust/3.5-platform-support.md#351-коли-обирати-кожну-платформу) |
| nRF52840 DK | [C · nRF Connect SDK і Zephyr](nordic-nrf.md#сетап-через-nrf-connect-sdk-і-zephyr) | [Гайд](nordic-nrf.md#сетап-без-фреймворку) | Гайда у вікі немає · [Огляд підтримки](../wiki/development/rust/3.5-platform-support.md#351-коли-обирати-кожну-платформу) |
| Arduino Uno R3 (ATmega328P) | [Arduino C++](avr-atmega.md#сетап-через-arduino-avr-core) | [Гайд](avr-atmega.md#сетап-без-фреймворку) | Гайда у вікі немає |
| MPLAB Xpress DM164140 | [C · MCC і XC8](pic-dspic.md#сетап-через-mplab-code-configurator) | [Гайд](pic-dspic.md#сетап-без-фреймворку) | Гайда у вікі немає |
| Explorer 16/32 з MA330042 | [C · MCC і XC-DSC](pic-dspic.md#сетап-через-mplab-code-configurator) | [Гайд](pic-dspic.md#сетап-без-фреймворку) | Гайда у вікі немає |
| FRDM-MCXN947 | [C · MCUXpresso SDK](nxp-mcx-imx-rt.md#сетап-через-mcuxpresso-sdk) | [Гайд](nxp-mcx-imx-rt.md#c-bare-metal-на-frdm-mcxn947) | Гайда у вікі немає |
| MIMXRT1060-EVKB | [C · MCUXpresso SDK](nxp-mcx-imx-rt.md#сетап-через-mcuxpresso-sdk) | [Гайд](nxp-mcx-imx-rt.md#c-bare-metal-на-mimxrt1060-evkb) | Гайда у вікі немає |
| MSP-EXP430FR2433 | [C · MSP430 DriverLib](ti-msp430-simplelink.md#сетап-через-sdk-і-code-composer-studio) | [Гайд](ti-msp430-simplelink.md#сетап-без-фреймворку) | Гайда у вікі немає |
| LAUNCHXL-CC26X2R1 | [C · SimpleLink SDK](ti-msp430-simplelink.md#сетап-через-sdk-і-code-composer-studio) | [Гайд](ti-msp430-simplelink.md#сетап-без-фреймворку) | Гайда у вікі немає |
| CH32V003F4 EVT | [Arduino C++](wch-ch32.md#arduino-c-на-ch32v003-і-ch32v203) | [Гайд](wch-ch32.md#сетап-без-фреймворку) | Гайда у вікі немає |
| CH32V203C8 EVT | [Arduino C++](wch-ch32.md#arduino-c-на-ch32v003-і-ch32v203) | [Гайд](wch-ch32.md#сетап-без-фреймворку) | Гайда у вікі немає |
| CH32F203C8T6 EVT | [C · EVT](wch-ch32.md#c-через-evt-на-ch32f203) | [Гайд](wch-ch32.md#сетап-без-фреймворку) | Гайда у вікі немає |

Для власного виробу зафіксуй точний чип, ревізію плати, версії інструментів і характеристики, які має підтвердити стенд. Якщо платформа ще не визначена, порівняй ресурси плати й моделі виконання. [Апаратні платформи](../wiki/1-hardware-platforms.md#11-порівняння-платформ), [Моделі виконання](../wiki/2-rtos.md#21-вибір-моделі-виконання)
