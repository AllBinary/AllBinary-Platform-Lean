-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidAPI12KeyFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AndroidAPI12KeyFactory" "instance12" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getAPI12Instance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "AndroidAPI12KeyFactory" "instance12") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "AndroidAPI12KeyFactory" "instance12" (<- JR.new "AndroidAPI12KeyFactory" #[])
        pure ()
    return (<- JR.getStatic "AndroidAPI12KeyFactory" "instance12")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AndroidAPI9KeyFactory" this #[]
    let _ <- jfields this
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_1" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_1"), (JV.str "BUTTON 1")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_10" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_10"), (JV.str "BUTTON 10")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_11" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_11"), (JV.str "BUTTON 11")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_12" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_12"), (JV.str "BUTTON 12")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_13" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_13"), (JV.str "BUTTON 13")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_14" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_14"), (JV.str "BUTTON 14")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_15" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_15"), (JV.str "BUTTON 15")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_16" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_16"), (JV.str "BUTTON 16")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_2" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_2"), (JV.str "BUTTON 2")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_3" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_3"), (JV.str "BUTTON 3")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_4" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_4"), (JV.str "BUTTON 4")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_5" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_5"), (JV.str "BUTTON 5")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_6" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_6"), (JV.str "BUTTON 6")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_7" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_7"), (JV.str "BUTTON 7")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_8" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_8"), (JV.str "BUTTON 8")])
    JR.setInherited this "AndroidAPI12KeyFactory" "KEYCODE_BUTTON_9" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_9"), (JV.str "BUTTON 9")])
    pure this

initialize JR.registerClass {
    name := "AndroidAPI12KeyFactory",
    javaName := "org.allbinary.game.input.AndroidAPI12KeyFactory",
    super := "AndroidAPI9KeyFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance12", JV.null)],
    methods := #[
        ("getAPI12Instance_0", #[], true, m_getAPI12Instance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidAPI12KeyFactory


