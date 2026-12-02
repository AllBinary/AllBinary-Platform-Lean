-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayerCompositePaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "upgradeCost" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "downGradeCost" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "UPGRADE" (JV.str "Up: $")
    JR.setField this "DOWNGRADE" (JV.str "Down: $-")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_rtsLayer "isUpgradeable_0" #[]) then
        let _ := (<- JR.call this "setUpgradeCost_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "UPGRADE")]) "appendint_1" #[(JR.toI (<- JR.call l_rtsLayer "getUpgradeCost_0" #[]))]) "toString_0" #[])])
        pure ()
    else
        let _ := (<- JR.call this "setUpgradeCost_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        pure ()
    if JR.truth (<- JR.call l_rtsLayer "isDowngradeable_0" #[]) then
        let _ := (<- JR.call this "setDownGradeCost_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "DOWNGRADE")]) "appendint_1" #[(<- JR.call l_rtsLayer "getDowngradeCost_0" #[])]) "toString_0" #[])])
        pure ()
    else
        let _ := (<- JR.call this "setDownGradeCost_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        pure ()
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.call this "getDownGradeCost_0" #[]), (<- JR.getField (<- JR.getField this "upgradableRTSLayerHudPaintable") "textX"), (<- JR.getField (<- JR.getField this "upgradableRTSLayerHudPaintable") "costY1"), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.call this "getUpgradeCost_0" #[]), (<- JR.getField (<- JR.getField this "upgradableRTSLayerHudPaintable") "textX"), (<- JR.getField (<- JR.getField this "upgradableRTSLayerHudPaintable") "costY"), (JV.int 0)])
    pure JV.null


def m_setUpgradeCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_upgradeCost : JV := (JR.arg jargs 0)
    JR.setField this "upgradeCost" l_upgradeCost
    pure JV.null


def m_getUpgradeCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "upgradeCost")


def m_setDownGradeCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_downGradeCost : JV := (JR.arg jargs 0)
    JR.setField this "downGradeCost" l_downGradeCost
    pure JV.null


def m_getDownGradeCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "downGradeCost")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_upgradableRTSLayerHudPaintable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Paintable" this #[]
    let _ <- jfields this
    JR.setField this "upgradableRTSLayerHudPaintable" l_upgradableRTSLayerHudPaintable
    pure this

initialize JR.registerClass {
    name := "RTSLayerCompositePaintable",
    javaName := "org.allbinary.game.layer.RTSLayerCompositePaintable",
    super := "Paintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("upgradeCost", JV.null), ("downGradeCost", JV.null), ("UPGRADE", JV.null), ("DOWNGRADE", JV.null), ("upgradableRTSLayerHudPaintable", JV.null)],
    statics := #[],
    methods := #[
        ("update_1", #["RTSLayer"], false, m_update_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("setUpgradeCost_1", #["String"], false, m_setUpgradeCost_1), 
        ("getUpgradeCost_0", #[], false, m_getUpgradeCost_0), 
        ("setDownGradeCost_1", #["String"], false, m_setDownGradeCost_1), 
        ("getDownGradeCost_0", #[], false, m_getDownGradeCost_0), 
        ("jinit_1", #["UpgradableRTSLayerHudPaintable"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayerCompositePaintable


