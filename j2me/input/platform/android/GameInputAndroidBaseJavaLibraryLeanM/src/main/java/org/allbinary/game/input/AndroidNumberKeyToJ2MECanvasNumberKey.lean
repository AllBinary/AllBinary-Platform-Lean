-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidNumberKeyToJ2MECanvasNumberKey

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap" (<- JR.newArray "I" 1 #[(JV.int 17)])
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_0") (<- JR.getStatic "Canvas" "KEY_NUM0")
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_1") (<- JR.getStatic "Canvas" "KEY_NUM1")
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_2") (<- JR.getStatic "Canvas" "KEY_NUM2")
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_3") (<- JR.getStatic "Canvas" "KEY_NUM3")
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_4") (<- JR.getStatic "Canvas" "KEY_NUM4")
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_5") (<- JR.getStatic "Canvas" "KEY_NUM5")
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_6") (<- JR.getStatic "Canvas" "KEY_NUM6")
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_7") (<- JR.getStatic "Canvas" "KEY_NUM7")
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_8") (<- JR.getStatic "Canvas" "KEY_NUM8")
    JR.aset (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") (<- JR.getStatic "KeyEvent" "KEYCODE_9") (<- JR.getStatic "Canvas" "KEY_NUM9")
    pure JV.null


def m_getKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.lt l_key (<- JR.alen (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap"))) then
        let mut l_value : JV := (JR.asI (<- JR.aget (<- JR.getStatic "AndroidNumberKeyToJ2MECanvasNumberKey" "androidtoJavaMicroEditionKeyMap") l_key))
        if JR.truth (<- JR.ne l_value (JV.int 0)) then
            return (JR.asI l_value)
        pure ()
    return (JR.asI l_key)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidNumberKeyToJ2MECanvasNumberKey",
    javaName := "org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("androidtoJavaMicroEditionKeyMap", JV.null)],
    methods := #[
        ("init_0", #[], true, m_init_0), 
        ("getKey_1", #["int"], true, m_getKey_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidNumberKeyToJ2MECanvasNumberKey


