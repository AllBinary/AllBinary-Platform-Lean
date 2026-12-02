-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.hud.basic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PositionWidget

def jfields (this : JV) : JM JV := do
    JR.setField this "positionString" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "position"))


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "position" (JR.asI l_position)
    JR.setField this "positionString" (<- JR.callStatic "PositionWidget" "toString_1" #[(<- JR.call this "get_0" #[])])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "BasicHud" this "paintString_2" #[l_graphics, (<- JR.getField this "positionString")])
    pure JV.null


def m_toString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asI (JR.arg jargs 0))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "Integer" "toString_1" #[l_position])])
    if JR.truth (<- JR.eq l_position (JV.int 1)) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "st")])
        pure ()
    else
        if JR.truth (<- JR.eq l_position (JV.int 2)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "nd")])
            pure ()
        else
            if JR.truth (<- JR.eq l_position (JV.int 3)) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "rd")])
                pure ()
            else
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "th")])
                pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asI (JR.arg jargs 0))
    let mut l_location : JV := (JR.asI (JR.arg jargs 1))
    let mut l_direction : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColor : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "BasicHud" this #[l_location, l_direction, (JV.int 2), l_basicColor]
    let _ <- jfields this
    JR.setInherited this "PositionWidget" "updateMaxHeight" (JV.int 10)
    JR.setInherited this "PositionWidget" "updateMaxWidth" (JV.int 40)
    pure this

initialize JR.registerClass {
    name := "PositionWidget",
    javaName := "org.allbinary.game.layer.hud.basic.PositionWidget",
    super := "BasicHud",
    interfaces := #[],
    isInterface := false,
    fields := #[("position", (JV.int 0)), ("positionString", JV.null)],
    statics := #[],
    methods := #[
        ("get_0", #[], false, m_get_0), 
        ("set_1", #["int"], false, m_set_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("toString_1", #["int"], true, m_toString_1), 
        ("jinit_4", #["int", "int", "int", "BasicColor"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PositionWidget


