#!/usr/bin/env bash

# xinput set-prop 16 350 1
# xinput set-prop 16 321 1

# # 设置鼠标的灵敏度
# xinput set-prop 15 "libinput Accel Speed" 0.5
#
# 1. xinput mouse and touchpad id
# 2. touchpad --> natural scroll and tapping enabled

set -Eeuo pipefail

error() {
    printf "[error]: %s\n" "$*"
}

info() {
    printf "[info]: %s\n" "$*"
}

# ==================
# Global Variables
# ==================
mouseId=""
touchpadId=""

getVariableId() {
    # get Mouse id
    local mouseStr
    local touchpadStr

    if ! mouseStr=$(xinput list | awk '/Mouse/ {print $(NF-3)}'); then
        error "To get mouse id, fail when process awk to get mouse id str"
        return 1
    fi

    # get Touchpad id
    if ! touchpadStr=$(xinput list | awk '/Touchpad/ {print $(NF-3)}'); then
        error "To get touchpad id, fail when process awk to get touchpad id str"
        return 1
    fi

    # cast string to get id
    mouseId=${mouseStr##*=}
    touchpadId=${touchpadStr##*=}

    if [[ -z "$mouseId" || -z "$touchpadId" ]]; then
        error "eithor mouseId or touchpadId must not be empty!"
        return 1
    fi
    info "get mouseId and touchpadId successfully!"
    return 0
}

modify_mouse_speed() {
    if ! xinput set-prop "$mouseId" "libinput Accel Speed" 0.5; then
        error "modify mouse libinput Accel Speed failed"
        return 1
    fi
    info "modify mouse speed successfully!"
    return 0
}

process_tapping_and_scroll_modify() {
    local tappingStr
    local scrollStr
    local tappingId
    local scrollId
    # 1. get tapping
    if ! tappingStr=$(xinput list-props "$touchpadId" | grep -i -e 'tapping enabled (.*)' | awk '{print $(NF-1)}'); then
        error "In xinput list-props for touchpad, get tapping id failed"
        return 1
    fi

    tappingStr=${tappingStr#(}
    tappingId=${tappingStr%)*}

    # 2. get natural scroll
    if ! scrollStr=$(xinput list-props "$touchpadId" | grep -i -e 'scrolling enabled (.*)' | awk '{print $(NF-1)}'); then
        error "In xinput list-props for touchpad, get natural scrolling id failed"
        return 1
    fi

    scrollStr=${scrollStr#(}
    scrollId=${scrollStr%)*}

    # process modify operation
    if ! xinput set-prop "$touchpadId" "$tappingId" 1; then
        error "modify touchpad of tapping failed when process xinput set-prop"
        return 1
    fi

    if ! xinput set-prop "$touchpadId" "$scrollId" 1; then
        error "modify touchpad of natural scrolling failed when process xinput set-prop"
        return 1
    fi

    info "modify touchpad of tapping and natural scroll successfully!"
}

process_operation() {
    # 1. modify mouse
    modify_mouse_speed

    # 2. modify touchpad for tapping and natural scroll
    process_tapping_and_scroll_modify
}

main() {
    getVariableId
    process_operation
}

main "$@"
