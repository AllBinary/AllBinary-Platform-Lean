-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayerTextAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "myFontProcessor" (<- JR.new "UpdateMyFontProcessor" #[this])
    JR.setField this "fontHeight" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setField this "fontHeight" (JR.asI (<- JR.call l_font "getHeight_0" #[]))
    JR.setField this "myFontProcessor" (<- JR.callStatic "MyFontProcessor" "getInstance_0" #[])
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "myFontProcessor") "process_1" #[l_graphics])
    let _ := (<- JR.callSuper "Animation" this "paintXY_3" #[l_graphics, l_x, l_y])
    let mut l_adjustedCostY : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "image") "getHeight_0" #[]) (<- JR.getField this "fontHeight")))
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.getField this "text"), l_x, (<- JR.add l_y l_adjustedCostY), (JV.int 0)])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Animation" this #[]
    let _ <- jfields this
    JR.setField this "text" l_text
    JR.setField this "image" l_image
    pure this

initialize JR.registerClass {
    name := "RTSLayerTextAnimation",
    javaName := "org.allbinary.game.layer.item.RTSLayerTextAnimation",
    super := "Animation",
    interfaces := #["UpdateMyFontInterface"],
    isInterface := false,
    fields := #[("image", JV.null), ("text", JV.null), ("myFontProcessor", JV.null), ("fontHeight", (JV.int 0))],
    statics := #[],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("jinit_2", #["String", "Image"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayerTextAnimation


