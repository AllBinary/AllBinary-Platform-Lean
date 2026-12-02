-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MultiSelectPaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "rootNameList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "totalCharArray" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_CHAR_ARRAY")
    JR.setField this "rootNamesString" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "TOTAL" (JV.str "Total Selected: ")
    JR.setField this "backgroundColor_MultiSelectPaintable" (JR.asI (<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "GREY") "intValue_0" #[]))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "updateMeasurement_1" #[l_graphics])
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setField this "totalWidth" (JR.asI (<- JR.call l_font "stringWidth_1" #[(<- JR.getField this "TOTAL")]))
    JR.setField this "textLine2Y" (JR.asI ((<- JR.add (<- JR.getInherited this "MultiSelectPaintable" "y") (<- JR.call l_font "getHeight_0" #[]))))
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "clear_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
    JR.setField this "totalCharArray" (<- JR.call (<- JR.callInherited this "MultiSelectPaintable" "getPrimitiveLongUtil_0" #[]) "getCharArray_1" #[l_size])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_rtsLayer : JV := (<- JR.call l_list "get_1" #[l_index])
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "rootNameList") "contains_1" #[(<- JR.call l_rtsLayer "getRootName_0" #[])])) then
                let _ := (<- JR.call (<- JR.getField this "rootNameList") "add_1" #[(<- JR.call l_rtsLayer "getRootName_0" #[])])
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    let mut l_COMMA_SEP : JV := (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA_SEP")
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "rootNameList") "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_rootName : JV := (<- JR.call (<- JR.getField this "rootNameList") "get_1" #[l_index])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_rootName])
            if JR.truth (<- JR.ne l_index (JV.int 0)) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_COMMA_SEP])
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    JR.setField this "rootNamesString" (<- JR.call l_stringBuffer "toString_0" #[])
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "rootNameList") "clear_0" #[])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.getField this "backgroundColor_MultiSelectPaintable")])
    let _ := (<- JR.call l_graphics "drawRect_4" #[(<- JR.callInherited this "MultiSelectPaintable" "getX_0" #[]), (<- JR.getInherited this "MultiSelectPaintable" "y"), (<- JR.callInherited this "MultiSelectPaintable" "getWidth_0" #[]), (<- JR.callInherited this "MultiSelectPaintable" "getHeight_0" #[])])
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.callInherited this "MultiSelectPaintable" "getColor_0" #[])])
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.getField this "TOTAL"), (<- JR.getInherited this "MultiSelectPaintable" "textX"), (<- JR.getInherited this "MultiSelectPaintable" "y"), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawChars_6" #[(<- JR.getField this "totalCharArray"), (JV.int 0), (<- JR.call (<- JR.callInherited this "MultiSelectPaintable" "getPrimitiveLongUtil_0" #[]) "getCurrentTotalDigits_0" #[]), (<- JR.add (<- JR.getInherited this "MultiSelectPaintable" "textX") (<- JR.getField this "totalWidth")), (<- JR.getInherited this "MultiSelectPaintable" "y"), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.getField this "rootNamesString"), (<- JR.getInherited this "MultiSelectPaintable" "textX"), (<- JR.getField this "textLine2Y"), (JV.int 0)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "SelectionHudPaintable" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MultiSelectPaintable",
    javaName := "org.allbinary.game.layer.MultiSelectPaintable",
    super := "SelectionHudPaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("rootNameList", JV.null), ("totalCharArray", JV.null), ("rootNamesString", JV.null), ("TOTAL", JV.null), ("backgroundColor_MultiSelectPaintable", (JV.int 0)), ("totalWidth", (JV.int 0)), ("textLine2Y", (JV.int 0))],
    statics := #[],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("update_1", #["BasicArrayList"], false, m_update_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultiSelectPaintable


