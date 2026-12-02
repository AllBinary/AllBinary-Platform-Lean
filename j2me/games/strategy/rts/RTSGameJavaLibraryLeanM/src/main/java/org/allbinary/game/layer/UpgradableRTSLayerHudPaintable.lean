-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UpgradableRTSLayerHudPaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "PERCENT" (JV.str "%")
    JR.setField this "rtsLayer" (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
    JR.setField this "percentCompleteArray" (<- JR.call (<- JR.callStatic "CharArrayFactory" "getInstance_0" #[]) "getZeroCharArray_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UpgradableRTSLayerHudPaintable" "instance" (<- JR.new "UpgradableRTSLayerHudPaintable" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "UpgradableRTSLayerHudPaintable" "instance")


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "updateMeasurement_1" #[l_graphics])
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setField this "charHeight" (JR.asI (<- JR.call l_font "getHeight_0" #[]))
    JR.setField this "charWidth" (JR.asI (<- JR.callStatic "MyFontProcessor" "defaultCharWidth_1" #[l_font]))
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "update_0" #[])
    let mut l_commonButtons : JV := (<- JR.callStatic "CommonButtons" "getInstance_0" #[])
    JR.setField this "costY" (JR.asI ((<- JR.add (<- JR.getInherited this "UpgradableRTSLayerHudPaintable" "y") (<- JR.getField l_commonButtons "STANDARD_BUTTON_SIZE"))))
    JR.setField this "costY1" (JR.asI ((<- JR.sub (<- JR.add (<- JR.getInherited this "UpgradableRTSLayerHudPaintable" "y") (<- JR.getField l_commonButtons "STANDARD_BUTTON_SIZE")) (<- JR.getField this "charHeight"))))
    JR.setField this "percentCompleteX2" (JR.asI (<- JR.sub (<- JR.add (<- JR.getInherited this "UpgradableRTSLayerHudPaintable" "imageX") (<- JR.getField l_commonButtons "STANDARD_BUTTON_SIZE")) (<- JR.getField this "charWidth")))
    let mut l_displayInfoSingleton : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    if JR.truth (<- JR.gt (<- JR.call l_displayInfoSingleton "getLastWidth_0" #[]) (JV.int 320)) then
        JR.setField this "rtsLayerCompositePaintableLateInit" (<- JR.new "UpgradableWideRTSLayerPaintable" #[this])
        pure ()
    else
        JR.setField this "rtsLayerCompositePaintableLateInit" (<- JR.new "RTSLayerCompositePaintable" #[this])
        pure ()
    pure JV.null


def m_updateSelectionInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (<- JR.call this "getRtsLayer_0" #[])
    let _ := (<- JR.call (<- JR.getField this "rtsLayerCompositePaintableLateInit") "update_1" #[l_rtsLayer])
    let _ := (<- JR.callInherited this "UpgradableRTSLayerHudPaintable" "setAnimationInterface_1" #[(<- JR.call l_rtsLayer "getVerticleBuildAnimationInterface_0" #[])])
    let _ := (<- JR.callInherited this "UpgradableRTSLayerHudPaintable" "setName_1" #[(<- JR.call l_rtsLayer "getName_0" #[])])
    pure JV.null


def m_updateInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (<- JR.call this "getRtsLayer_0" #[])
    JR.setField this "percentComplete" (JR.asI (<- JR.call l_rtsLayer "getPercentComplete_0" #[]))
    if JR.truth (<- JR.lt (<- JR.getField this "percentComplete") (JV.int 10)) then
        JR.setField this "percentCompleteX" (JR.asI (JV.int 32))
        pure ()
    else
        if JR.truth (<- JR.lt (<- JR.getField this "percentComplete") (JV.int 100)) then
            JR.setField this "percentCompleteX" (JR.asI (JV.int 24))
            pure ()
        else
            JR.setField this "percentCompleteX" (JR.asI (JV.int 16))
            pure ()
    JR.setField this "percentCompleteArray" (<- JR.call (<- JR.callInherited this "UpgradableRTSLayerHudPaintable" "getPrimitiveLongUtil_0" #[]) "getCharArray_1" #[(<- JR.getField this "percentComplete")])
    JR.setField this "currentTotalDigits" (JR.asI (<- JR.call (<- JR.callInherited this "UpgradableRTSLayerHudPaintable" "getPrimitiveLongUtil_0" #[]) "getCurrentTotalDigits_0" #[]))
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getField this "rtsLayerCompositePaintableLateInit") "paint_1" #[l_graphics])
    let _ := (<- JR.call l_graphics "drawChars_6" #[(<- JR.getField this "percentCompleteArray"), (JV.int 0), (<- JR.getField this "currentTotalDigits"), (<- JR.add (<- JR.getInherited this "UpgradableRTSLayerHudPaintable" "imageX") (<- JR.getField this "percentCompleteX")), (<- JR.getField this "costY"), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.getField this "PERCENT"), (<- JR.getField this "percentCompleteX2"), (<- JR.getField this "costY"), (JV.int 0)])
    let _ := (<- JR.call (<- JR.callInherited this "UpgradableRTSLayerHudPaintable" "getAnimationInterface_0" #[]) "paintXY_3" #[l_graphics, (<- JR.getInherited this "UpgradableRTSLayerHudPaintable" "imageX"), (<- JR.getInherited this "UpgradableRTSLayerHudPaintable" "y")])
    pure JV.null


def m_setRtsLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    JR.setField this "rtsLayer" l_rtsLayer
    pure JV.null


def m_getRtsLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rtsLayer")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "SelectionHudPaintable" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UpgradableRTSLayerHudPaintable",
    javaName := "org.allbinary.game.layer.UpgradableRTSLayerHudPaintable",
    super := "SelectionHudPaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("PERCENT", JV.null), ("rtsLayer", JV.null), ("costY", (JV.int 0)), ("costY1", (JV.int 0)), ("percentCompleteX2", (JV.int 0)), ("rtsLayerCompositePaintableLateInit", JV.null), ("charHeight", (JV.int 0)), ("charWidth", (JV.int 0)), ("percentComplete", (JV.int 0)), ("percentCompleteX", (JV.int 0)), ("percentCompleteArray", JV.null), ("currentTotalDigits", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("update_0", #[], false, m_update_0), 
        ("updateSelectionInfo_0", #[], false, m_updateSelectionInfo_0), 
        ("updateInfo_0", #[], false, m_updateInfo_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("setRtsLayer_1", #["RTSLayer"], false, m_setRtsLayer_1), 
        ("getRtsLayer_0", #[], false, m_getRtsLayer_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UpgradableRTSLayerHudPaintable


