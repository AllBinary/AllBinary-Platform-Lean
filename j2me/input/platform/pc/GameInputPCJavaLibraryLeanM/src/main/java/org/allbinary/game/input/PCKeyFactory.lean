-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PCKeyFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "keyEventWrapper" (<- JR.callStatic "ABKeyEventWrapper" "getInstance_0" #[])
    JR.setField this "UNKNOWN" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_UNDEFINED"), (JV.str "UNKNOWN")])
    JR.setField this "ENTER" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_ENTER"), (JV.str "Enter")])
    JR.setField this "_A" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_A"), (JV.str "A")])
    JR.setField this "_B" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_B"), (JV.str "B")])
    JR.setField this "_C" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_C"), (JV.str "C")])
    JR.setField this "_D" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_D"), (JV.str "D")])
    JR.setField this "_E" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_E"), (JV.str "E")])
    JR.setField this "_F" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_F"), (JV.str "F")])
    JR.setField this "_G" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_G"), (JV.str "G")])
    JR.setField this "_H" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_H"), (JV.str "H")])
    JR.setField this "_I" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_I"), (JV.str "I")])
    JR.setField this "_J" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_J"), (JV.str "J")])
    JR.setField this "_K" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_K"), (JV.str "K")])
    JR.setField this "_L" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_L"), (JV.str "L")])
    JR.setField this "_M" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_M"), (JV.str "M")])
    JR.setField this "_N" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_N"), (JV.str "N")])
    JR.setField this "_O" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_O"), (JV.str "O")])
    JR.setField this "_P" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_P"), (JV.str "P")])
    JR.setField this "_Q" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_Q"), (JV.str "Q")])
    JR.setField this "_R" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_R"), (JV.str "R")])
    JR.setField this "_S" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_S"), (JV.str "S")])
    JR.setField this "_T" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_T"), (JV.str "T")])
    JR.setField this "_U" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_U"), (JV.str "U")])
    JR.setField this "_V" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_V"), (JV.str "V")])
    JR.setField this "_W" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_W"), (JV.str "W")])
    JR.setField this "_X" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_X"), (JV.str "X")])
    JR.setField this "_Y" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_Y"), (JV.str "Y")])
    JR.setField this "_Z" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_Z"), (JV.str "Z")])
    JR.setField this "a" (<- JR.new "PCGameKey" #[(JV.int 97), (JV.str "a")])
    JR.setField this "b" (<- JR.new "PCGameKey" #[(JV.int 98), (JV.str "b")])
    JR.setField this "c" (<- JR.new "PCGameKey" #[(JV.int 99), (JV.str "c")])
    JR.setField this "d" (<- JR.new "PCGameKey" #[(JV.int 100), (JV.str "d")])
    JR.setField this "e" (<- JR.new "PCGameKey" #[(JV.int 101), (JV.str "e")])
    JR.setField this "f" (<- JR.new "PCGameKey" #[(JV.int 102), (JV.str "f")])
    JR.setField this "g" (<- JR.new "PCGameKey" #[(JV.int 103), (JV.str "g")])
    JR.setField this "h" (<- JR.new "PCGameKey" #[(JV.int 104), (JV.str "h")])
    JR.setField this "i" (<- JR.new "PCGameKey" #[(JV.int 105), (JV.str "i")])
    JR.setField this "j" (<- JR.new "PCGameKey" #[(JV.int 106), (JV.str "j")])
    JR.setField this "k" (<- JR.new "PCGameKey" #[(JV.int 107), (JV.str "k")])
    JR.setField this "l" (<- JR.new "PCGameKey" #[(JV.int 108), (JV.str "l")])
    JR.setField this "m" (<- JR.new "PCGameKey" #[(JV.int 109), (JV.str "m")])
    JR.setField this "n" (<- JR.new "PCGameKey" #[(JV.int 110), (JV.str "n")])
    JR.setField this "o" (<- JR.new "PCGameKey" #[(JV.int 111), (JV.str "o")])
    JR.setField this "p" (<- JR.new "PCGameKey" #[(JV.int 112), (JV.str "p")])
    JR.setField this "q" (<- JR.new "PCGameKey" #[(JV.int 113), (JV.str "q")])
    JR.setField this "r" (<- JR.new "PCGameKey" #[(JV.int 114), (JV.str "r")])
    JR.setField this "s" (<- JR.new "PCGameKey" #[(JV.int 115), (JV.str "s")])
    JR.setField this "t" (<- JR.new "PCGameKey" #[(JV.int 116), (JV.str "t")])
    JR.setField this "u" (<- JR.new "PCGameKey" #[(JV.int 117), (JV.str "u")])
    JR.setField this "v" (<- JR.new "PCGameKey" #[(JV.int 118), (JV.str "v")])
    JR.setField this "w" (<- JR.new "PCGameKey" #[(JV.int 119), (JV.str "w")])
    JR.setField this "x" (<- JR.new "PCGameKey" #[(JV.int 120), (<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "X")])
    JR.setField this "y" (<- JR.new "PCGameKey" #[(JV.int 121), (<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "Y")])
    JR.setField this "z" (<- JR.new "PCGameKey" #[(JV.int 122), (JV.str "z")])
    JR.setField this "ZERO" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_0"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    JR.setField this "ONE" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_1"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ONE")])
    JR.setField this "TWO" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_2"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "TWO")])
    JR.setField this "THREE" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_3"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "THREE")])
    JR.setField this "FOUR" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_4"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "FOUR")])
    JR.setField this "FIVE" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_5"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "FIVE")])
    JR.setField this "SIX" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_6"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "SIX")])
    JR.setField this "SEVEN" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_7"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "SEVEN")])
    JR.setField this "EIGHT" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_8"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "EIGHT")])
    JR.setField this "NINE" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_9"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "NINE")])
    JR.setField this "DPAD_UP" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_UP"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "UP")])
    JR.setField this "DPAD_DOWN" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_DOWN"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "DOWN")])
    JR.setField this "DPAD_LEFT" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_LEFT"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "LEFT")])
    JR.setField this "DPAD_RIGHT" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_RIGHT"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "RIGHT")])
    JR.setField this "DPAD_UP2" (<- JR.getField this "DPAD_UP")
    JR.setField this "DPAD_DOWN2" (<- JR.getField this "DPAD_DOWN")
    JR.setField this "DPAD_LEFT2" (<- JR.getField this "DPAD_LEFT")
    JR.setField this "DPAD_RIGHT2" (<- JR.getField this "DPAD_RIGHT")
    JR.setField this "COMMA" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_COMMA"), (JV.str "COMMA")])
    JR.setField this "SPACE" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_SPACE"), (JV.str "SPACE")])
    JR.setField this "DEL" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_DELETE"), (JV.str "DEL")])
    JR.setField this "STAR" (<- JR.new "PCGameKey" #[(JV.int 42), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "STAR")])
    JR.setField this "QUESTION" (<- JR.new "PCGameKey" #[(JV.int 47), (JV.str "?")])
    JR.setField this "PERIOD" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_PERIOD"), (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "PERIOD")])
    JR.setField this "ESCAPE" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_ESCAPE"), (JV.str "Esc")])
    JR.setField this "BACK_SPACE" (<- JR.new "PCGameKey" #[(<- JR.getField (<- JR.getField this "keyEventWrapper") "VK_BACK_SPACE"), (JV.str "Backspace")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PCKeyFactory" "SINGLETON" (<- JR.new "PCKeyFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PCKeyFactory" "SINGLETON")


def m_isSubmission_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "ENTER")) then
        return (JV.bool true)
    return (JV.bool false)


def m_isDelete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "DEL")) then
        return (JV.bool true)
    return (JV.bool false)


def m_isBackSpace_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "BACK_SPACE")) then
        return (JV.bool true)
    return (JV.bool false)


def m_isUp_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.eq l_input (<- JR.getField this "DPAD_UP")) (do pure (<- JR.eq l_input (<- JR.getField this "DPAD_UP2")))) then
        return (JV.bool true)
    return (JV.bool false)


def m_isDown_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.eq l_input (<- JR.getField this "DPAD_DOWN")) (do pure (<- JR.eq l_input (<- JR.getField this "DPAD_DOWN2")))) then
        return (JV.bool true)
    return (JV.bool false)


def m_isLeft_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.eq l_input (<- JR.getField this "DPAD_LEFT")) (do pure (<- JR.eq l_input (<- JR.getField this "DPAD_LEFT2")))) then
        return (JV.bool true)
    return (JV.bool false)


def m_isRight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.eq l_input (<- JR.getField this "DPAD_RIGHT")) (do pure (<- JR.eq l_input (<- JR.getField this "DPAD_RIGHT2")))) then
        return (JV.bool true)
    return (JV.bool false)


def m_isEnter_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_input (<- JR.getField this "ENTER")) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PCKeyFactory",
    javaName := "org.allbinary.game.input.PCKeyFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("keyEventWrapper", JV.null), ("UNKNOWN", JV.null), ("ENTER", JV.null), ("_A", JV.null), ("_B", JV.null), ("_C", JV.null), ("_D", JV.null), ("_E", JV.null), ("_F", JV.null), ("_G", JV.null), ("_H", JV.null), ("_I", JV.null), ("_J", JV.null), ("_K", JV.null), ("_L", JV.null), ("_M", JV.null), ("_N", JV.null), ("_O", JV.null), ("_P", JV.null), ("_Q", JV.null), ("_R", JV.null), ("_S", JV.null), ("_T", JV.null), ("_U", JV.null), ("_V", JV.null), ("_W", JV.null), ("_X", JV.null), ("_Y", JV.null), ("_Z", JV.null), ("a", JV.null), ("b", JV.null), ("c", JV.null), ("d", JV.null), ("e", JV.null), ("f", JV.null), ("g", JV.null), ("h", JV.null), ("i", JV.null), ("j", JV.null), ("k", JV.null), ("l", JV.null), ("m", JV.null), ("n", JV.null), ("o", JV.null), ("p", JV.null), ("q", JV.null), ("r", JV.null), ("s", JV.null), ("t", JV.null), ("u", JV.null), ("v", JV.null), ("w", JV.null), ("x", JV.null), ("y", JV.null), ("z", JV.null), ("ZERO", JV.null), ("ONE", JV.null), ("TWO", JV.null), ("THREE", JV.null), ("FOUR", JV.null), ("FIVE", JV.null), ("SIX", JV.null), ("SEVEN", JV.null), ("EIGHT", JV.null), ("NINE", JV.null), ("DPAD_UP", JV.null), ("DPAD_DOWN", JV.null), ("DPAD_LEFT", JV.null), ("DPAD_RIGHT", JV.null), ("DPAD_UP2", JV.null), ("DPAD_DOWN2", JV.null), ("DPAD_LEFT2", JV.null), ("DPAD_RIGHT2", JV.null), ("COMMA", JV.null), ("SPACE", JV.null), ("DEL", JV.null), ("STAR", JV.null), ("QUESTION", JV.null), ("PERIOD", JV.null), ("ESCAPE", JV.null), ("BACK_SPACE", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isSubmission_1", #["Input"], false, m_isSubmission_1), 
        ("isDelete_1", #["Input"], false, m_isDelete_1), 
        ("isBackSpace_1", #["Input"], false, m_isBackSpace_1), 
        ("isUp_1", #["Input"], false, m_isUp_1), 
        ("isDown_1", #["Input"], false, m_isDown_1), 
        ("isLeft_1", #["Input"], false, m_isLeft_1), 
        ("isRight_1", #["Input"], false, m_isRight_1), 
        ("isEnter_1", #["Input"], false, m_isEnter_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PCKeyFactory


