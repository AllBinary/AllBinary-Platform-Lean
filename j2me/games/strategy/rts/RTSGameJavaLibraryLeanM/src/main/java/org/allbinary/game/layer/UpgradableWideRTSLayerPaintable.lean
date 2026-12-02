-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UpgradableWideRTSLayerPaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "cost" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSLayerCompositePaintable" this "update_1" #[l_rtsLayer])
    let _ := (<- JR.call this "setCost_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.callInherited this "UpgradableWideRTSLayerPaintable" "getUpgradeCost_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.callInherited this "UpgradableWideRTSLayerPaintable" "getDownGradeCost_0" #[])]) "toString_0" #[])])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.call this "getCost_0" #[]), (<- JR.getField (<- JR.getInherited this "UpgradableWideRTSLayerPaintable" "upgradableRTSLayerHudPaintable") "textX"), (<- JR.getField (<- JR.getInherited this "UpgradableWideRTSLayerPaintable" "upgradableRTSLayerHudPaintable") "costY"), (JV.int 0)])
    pure JV.null


def m_setCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cost : JV := (JR.arg jargs 0)
    JR.setField this "cost" l_cost
    pure JV.null


def m_getCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "cost")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_upgradableRTSLayerHudPaintable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "RTSLayerCompositePaintable" this #[l_upgradableRTSLayerHudPaintable]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UpgradableWideRTSLayerPaintable",
    javaName := "org.allbinary.game.layer.UpgradableWideRTSLayerPaintable",
    super := "RTSLayerCompositePaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("cost", JV.null)],
    statics := #[],
    methods := #[
        ("update_1", #["RTSLayer"], false, m_update_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("setCost_1", #["String"], false, m_setCost_1), 
        ("getCost_0", #[], false, m_getCost_0), 
        ("jinit_1", #["UpgradableRTSLayerHudPaintable"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UpgradableWideRTSLayerPaintable


