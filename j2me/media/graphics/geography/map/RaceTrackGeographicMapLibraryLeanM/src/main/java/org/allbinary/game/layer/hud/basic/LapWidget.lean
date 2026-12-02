-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.hud.basic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LapWidget

def jfields (this : JV) : JM JV := do
    JR.setField this "LAP_STR" (JV.str "Lap ")
    JR.setField this "OF_STR" (JV.str " of ")
    JR.setField this "string" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lapInfo : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "LAP_STR")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_lapInfo "getCurrentLap_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "OF_STR")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_lapInfo "getTotalLaps_0" #[])])
    JR.setField this "string" (<- JR.call l_stringBuffer "toString_0" #[])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "BasicHud" this "paintString_2" #[l_graphics, (<- JR.getField this "string")])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := (JR.asI (JR.arg jargs 0))
    let mut l_direction : JV := (JR.asI (JR.arg jargs 1))
    let mut l_basicColor : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "BasicHud" this #[l_location, l_direction, (JV.int 2), l_basicColor]
    let _ <- jfields this
    JR.setInherited this "LapWidget" "updateMaxHeight" (JV.int 15)
    JR.setInherited this "LapWidget" "updateMaxWidth" (JV.int 40)
    pure this

initialize JR.registerClass {
    name := "LapWidget",
    javaName := "org.allbinary.game.layer.hud.basic.LapWidget",
    super := "BasicHud",
    interfaces := #[],
    isInterface := false,
    fields := #[("LAP_STR", JV.null), ("OF_STR", JV.null), ("string", JV.null)],
    statics := #[],
    methods := #[
        ("update_1", #["LapInfo"], false, m_update_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_3", #["int", "int", "BasicColor"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LapWidget


