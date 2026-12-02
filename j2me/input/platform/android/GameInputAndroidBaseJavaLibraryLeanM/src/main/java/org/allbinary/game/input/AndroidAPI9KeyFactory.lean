-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidAPI9KeyFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AndroidAPI9KeyFactory" "instance" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "AndroidAPI9KeyFactory" "instance") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "AndroidAPI9KeyFactory" "instance" (<- JR.new "AndroidAPI9KeyFactory" #[])
        pure ()
    return (<- JR.getStatic "AndroidAPI9KeyFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AndroidKeyFactory" this #[]
    let _ <- jfields this
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_L1" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_L1"), (JV.str "BUTTON L1")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_R1" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_R1"), (JV.str "BUTTON R1")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_THUMBR" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_THUMBR"), (JV.str "BUTTON THUMBR")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_THUMBL" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_THUMBL"), (JV.str "BUTTON THUMBL")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_START" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_START"), (JV.str "BUTTON START")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_MODE" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_MODE"), (JV.str "BUTTON MODE")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_B" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_B"), (JV.str "BUTTON B")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_A" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_A"), (JV.str "BUTTON A")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_X" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_X"), (JV.str "BUTTON X")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_Y" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_Y"), (JV.str "BUTTON Y")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_L2" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_L2"), (JV.str "BUTTON L2")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_R2" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_R2"), (JV.str "BUTTON R2")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_SELECT" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_SELECT"), (JV.str "BUTTON SELECT")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_C" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_C"), (JV.str "BUTTON C")])
    JR.setInherited this "AndroidAPI9KeyFactory" "KEYCODE_BUTTON_Z" (<- JR.new "AndroidGameKey" #[(<- JR.getStatic "KeyEvent" "KEYCODE_BUTTON_Z"), (JV.str "BUTTON Z")])
    pure this

initialize JR.registerClass {
    name := "AndroidAPI9KeyFactory",
    javaName := "org.allbinary.game.input.AndroidAPI9KeyFactory",
    super := "AndroidKeyFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidAPI9KeyFactory


