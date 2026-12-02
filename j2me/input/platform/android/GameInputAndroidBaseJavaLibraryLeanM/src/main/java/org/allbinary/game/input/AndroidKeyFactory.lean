-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidKeyFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "UNKNOWN" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_UNKNOWN"), (JV.str "UNKNOWN")])
    JR.setField this "KEYCODE_BUTTON_L1" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_R1" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_THUMBR" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_THUMBL" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_START" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_MODE" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_B" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_A" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_X" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_Y" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_L2" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_R2" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_SELECT" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_C" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_Z" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_1" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_10" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_11" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_12" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_13" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_14" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_15" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_16" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_2" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_3" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_4" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_5" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_6" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_7" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_8" (<- JR.getField this "UNKNOWN")
    JR.setField this "KEYCODE_BUTTON_9" (<- JR.getField this "UNKNOWN")
    JR.setField this "SOFT_LEFT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_SOFT_LEFT"), (JV.str "SOFT_LEFT")])
    JR.setField this "SOFT_RIGHT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_SOFT_RIGHT"), (JV.str "SOFT_RIGHT")])
    JR.setField this "HOME" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_HOME"), (JV.str "HOME")])
    JR.setField this "BACK" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BACK"), (JV.str "BACK")])
    JR.setField this "CALL" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_CALL"), (JV.str "CALL")])
    JR.setField this "ENDCALL" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_ENDCALL"), (JV.str "ENDCALL")])
    JR.setField this "ZERO" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_0"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    JR.setField this "ONE" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_1"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ONE")])
    JR.setField this "TWO" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_2"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "TWO")])
    JR.setField this "THREE" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_3"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "THREE")])
    JR.setField this "FOUR" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_4"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "FOUR")])
    JR.setField this "FIVE" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_5"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "FIVE")])
    JR.setField this "SIX" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_6"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "SIX")])
    JR.setField this "SEVEN" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_7"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "SEVEN")])
    JR.setField this "EIGHT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_8"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "EIGHT")])
    JR.setField this "NINE" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_9"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "NINE")])
    JR.setField this "STAR" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_STAR"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "STAR")])
    JR.setField this "POUND" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_POUND"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "POUND")])
    JR.setField this "DPAD_UP" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_DPAD_UP"), (JV.str "UP")])
    JR.setField this "DPAD_DOWN" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_DPAD_DOWN"), (JV.str "DOWN")])
    JR.setField this "DPAD_LEFT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_DPAD_LEFT"), (JV.str "LEFT")])
    JR.setField this "DPAD_RIGHT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_DPAD_RIGHT"), (JV.str "RIGHT")])
    JR.setField this "DPAD_CENTER" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_DPAD_CENTER"), (JV.str "CENTER")])
    JR.setField this "VOLUME_UP" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_VOLUME_UP"), (JV.str "VOLUME_UP")])
    JR.setField this "VOLUME_DOWN" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_VOLUME_DOWN"), (JV.str "VOLUME_DOWN")])
    JR.setField this "POWER" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_POWER"), (JV.str "POWER")])
    JR.setField this "CAMERA" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_CAMERA"), (JV.str "CAMERA")])
    JR.setField this "CLEAR" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_CLEAR"), (JV.str "CLEAR")])
    JR.setField this "A" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_A"), (JV.str "A")])
    JR.setField this "B" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_B"), (JV.str "B")])
    JR.setField this "C" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_C"), (JV.str "C")])
    JR.setField this "D" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_D"), (JV.str "D")])
    JR.setField this "E" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_E"), (JV.str "E")])
    JR.setField this "F" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_F"), (JV.str "F")])
    JR.setField this "G" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_G"), (JV.str "G")])
    JR.setField this "H" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_H"), (JV.str "H")])
    JR.setField this "I" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_I"), (JV.str "I")])
    JR.setField this "J" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_J"), (JV.str "J")])
    JR.setField this "K" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_K"), (JV.str "K")])
    JR.setField this "L" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_L"), (JV.str "L")])
    JR.setField this "M" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_M"), (JV.str "M")])
    JR.setField this "N" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_N"), (JV.str "N")])
    JR.setField this "O" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_O"), (JV.str "O")])
    JR.setField this "P" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_P"), (JV.str "P")])
    JR.setField this "Q" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_Q"), (JV.str "Q")])
    JR.setField this "R" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_R"), (JV.str "R")])
    JR.setField this "S" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_S"), (JV.str "S")])
    JR.setField this "T" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_T"), (JV.str "T")])
    JR.setField this "U" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_U"), (JV.str "U")])
    JR.setField this "V" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_V"), (JV.str "V")])
    JR.setField this "W" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_W"), (JV.str "W")])
    JR.setField this "X" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_X"), (JV.str "X")])
    JR.setField this "Y" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_Y"), (JV.str "Y")])
    JR.setField this "Z" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_Z"), (JV.str "Z")])
    JR.setField this "COMMA" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_COMMA"), (JV.str "COMMA")])
    JR.setField this "PERIOD" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_PERIOD"), (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
    JR.setField this "ALT_LEFT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_ALT_LEFT"), (JV.str "ALT_LEFT")])
    JR.setField this "ALT_RIGHT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_ALT_RIGHT"), (JV.str "ALT_RIGHT")])
    JR.setField this "SHIFT_LEFT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_SHIFT_LEFT"), (JV.str "SHIFT_LEFT")])
    JR.setField this "SHIFT_RIGHT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_SHIFT_RIGHT"), (JV.str "SHIFT_RIGHT")])
    JR.setField this "TAB" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_TAB"), (JV.str "TAB")])
    JR.setField this "SPACE" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_SPACE"), (JV.str "SPACE")])
    JR.setField this "SYM" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_SYM"), (JV.str "SYM")])
    JR.setField this "EXPLORER" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_EXPLORER"), (JV.str "EXPLORER")])
    JR.setField this "ENVELOPE" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_ENVELOPE"), (JV.str "ENVELOPE")])
    JR.setField this "ENTER" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_ENTER"), (JV.str "ENTER")])
    JR.setField this "DEL" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_DEL"), (JV.str "DEL")])
    JR.setField this "GRAVE" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_GRAVE"), (JV.str "GRAVE")])
    JR.setField this "MINUS" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_MINUS"), (JV.str "MINUS")])
    JR.setField this "EQUALS" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_EQUALS"), (JV.str "EQUALS")])
    JR.setField this "LEFT_BRACKET" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_LEFT_BRACKET"), (JV.str "LEFT_BRACKET")])
    JR.setField this "RIGHT_BRACKET" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_RIGHT_BRACKET"), (JV.str "RIGHT_BRACKET")])
    JR.setField this "BACKSLASH" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BACKSLASH"), (JV.str "BACKSLASH")])
    JR.setField this "SEMICOLON" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_SEMICOLON"), (JV.str "SEMICOLON")])
    JR.setField this "APOSTROPHE" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_APOSTROPHE"), (JV.str "APOSTROPHE")])
    JR.setField this "SLASH" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_SLASH"), (JV.str "SLASH")])
    JR.setField this "AT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_AT"), (JV.str "AT")])
    JR.setField this "NUM" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_NUM"), (JV.str "NUM")])
    JR.setField this "HEADSETHOOK" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_HEADSETHOOK"), (JV.str "HEADSETHOOK")])
    JR.setField this "FOCUS" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_FOCUS"), (JV.str "FOCUS")])
    JR.setField this "PLUS" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_PLUS"), (JV.str "PLUS")])
    JR.setField this "MENU" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_MENU"), (JV.str "MENU")])
    JR.setField this "NOTIFICATION" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_NOTIFICATION"), (JV.str "NOTIFICATION")])
    JR.setField this "SEARCH" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_SEARCH"), (JV.str "SEARCH")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Start/End"), this, (<- JR.getField l_commonStrings "INIT")])
    pure JV.null


