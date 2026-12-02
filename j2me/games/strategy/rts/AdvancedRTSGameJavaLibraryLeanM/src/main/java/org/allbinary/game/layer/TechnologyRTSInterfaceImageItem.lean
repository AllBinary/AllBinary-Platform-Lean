-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TechnologyRTSInterfaceImageItem

def jfields (this : JV) : JM JV := do
    JR.setField this "primitiveLongUtil" (<- JR.callStatic "PrimitiveLongUtil" "createPowerOfTen_1" #[(JV.int 10000)])
    JR.setField this "LEVEL" (JV.str "Level")
    JR.setField this "COST" (JV.str "Cost")
    JR.setField this "DOLLAR" (JV.str "$")
    JR.setField this "myFontProcessor" (<- JR.new "UpdateMyFontProcessor" #[this])
    JR.setField this "costString" (<- JR.call (<- JR.callStatic "CharArrayFactory" "getInstance_0" #[]) "getZeroCharArray_0" #[])
    JR.setField this "levelString" (<- JR.call (<- JR.callStatic "CharArrayFactory" "getInstance_0" #[]) "getZeroCharArray_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    let mut l_fontHeight : JV := (JR.asI (<- JR.call l_font "getHeight_0" #[]))
    let mut l_imageHeight : JV := (JR.asI (JV.int 0))
    let mut l_image : JV := (<- JR.callInherited this "TechnologyRTSInterfaceImageItem" "getImage_0" #[])
    if JR.truth (<- JR.ne l_image (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
        l_imageHeight := (JR.asI (<- JR.call l_image "getHeight_0" #[]))
        pure ()
    JR.setField this "adjustedCostLabelY" (JR.asI (<- JR.sub (<- JR.add (JR.neg (<- JR.getInherited this "TechnologyRTSInterfaceImageItem" "yOffset")) l_imageHeight) ((<- JR.mul (JV.int 3) l_fontHeight))))
    JR.setField this "adjustedCostY" (JR.asI (<- JR.sub (<- JR.add (JR.neg (<- JR.getInherited this "TechnologyRTSInterfaceImageItem" "yOffset")) l_imageHeight) ((<- JR.mul (JV.int 2) l_fontHeight))))
    JR.setField this "adjustedCostX" (JR.asI (<- JR.add (JV.int 2) ((<- JR.mul (<- JR.call (<- JR.getField this "DOLLAR") "length_0" #[]) ((<- JR.sub l_fontHeight (JV.int 1)))))))
    JR.setField this "adjustedLevelY" (JR.asI (<- JR.sub (<- JR.add (JR.neg (<- JR.getInherited this "TechnologyRTSInterfaceImageItem" "yOffset")) l_imageHeight) l_fontHeight))
    JR.setField this "adjustedLevelX" (JR.asI (<- JR.add (JV.int 2) ((<- JR.mul (<- JR.call (<- JR.getField this "LEVEL") "length_0" #[]) ((<- JR.sub l_fontHeight (JV.int 1)))))))
    JR.setField this "myFontProcessor" (<- JR.callStatic "MyFontProcessor" "getInstance_0" #[])
    pure JV.null


def m_getRtsInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rtsInterface")


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "costString" (<- JR.call (<- JR.getField this "primitiveLongUtil") "getCharArray_1" #[(<- JR.call (<- JR.call this "getRtsInterface_0" #[]) "getUpgradeCost_0" #[])])
    JR.setField this "levelString" (<- JR.call (<- JR.getField this "primitiveLongUtil") "getCharArray_1" #[(<- JR.call (<- JR.call this "getRtsInterface_0" #[]) "getLevel_0" #[])])
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "myFontProcessor") "process_1" #[l_graphics])
    let _ := (<- JR.callSuper "ABCustomImageItem" this "paintXY_3" #[l_graphics, l_x, l_y])
    let mut l_xa : JV := (JR.asI (<- JR.add l_x (JV.int 2)))
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.getField this "COST"), l_xa, (<- JR.add l_y (<- JR.getField this "adjustedCostLabelY")), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.getField this "DOLLAR"), l_xa, (<- JR.add l_y (<- JR.getField this "adjustedCostY")), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawChars_6" #[(<- JR.getField this "costString"), (JV.int 0), (<- JR.getField this "costLength"), (<- JR.add l_x (<- JR.getField this "adjustedCostX")), (<- JR.add l_y (<- JR.getField this "adjustedCostY")), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.getField this "LEVEL"), l_xa, (<- JR.add l_y (<- JR.getField this "adjustedLevelY")), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawChars_6" #[(<- JR.getField this "levelString"), (JV.int 0), (<- JR.getField this "levelLength"), (<- JR.add l_x (<- JR.getField this "adjustedLevelX")), (<- JR.add l_y (<- JR.getField this "adjustedLevelY")), (JV.int 0)])
    pure JV.null


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_img : JV := (JR.arg jargs 1)
    let mut l_layout : JV := (JR.asI (JR.arg jargs 2))
    let mut l_altText : JV := (JR.arg jargs 3)
    let mut l_basicColor : JV := (JR.arg jargs 4)
    let mut l_rtsInterface : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "ABCustomImageItem" this #[l_label, l_img, l_layout, l_altText, l_basicColor, (JV.int 0)]
    let _ <- jfields this
    JR.setField this "rtsInterface" l_rtsInterface
    let _ := (<- JR.call this "update_0" #[])
    pure this

initialize JR.registerClass {
    name := "TechnologyRTSInterfaceImageItem",
    javaName := "org.allbinary.game.layer.TechnologyRTSInterfaceImageItem",
    super := "ABCustomImageItem",
    interfaces := #["UpdateMyFontInterface"],
    isInterface := false,
    fields := #[("rtsInterface", JV.null), ("primitiveLongUtil", JV.null), ("LEVEL", JV.null), ("COST", JV.null), ("DOLLAR", JV.null), ("myFontProcessor", JV.null), ("costString", JV.null), ("costLength", (JV.int 0)), ("levelString", JV.null), ("levelLength", (JV.int 0)), ("adjustedCostLabelY", (JV.int 0)), ("adjustedCostX", (JV.int 0)), ("adjustedCostY", (JV.int 0)), ("adjustedLevelX", (JV.int 0)), ("adjustedLevelY", (JV.int 0))],
    statics := #[],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("getRtsInterface_0", #[], false, m_getRtsInterface_0), 
        ("update_0", #[], false, m_update_0), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("jinit_6", #["String", "Image", "int", "String", "BasicColor", "RTSInterface"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TechnologyRTSInterfaceImageItem


