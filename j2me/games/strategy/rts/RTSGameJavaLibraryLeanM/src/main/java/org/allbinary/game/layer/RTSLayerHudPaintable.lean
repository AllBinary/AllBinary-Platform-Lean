-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayerHudPaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "weaponProperties" (<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "getArrayInstance_0" #[])
    JR.setField this "rtsLayer" (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RTSLayerHudPaintable" "instance" (<- JR.new "RTSLayerHudPaintable" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RTSLayerHudPaintable" "instance")


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "updateMeasurement_1" #[l_graphics])
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setField this "fontHeight" (JR.asI (<- JR.call l_font "getHeight_0" #[]))
    JR.setField this "costY1" (JR.asI ((<- JR.add (<- JR.getInherited this "RTSLayerHudPaintable" "y") ((<- JR.mul ((<- JR.add (<- JR.alen (<- JR.getField this "weaponProperties")) (JV.int 1))) (<- JR.getField this "fontHeight"))))))
    if JR.truth (JR.not (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[])) then
        JR.setField this "costY" (JR.asI (<- JR.getField this "costY1"))
        pure ()
    else
        JR.setField this "costY" (JR.asI ((<- JR.add (<- JR.getInherited this "RTSLayerHudPaintable" "y") ((<- JR.mul ((<- JR.add (<- JR.alen (<- JR.getField this "weaponProperties")) (JV.int 2))) (<- JR.getField this "fontHeight"))))))
        pure ()
    pure JV.null


def m_updateSelectionInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "RTSLayerHudPaintable" "setName_1" #[(<- JR.call (<- JR.call this "getRtsLayer_0" #[]) "getName_0" #[])])
    let mut l_partInterface : JV := (<- JR.aget (<- JR.call (<- JR.call this "getRtsLayer_0" #[]) "getPartInterfaceArray_0" #[]) (JV.int 0))
    JR.setField this "weaponProperties" (<- JR.call (<- JR.call l_partInterface "getWeaponProperties_0" #[]) "toStringArray_0" #[])
    JR.setInherited this "RTSLayerHudPaintable" "myFontProcessor" (<- JR.getInherited this "RTSLayerHudPaintable" "updateMyFontProcessor")
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "paint_1" #[l_graphics])
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "weaponProperties")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.aget (<- JR.getField this "weaponProperties") l_index), (<- JR.getInherited this "RTSLayerHudPaintable" "textX"), (<- JR.add (<- JR.getInherited this "RTSLayerHudPaintable" "y") ((<- JR.mul ((<- JR.add l_index (JV.int 1))) (<- JR.getField this "fontHeight")))), (JV.int 0)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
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
    name := "RTSLayerHudPaintable",
    javaName := "org.allbinary.game.layer.RTSLayerHudPaintable",
    super := "SelectionHudPaintable",
    interfaces := #["UpdateMyFontInterface"],
    isInterface := false,
    fields := #[("weaponProperties", JV.null), ("rtsLayer", JV.null), ("costY", (JV.int 0)), ("costY1", (JV.int 0)), ("fontHeight", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("updateSelectionInfo_0", #[], false, m_updateSelectionInfo_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("setRtsLayer_1", #["RTSLayer"], false, m_setRtsLayer_1), 
        ("getRtsLayer_0", #[], false, m_getRtsLayer_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayerHudPaintable


