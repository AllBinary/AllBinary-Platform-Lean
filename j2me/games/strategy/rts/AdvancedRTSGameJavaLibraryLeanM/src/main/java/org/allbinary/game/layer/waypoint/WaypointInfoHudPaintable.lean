-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointInfoHudPaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "rtsLayerP" (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "updateMeasurement_1" #[l_graphics])
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setField this "textLine2Y" (JR.asI ((<- JR.add (<- JR.getInherited this "WaypointInfoHudPaintable" "y") (<- JR.call l_font "getHeight_0" #[]))))
    pure JV.null


def m_updateSelectionInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (<- JR.getField this "rtsLayerP")
    let _ := (<- JR.callInherited this "WaypointInfoHudPaintable" "setName_1" #[(<- JR.call l_rtsLayer "getName_0" #[])])
    let _ := (<- JR.callInherited this "WaypointInfoHudPaintable" "setAnimationInterface_1" #[(<- JR.call l_rtsLayer "getVerticleBuildAnimationInterface_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "keyvalueDrawString") "update_1" #[(<- JR.call (<- JR.call l_rtsLayer "getParentLayer_0" #[]) "getName_0" #[])])
    pure JV.null


def m_setRtsLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    JR.setField this "rtsLayerP" l_rtsLayer
    pure JV.null


def m_getRtsLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rtsLayerP")


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getField this "keyvalueDrawString") "paint_2" #[l_graphics, (<- JR.getField this "textLine2Y")])
    let _ := (<- JR.call (<- JR.callInherited this "WaypointInfoHudPaintable" "getAnimationInterface_0" #[]) "paintXY_3" #[l_graphics, (<- JR.getInherited this "WaypointInfoHudPaintable" "imageX"), (<- JR.getInherited this "WaypointInfoHudPaintable" "y")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "SelectionHudPaintable" this #[]
    let _ <- jfields this
    JR.setField this "keyvalueDrawString" (<- JR.new "KeyValueDrawString" #[(JV.str "Owner: "), (<- JR.getInherited this "WaypointInfoHudPaintable" "textX")])
    pure this

initialize JR.registerClass {
    name := "WaypointInfoHudPaintable",
    javaName := "org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable",
    super := "SelectionHudPaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("keyvalueDrawString", JV.null), ("rtsLayerP", JV.null), ("textLine2Y", (JV.int 0))],
    statics := #[],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("updateSelectionInfo_0", #[], false, m_updateSelectionInfo_0), 
        ("setRtsLayer_1", #["RTSLayer"], false, m_setRtsLayer_1), 
        ("getRtsLayer_0", #[], false, m_getRtsLayer_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointInfoHudPaintable


