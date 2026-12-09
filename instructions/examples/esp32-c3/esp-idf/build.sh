#!/usr/bin/env bash
set -euo pipefail

inputs=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
build=build-c3
receipt="$build/verified.sha256"

artifact_hashes() (
    cd -- "$build"
    images=()
    flash_options='^--flash_mode [[:alnum:]]+ --flash_freq [[:alnum:]]+ --flash_size [[:alnum:]]+$'
    {
        if ! IFS= read -r options || ! [[ $options =~ $flash_options ]]; then
            printf '%s\n' 'Невідомий формат параметрів у flash_args.' >&2
            exit 1
        fi
        while read -r address image extra || [[ -n $address ]]; do
            if ! [[ $address =~ ^0x[[:xdigit:]]+$ && $image =~ ^[[:alnum:]_./-]+\.bin$ && -z $extra ]]; then
                printf 'Невідомий формат запису в flash_args: %s %s %s\n' "$address" "$image" "$extra" >&2
                exit 1
            fi
            images+=("$image")
        done
    } < flash_args
    if (( ${#images[@]} == 0 )); then
        printf '%s\n' 'У flash_args бракує образів.' >&2
        exit 1
    fi
    sha256sum -- flash_args blink.elf "${images[@]}"
)

if [[ ${1-} == --verify ]]; then
    checksums=$(artifact_hashes)
    if [[ ! -s "$receipt" ]] || [[ "$checksums" != "$(cat -- "$receipt")" ]]; then
        printf '%s\n' 'Файли запису відсутні або відрізняються від перевіреної збірки.' >&2
        exit 1
    fi
    exit 0
fi

rm -f -- "$receipt"

check_inputs() {
    local filename
    for filename in sdkconfig.defaults dependencies.lock; do
        if ! cmp -s -- "$inputs/$filename" "$filename"; then
            printf 'Вхід %s відсутній або відрізняється від зафіксованого.\n' "$filename" >&2
            return 1
        fi
    done
}

check_inputs
idf.py -B "$build" -D IDF_TARGET=esp32c3 -D SDKCONFIG="$PWD/$build/sdkconfig" build
check_inputs

while IFS= read -r setting; do
    if ! grep -Fxq -- "$setting" "$build/sdkconfig"; then
        printf 'У фактичній конфігурації бракує %s.\n' "$setting" >&2
        exit 1
    fi
done < "$inputs/sdkconfig.defaults"

receipt_tmp=$(mktemp "$build/.verified.XXXXXX")
trap 'rm -f -- "$receipt_tmp"' EXIT
artifact_hashes > "$receipt_tmp"
mv -- "$receipt_tmp" "$receipt"
