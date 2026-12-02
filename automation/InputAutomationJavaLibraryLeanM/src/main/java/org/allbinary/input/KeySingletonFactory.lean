-- Generated Code Do Not Modify
-- package org.allbinary.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_KeySingletonFactory

def jstaticinit0 (this : JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_STATIC_BLOCK : JV := (JV.str "Static Block")
    try
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.getStatic "KeySingletonFactory" "keyArray")))) then break
                let mut l_keyAsString : JV := (<- JR.callStatic "KeyEvent" "getKeyText_1" #[(<- JR.aget (<- JR.getStatic "KeySingletonFactory" "keyArray") l_index)])
                let _ := (<- JR.call (<- JR.getStatic "KeySingletonFactory" "keyStringHashtable") "put_2" #[l_keyAsString, (<- JR.aget (<- JR.getStatic "KeySingletonFactory" "keyArray") l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), (JV.str "KeySingleFactory"), l_STATIC_BLOCK, l_e])
            pure ()
        else
            throw jex0
    pure JV.null

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "KeySingletonFactory" "keyStringHashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    JR.setStatic "KeySingletonFactory" "keyArray" (<- JR.arrayOf "L" #[(<- JR.getStatic "KeyEvent" "VK_0"), (<- JR.getStatic "KeyEvent" "VK_1"), (<- JR.getStatic "KeyEvent" "VK_2"), (<- JR.getStatic "KeyEvent" "VK_3"), (<- JR.getStatic "KeyEvent" "VK_4"), (<- JR.getStatic "KeyEvent" "VK_5"), (<- JR.getStatic "KeyEvent" "VK_6"), (<- JR.getStatic "KeyEvent" "VK_7"), (<- JR.getStatic "KeyEvent" "VK_8"), (<- JR.getStatic "KeyEvent" "VK_9"), (<- JR.getStatic "KeyEvent" "VK_A"), (<- JR.getStatic "KeyEvent" "VK_B"), (<- JR.getStatic "KeyEvent" "VK_C"), (<- JR.getStatic "KeyEvent" "VK_D"), (<- JR.getStatic "KeyEvent" "VK_E"), (<- JR.getStatic "KeyEvent" "VK_F"), (<- JR.getStatic "KeyEvent" "VK_G"), (<- JR.getStatic "KeyEvent" "VK_H"), (<- JR.getStatic "KeyEvent" "VK_I"), (<- JR.getStatic "KeyEvent" "VK_J"), (<- JR.getStatic "KeyEvent" "VK_K"), (<- JR.getStatic "KeyEvent" "VK_L"), (<- JR.getStatic "KeyEvent" "VK_M"), (<- JR.getStatic "KeyEvent" "VK_N"), (<- JR.getStatic "KeyEvent" "VK_O"), (<- JR.getStatic "KeyEvent" "VK_Q"), (<- JR.getStatic "KeyEvent" "VK_R"), (<- JR.getStatic "KeyEvent" "VK_S"), (<- JR.getStatic "KeyEvent" "VK_T"), (<- JR.getStatic "KeyEvent" "VK_U"), (<- JR.getStatic "KeyEvent" "VK_V"), (<- JR.getStatic "KeyEvent" "VK_W"), (<- JR.getStatic "KeyEvent" "VK_X"), (<- JR.getStatic "KeyEvent" "VK_Y"), (<- JR.getStatic "KeyEvent" "VK_Z"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD0"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD1"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD2"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD3"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD4"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD5"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD6"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD7"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD8"), (<- JR.getStatic "KeyEvent" "VK_NUMPAD9"), (<- JR.getStatic "KeyEvent" "VK_NUM_LOCK"), (<- JR.getStatic "KeyEvent" "VK_F1"), (<- JR.getStatic "KeyEvent" "VK_F2"), (<- JR.getStatic "KeyEvent" "VK_F3"), (<- JR.getStatic "KeyEvent" "VK_F4"), (<- JR.getStatic "KeyEvent" "VK_F5"), (<- JR.getStatic "KeyEvent" "VK_F6"), (<- JR.getStatic "KeyEvent" "VK_F7"), (<- JR.getStatic "KeyEvent" "VK_F8"), (<- JR.getStatic "KeyEvent" "VK_F9"), (<- JR.getStatic "KeyEvent" "VK_F10"), (<- JR.getStatic "KeyEvent" "VK_F11"), (<- JR.getStatic "KeyEvent" "VK_F12"), (<- JR.getStatic "KeyEvent" "VK_F13"), (<- JR.getStatic "KeyEvent" "VK_F14"), (<- JR.getStatic "KeyEvent" "VK_F15"), (<- JR.getStatic "KeyEvent" "VK_F16"), (<- JR.getStatic "KeyEvent" "VK_F17"), (<- JR.getStatic "KeyEvent" "VK_F18"), (<- JR.getStatic "KeyEvent" "VK_F19"), (<- JR.getStatic "KeyEvent" "VK_F20"), (<- JR.getStatic "KeyEvent" "VK_F21"), (<- JR.getStatic "KeyEvent" "VK_F22"), (<- JR.getStatic "KeyEvent" "VK_F23"), (<- JR.getStatic "KeyEvent" "VK_F24"), (<- JR.getStatic "KeyEvent" "VK_ACCEPT"), (<- JR.getStatic "KeyEvent" "VK_ADD"), (<- JR.getStatic "KeyEvent" "VK_AGAIN"), (<- JR.getStatic "KeyEvent" "VK_ALL_CANDIDATES"), (<- JR.getStatic "KeyEvent" "VK_ALPHANUMERIC"), (<- JR.getStatic "KeyEvent" "VK_ALT"), (<- JR.getStatic "KeyEvent" "VK_ALT_GRAPH"), (<- JR.getStatic "KeyEvent" "VK_AMPERSAND"), (<- JR.getStatic "KeyEvent" "VK_ASTERISK"), (<- JR.getStatic "KeyEvent" "VK_AT"), (<- JR.getStatic "KeyEvent" "VK_BACK_QUOTE"), (<- JR.getStatic "KeyEvent" "VK_BACK_SLASH"), (<- JR.getStatic "KeyEvent" "VK_BACK_SPACE"), (<- JR.getStatic "KeyEvent" "VK_BEGIN"), (<- JR.getStatic "KeyEvent" "VK_BRACELEFT"), (<- JR.getStatic "KeyEvent" "VK_BRACERIGHT"), (<- JR.getStatic "KeyEvent" "VK_CANCEL"), (<- JR.getStatic "KeyEvent" "VK_CAPS_LOCK"), (<- JR.getStatic "KeyEvent" "VK_CIRCUMFLEX"), (<- JR.getStatic "KeyEvent" "VK_CLEAR"), (<- JR.getStatic "KeyEvent" "VK_CLOSE_BRACKET"), (<- JR.getStatic "KeyEvent" "VK_CODE_INPUT"), (<- JR.getStatic "KeyEvent" "VK_COLON"), (<- JR.getStatic "KeyEvent" "VK_COMMA"), (<- JR.getStatic "KeyEvent" "VK_COMPOSE"), (<- JR.getStatic "KeyEvent" "VK_CONTEXT_MENU"), (<- JR.getStatic "KeyEvent" "VK_CONTROL"), (<- JR.getStatic "KeyEvent" "VK_CONVERT"), (<- JR.getStatic "KeyEvent" "VK_COPY"), (<- JR.getStatic "KeyEvent" "VK_CUT"), (<- JR.getStatic "KeyEvent" "VK_DEAD_ABOVEDOT"), (<- JR.getStatic "KeyEvent" "VK_DEAD_ABOVERING"), (<- JR.getStatic "KeyEvent" "VK_DEAD_ACUTE"), (<- JR.getStatic "KeyEvent" "VK_DEAD_BREVE"), (<- JR.getStatic "KeyEvent" "VK_DEAD_CARON"), (<- JR.getStatic "KeyEvent" "VK_DEAD_CEDILLA"), (<- JR.getStatic "KeyEvent" "VK_DEAD_CIRCUMFLEX"), (<- JR.getStatic "KeyEvent" "VK_DEAD_DIAERESIS"), (<- JR.getStatic "KeyEvent" "VK_DEAD_DOUBLEACUTE"), (<- JR.getStatic "KeyEvent" "VK_DEAD_GRAVE"), (<- JR.getStatic "KeyEvent" "VK_DEAD_IOTA"), (<- JR.getStatic "KeyEvent" "VK_DEAD_MACRON"), (<- JR.getStatic "KeyEvent" "VK_DEAD_OGONEK"), (<- JR.getStatic "KeyEvent" "VK_DEAD_SEMIVOICED_SOUND"), (<- JR.getStatic "KeyEvent" "VK_DEAD_TILDE"), (<- JR.getStatic "KeyEvent" "VK_DEAD_VOICED_SOUND"), (<- JR.getStatic "KeyEvent" "VK_DECIMAL"), (<- JR.getStatic "KeyEvent" "VK_DELETE"), (<- JR.getStatic "KeyEvent" "VK_DIVIDE"), (<- JR.getStatic "KeyEvent" "VK_DOLLAR"), (<- JR.getStatic "KeyEvent" "VK_DOWN"), (<- JR.getStatic "KeyEvent" "VK_END"), (<- JR.getStatic "KeyEvent" "VK_ENTER"), (<- JR.getStatic "KeyEvent" "VK_EQUALS"), (<- JR.getStatic "KeyEvent" "VK_ESCAPE"), (<- JR.getStatic "KeyEvent" "VK_EURO_SIGN"), (<- JR.getStatic "KeyEvent" "VK_EXCLAMATION_MARK"), (<- JR.getStatic "KeyEvent" "VK_FINAL"), (<- JR.getStatic "KeyEvent" "VK_FIND"), (<- JR.getStatic "KeyEvent" "VK_FULL_WIDTH"), (<- JR.getStatic "KeyEvent" "VK_GREATER"), (<- JR.getStatic "KeyEvent" "VK_HALF_WIDTH"), (<- JR.getStatic "KeyEvent" "VK_HELP"), (<- JR.getStatic "KeyEvent" "VK_HIRAGANA"), (<- JR.getStatic "KeyEvent" "VK_HOME"), (<- JR.getStatic "KeyEvent" "VK_INPUT_METHOD_ON_OFF"), (<- JR.getStatic "KeyEvent" "VK_INSERT"), (<- JR.getStatic "KeyEvent" "VK_INVERTED_EXCLAMATION_MARK"), (<- JR.getStatic "KeyEvent" "VK_JAPANESE_HIRAGANA"), (<- JR.getStatic "KeyEvent" "VK_JAPANESE_KATAKANA"), (<- JR.getStatic "KeyEvent" "VK_JAPANESE_ROMAN"), (<- JR.getStatic "KeyEvent" "VK_KANA"), (<- JR.getStatic "KeyEvent" "VK_KANA_LOCK"), (<- JR.getStatic "KeyEvent" "VK_KANJI"), (<- JR.getStatic "KeyEvent" "VK_KATAKANA"), (<- JR.getStatic "KeyEvent" "VK_KP_DOWN"), (<- JR.getStatic "KeyEvent" "VK_KP_LEFT"), (<- JR.getStatic "KeyEvent" "VK_KP_RIGHT"), (<- JR.getStatic "KeyEvent" "VK_KP_UP"), (<- JR.getStatic "KeyEvent" "VK_LEFT"), (<- JR.getStatic "KeyEvent" "VK_LEFT_PARENTHESIS"), (<- JR.getStatic "KeyEvent" "VK_LESS"), (<- JR.getStatic "KeyEvent" "VK_META"), (<- JR.getStatic "KeyEvent" "VK_MINUS"), (<- JR.getStatic "KeyEvent" "VK_MODECHANGE"), (<- JR.getStatic "KeyEvent" "VK_MULTIPLY"), (<- JR.getStatic "KeyEvent" "VK_NONCONVERT"), (<- JR.getStatic "KeyEvent" "VK_NUMBER_SIGN"), (<- JR.getStatic "KeyEvent" "VK_OPEN_BRACKET"), (<- JR.getStatic "KeyEvent" "VK_PAGE_DOWN"), (<- JR.getStatic "KeyEvent" "VK_PAGE_UP"), (<- JR.getStatic "KeyEvent" "VK_PASTE"), (<- JR.getStatic "KeyEvent" "VK_PAUSE"), (<- JR.getStatic "KeyEvent" "VK_PERIOD"), (<- JR.getStatic "KeyEvent" "VK_PLUS"), (<- JR.getStatic "KeyEvent" "VK_PREVIOUS_CANDIDATE"), (<- JR.getStatic "KeyEvent" "VK_PRINTSCREEN"), (<- JR.getStatic "KeyEvent" "VK_PROPS"), (<- JR.getStatic "KeyEvent" "VK_QUOTE"), (<- JR.getStatic "KeyEvent" "VK_QUOTEDBL"), (<- JR.getStatic "KeyEvent" "VK_RIGHT"), (<- JR.getStatic "KeyEvent" "VK_RIGHT_PARENTHESIS"), (<- JR.getStatic "KeyEvent" "VK_SCROLL_LOCK"), (<- JR.getStatic "KeyEvent" "VK_SEMICOLON"), (<- JR.getStatic "KeyEvent" "VK_SEPARATER"), (<- JR.getStatic "KeyEvent" "VK_SEPARATOR"), (<- JR.getStatic "KeyEvent" "VK_SHIFT"), (<- JR.getStatic "KeyEvent" "VK_SLASH"), (<- JR.getStatic "KeyEvent" "VK_SPACE"), (<- JR.getStatic "KeyEvent" "VK_STOP"), (<- JR.getStatic "KeyEvent" "VK_SUBTRACT"), (<- JR.getStatic "KeyEvent" "VK_TAB"), (<- JR.getStatic "KeyEvent" "VK_UNDEFINED"), (<- JR.getStatic "KeyEvent" "VK_UNDERSCORE"), (<- JR.getStatic "KeyEvent" "VK_UNDO"), (<- JR.getStatic "KeyEvent" "VK_UP"), (<- JR.getStatic "KeyEvent" "VK_WINDOWS")])
    let _ <- jstaticinit0 JV.null
    pure JV.null


def m_getHashtable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "KeySingletonFactory" "keyStringHashtable")


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.callStatic "Integer" "valueOf_1" #[l_index])


def m_getArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "KeySingletonFactory" "keyArray")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeySingletonFactory",
    javaName := "org.allbinary.input.KeySingletonFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("keyStringHashtable", JV.null), ("keyArray", JV.null)],
    methods := #[
        ("getHashtable_0", #[], true, m_getHashtable_0), 
        ("getInstance_1", #["int"], true, m_getInstance_1), 
        ("getArray_0", #[], true, m_getArray_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_KeySingletonFactory


