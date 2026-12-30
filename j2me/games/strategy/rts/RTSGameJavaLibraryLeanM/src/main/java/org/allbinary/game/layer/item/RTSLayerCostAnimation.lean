-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayerCostAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "primitiveLongUtil" (<- JR.callStatic "PrimitiveLongUtil" "createPowerOfTen_1" #[(JV.int 10000)])
    JR.setField this "DOLLAR" (JV.str "$")
    JR.setField this "myFontProcessor" (<- JR.new "UpdateMyFontProcessor" #[this])
    JR.setField this "costString" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_CHAR_ARRAY")
    JR.setField this "fontHeight" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setField this "fontHeight" (JR.asI (<- JR.call l_font "getHeight_0" #[]))
    JR.setField this "adjustedCostX" (JR.asI (<- JR.call l_font "stringWidth_1" #[(<- JR.getField this "DOLLAR")]))
    JR.setField this "myFontProcessor" (<- JR.callStatic "MyFontProcessor" "getInstance_0" #[])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_onTechEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call this "update_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "onTechEvent"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "len" (JR.asI (JV.int 0))
    JR.setField this "costString" (<- JR.call (<- JR.getField this "primitiveLongUtil") "getCharArray_1" #[(<- JR.call (<- JR.getField this "layerInterfaceFactoryInterface") "getCost_0" #[])])
    JR.setField this "len" (JR.asI (<- JR.call (<- JR.getField this "primitiveLongUtil") "getCurrentTotalDigits_0" #[]))
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "myFontProcessor") "process_1" #[l_graphics])
    let _ := (<- JR.callSuper "Animation" this "paintXY_3" #[l_graphics, l_x, l_y])
    let mut l_adjustedCostY : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "image") "getHeight_0" #[]) (<- JR.getField this "fontHeight")))
    let mut l_xa : JV := (JR.asI (<- JR.add l_x (JV.int 2)))
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.getField this "DOLLAR"), l_xa, (<- JR.add l_y l_adjustedCostY), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawChars_6" #[(<- JR.getField this "costString"), (JV.int 0), (<- JR.getField this "len"), (<- JR.add l_x (<- JR.getField this "adjustedCostX")), (<- JR.add l_y l_adjustedCostY), (JV.int 0)])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_layerInterfaceFactoryInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Animation" this #[]
    let _ <- jfields this
    JR.setField this "image" l_image
    JR.setField this "layerInterfaceFactoryInterface" l_layerInterfaceFactoryInterface
    let _ := (<- JR.call this "update_0" #[])
    pure this

initialize JR.registerClass {
    name := "RTSLayerCostAnimation",
    javaName := "org.allbinary.game.layer.item.RTSLayerCostAnimation",
    super := "Animation",
    interfaces := #["TechEventListenerInterface", "UpdateMyFontInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("primitiveLongUtil", JV.null), ("DOLLAR", JV.null), ("image", JV.null), ("layerInterfaceFactoryInterface", JV.null), ("myFontProcessor", JV.null), ("costString", JV.null), ("len", (JV.int 0)), ("adjustedCostX", (JV.int 0)), ("fontHeight", (JV.int 0))],
    statics := #[],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onTechEvent_1", #["AllBinaryEventObject"], false, m_onTechEvent_1), 
        ("update_0", #[], false, m_update_0), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("jinit_2", #["J_javax_microedition_lcdui_Image", "CostLayerInterfaceFactoryInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayerCostAnimation


