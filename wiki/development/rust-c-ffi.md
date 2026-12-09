# Інтеграція Rust і C через FFI

[До змісту](../../README.md#зміст)

Міжмовний інтерфейс FFI потрібен, коли компоненти прошивки, написані різними мовами, мають викликати один одного в одному образі. Вибери схему за тим, хто керує фінальним компонуванням. [Вибір стека](choosing-firmware-stack.md), [Rustonomicon про FFI](https://doc.rust-lang.org/nomicon/ffi.html)

## Контракт FFI

Закріпи один адаптер на межі мов. Узгодь ABI, типи й розміщення спільних структур, розмір і час життя буфера, відповідального за звільнення, контекст зворотних викликів і спосіб передавання помилок. Умови виклику зафіксуй у заголовку та біля Rust-оголошень. [Rustonomicon про FFI](https://doc.rust-lang.org/nomicon/ffi.html), [Rust Reference про `repr(C)`](https://doc.rust-lang.org/reference/type-layout.html#the-c-representation)

Зміна поля телеметрії зазвичай зачіпає кодек і тести. Якщо diff також змінює заголовок FFI, `build.rs`, розміщення полів, зворотний виклик, звільнення пам’яті або додає `unsafe` у прикладному модулі, з’ясуй, яка вимога змінила межу й яку перевірку слід повторити на цілі.

Для кожного релізного образу визнач одну штатну команду збірки, хто забезпечує запуск і карту пам’яті та хто компонує фінальний образ. Ці ролі можуть належати різним частинам стека. Наприклад, Cargo може запускати збірку ESP-IDF, а системний запуск забезпечує SDK. [Rust для ESP-IDF](https://github.com/esp-rs/esp-idf), [Запуск ESP-IDF на ESP32-C3](https://docs.espressif.com/projects/esp-idf/en/stable/esp32c3/api-guides/startup.html)

## Cargo керує збіркою Rust-прошивки

У цьому прикладі Rust-проєкт задає код запуску та карту пам’яті плати. Штатна команда для налаштованого проєкту може мати вигляд `cargo build --release --target <ціль>`. Cargo запускає `rustc`, який передає фінальне компонування цільовому компонувальнику. [Cargo Book про `cargo build`](https://doc.rust-lang.org/cargo/commands/cargo-build.html), [Rust Reference про компонування](https://doc.rust-lang.org/reference/linkage.html#mixed-rust-and-foreign-codebases)

Маршрут для готового образу описано в [розділі збірки Rust](rust/3.6-build-flash-debug.md).

Для власного C-драйвера достатньо одного пакета. `build.rs` збирає драйвер під цільовий MCU та передає бібліотеку для компонування. У прикладі `sensor.rs` надає безпечний API, а сирі оголошення FFI залишаються в його приватному модулі. Заголовок `sensor.h` визначає C-інтерфейс цього драйвера. [Cargo Book про нативну бібліотеку](https://doc.rust-lang.org/cargo/reference/build-script-examples.html#building-a-native-library), [Rustonomicon про безпечні обгортки](https://doc.rust-lang.org/nomicon/ffi.html#creating-a-safe-interface)

```text
Cargo.toml
build.rs
src/
  main.rs
  sensor.rs
  sensor/ffi.rs
native/sensor/
  include/sensor.h
  sensor.c
```

Готові Rust-прив’язки підключай через маніфест і штатну інтеграцію SDK. Для окремого статичного архіву звір заголовок, ціль і ABI. У `build.rs` передай Cargo каталог архіву через `cargo::rustc-link-search=native=<каталог>`. Ім’я бібліотеки з архіву `libsensor.a` передай як `cargo::rustc-link-lib=static=sensor`. Коли адаптер потрібно повторно використовувати або ізолювати його залежності, звір рішення з критеріями виділення пакета. [Rust для ESP-IDF](https://github.com/esp-rs/esp-idf), [Cargo Book про підключення бібліотеки](https://doc.rust-lang.org/cargo/reference/build-scripts.html#rustc-link-lib), [Коли виділяти модуль або крейт](rust/3.8-firmware-repository-structure.md#382-коли-виділяти-модуль-або-крейт)

## Штатна збірка C-проєкту підключає Rust-модуль

У цьому прикладі SDK задає код запуску й карту пам’яті. Штатна команда проєкту на CMake може мати вигляд `cmake --build <каталог-збірки>` для вже налаштованого каталогу. Збірка проєкту викликає Cargo для того самого MCU і передає актуальний Rust-архів та потрібні нативні залежності компонувальнику SDK, який формує кінцевий образ. [CMake про збірку проєкту](https://cmake.org/cmake/help/latest/manual/cmake.1.html#build-a-project), [Rust Reference про компонування](https://doc.rust-lang.org/reference/linkage.html#mixed-rust-and-foreign-codebases)

Маршрут для готового образу описано в [розділі збірки C](c/4.6-build-flash-debug.md).

У секції `[lib]` файлу `Cargo.toml` задають `crate-type = ["staticlib"]`. C-викликач підключає заголовок з оголошеннями експортованих функцій. Узгодь заголовок із Rust-експортами й перевір сумісність ABI. Для `no_std staticlib` потрібен обробник `panic`. [Cargo Book про тип крейта](https://doc.rust-lang.org/cargo/reference/cargo-targets.html#the-crate-type-field), [Rust Reference про обробник `panic`](https://doc.rust-lang.org/reference/panic.html#the-panic_handler-attribute)

```text
CMakeLists.txt             # Якщо штатна збірка SDK використовує CMake
src/main.c                 # Викликає API з telemetry.h
rust/telemetry/
  Cargo.toml
  src/lib.rs
  src/ffi.rs               # Експорт функцій через C ABI
  include/telemetry.h
```

## Перевірка інтеграції

Для обох схем біля адаптера вкажи, звідки беруться оголошення FFI й як перевіряється їхня відповідність. У CI перевір чисту збірку кінцевого образу й повторну збірку без очищення після зміни джерела або заголовка на межі мов. Правило збірки має підхопити актуальні входи до фінального компонування. На цільовій платі перевір штатний виклик через FFI й очікувану помилку за контрактом компонента. [Контракт FFI](#контракт-ffi), [Cargo Book про відстеження змін](https://doc.rust-lang.org/cargo/reference/build-scripts.html#change-detection)