def m_isSubmission_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "ENTER")) then
        return (JV.bool true)
    else
        if JR.truth (<- JR.eq l_input (<- JR.getField this "DPAD_CENTER")) then
            return (JV.bool true)
    return (JV.bool false)


def m_isDelete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_isBackSpace_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "DEL")) then
        return (JV.bool true)
    return (JV.bool false)


def m_isLeft_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "DPAD_LEFT")) then
        return (JV.bool true)
    return (JV.bool false)


def m_isRight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "DPAD_RIGHT")) then
        return (JV.bool true)
    return (JV.bool false)


def m_isUp_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "DPAD_UP")) then
        return (JV.bool true)
    return (JV.bool false)


def m_isDown_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "DPAD_DOWN")) then
        return (JV.bool true)
    return (JV.bool false)


def m_isEnter_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "DPAD_CENTER")) then
        return (JV.bool true)
    else
        if JR.truth (<- JR.eq l_input (<- JR.getField this "ENTER")) then
            return (JV.bool true)
        else
            if JR.truth (<- JR.eq l_input (<- JR.getField this "CALL")) then
                return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActivityFractureUtil" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidKeyFactory",
    javaName := "org.allbinary.game.input.AndroidKeyFactory",
    super := "ActivityFractureUtil",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("UNKNOWN", JV.null), ("KEYCODE_BUTTON_L1", JV.null), ("KEYCODE_BUTTON_R1", JV.null), ("KEYCODE_BUTTON_THUMBR", JV.null), ("KEYCODE_BUTTON_THUMBL", JV.null), ("KEYCODE_BUTTON_START", JV.null), ("KEYCODE_BUTTON_MODE", JV.null), ("KEYCODE_BUTTON_B", JV.null), ("KEYCODE_BUTTON_A", JV.null), ("KEYCODE_BUTTON_X", JV.null), ("KEYCODE_BUTTON_Y", JV.null), ("KEYCODE_BUTTON_L2", JV.null), ("KEYCODE_BUTTON_R2", JV.null), ("KEYCODE_BUTTON_SELECT", JV.null), ("KEYCODE_BUTTON_C", JV.null), ("KEYCODE_BUTTON_Z", JV.null), ("KEYCODE_BUTTON_1", JV.null), ("KEYCODE_BUTTON_10", JV.null), ("KEYCODE_BUTTON_11", JV.null), ("KEYCODE_BUTTON_12", JV.null), ("KEYCODE_BUTTON_13", JV.null), ("KEYCODE_BUTTON_14", JV.null), ("KEYCODE_BUTTON_15", JV.null), ("KEYCODE_BUTTON_16", JV.null), ("KEYCODE_BUTTON_2", JV.null), ("KEYCODE_BUTTON_3", JV.null), ("KEYCODE_BUTTON_4", JV.null), ("KEYCODE_BUTTON_5", JV.null), ("KEYCODE_BUTTON_6", JV.null), ("KEYCODE_BUTTON_7", JV.null), ("KEYCODE_BUTTON_8", JV.null), ("KEYCODE_BUTTON_9", JV.null), ("SOFT_LEFT", JV.null), ("SOFT_RIGHT", JV.null), ("HOME", JV.null), ("BACK", JV.null), ("CALL", JV.null), ("ENDCALL", JV.null), ("ZERO", JV.null), ("ONE", JV.null), ("TWO", JV.null), ("THREE", JV.null), ("FOUR", JV.null), ("FIVE", JV.null), ("SIX", JV.null), ("SEVEN", JV.null), ("EIGHT", JV.null), ("NINE", JV.null), ("STAR", JV.null), ("POUND", JV.null), ("DPAD_UP", JV.null), ("DPAD_DOWN", JV.null), ("DPAD_LEFT", JV.null), ("DPAD_RIGHT", JV.null), ("DPAD_CENTER", JV.null), ("VOLUME_UP", JV.null), ("VOLUME_DOWN", JV.null), ("POWER", JV.null), ("CAMERA", JV.null), ("CLEAR", JV.null), ("A", JV.null), ("B", JV.null), ("C", JV.null), ("D", JV.null), ("E", JV.null), ("F", JV.null), ("G", JV.null), ("H", JV.null), ("I", JV.null), ("J", JV.null), ("K", JV.null), ("L", JV.null), ("M", JV.null), ("N", JV.null), ("O", JV.null), ("P", JV.null), ("Q", JV.null), ("R", JV.null), ("S", JV.null), ("T", JV.null), ("U", JV.null), ("V", JV.null), ("W", JV.null), ("X", JV.null), ("Y", JV.null), ("Z", JV.null), ("COMMA", JV.null), ("PERIOD", JV.null), ("ALT_LEFT", JV.null), ("ALT_RIGHT", JV.null), ("SHIFT_LEFT", JV.null), ("SHIFT_RIGHT", JV.null), ("TAB", JV.null), ("SPACE", JV.null), ("SYM", JV.null), ("EXPLORER", JV.null), ("ENVELOPE", JV.null), ("ENTER", JV.null), ("DEL", JV.null), ("GRAVE", JV.null), ("MINUS", JV.null), ("EQUALS", JV.null), ("LEFT_BRACKET", JV.null), ("RIGHT_BRACKET", JV.null), ("BACKSLASH", JV.null), ("SEMICOLON", JV.null), ("APOSTROPHE", JV.null), ("SLASH", JV.null), ("AT", JV.null), ("NUM", JV.null), ("HEADSETHOOK", JV.null), ("FOCUS", JV.null), ("PLUS", JV.null), ("MENU", JV.null), ("NOTIFICATION", JV.null), ("SEARCH", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("isSubmission_1", #["Input"], false, m_isSubmission_1), 
        ("isDelete_1", #["Input"], false, m_isDelete_1), 
        ("isBackSpace_1", #["Input"], false, m_isBackSpace_1), 
        ("isLeft_1", #["Input"], false, m_isLeft_1), 
        ("isRight_1", #["Input"], false, m_isRight_1), 
        ("isUp_1", #["Input"], false, m_isUp_1), 
        ("isDown_1", #["Input"], false, m_isDown_1), 
        ("isEnter_1", #["Input"], false, m_isEnter_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidKeyFactory


