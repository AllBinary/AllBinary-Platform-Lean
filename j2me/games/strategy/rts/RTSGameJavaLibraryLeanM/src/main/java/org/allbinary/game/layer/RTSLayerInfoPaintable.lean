-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayerInfoPaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "initUpdatePaintable" (<- JR.callStatic "NullInitUpdatePaintable" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "initUpdatePaintable") "update_0" #[])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "initUpdatePaintable") "paint_1" #[l_graphics])
    pure JV.null


def m_updateRTSLayerInfoInit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hudPaintable : JV := (JR.arg jargs 0)
    JR.setField this "initUpdatePaintable" l_hudPaintable
    pure JV.null


def m_updateRTSLayerInfoSelection_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hudPaintable : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_hudPaintable "updateSelectionInfo_0" #[])
    JR.setField this "initUpdatePaintable" l_hudPaintable
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "InitUpdatePaintable" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSLayerInfoPaintable",
    javaName := "org.allbinary.game.layer.RTSLayerInfoPaintable",
    super := "InitUpdatePaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("initUpdatePaintable", JV.null)],
    statics := #[],
    methods := #[
        ("update_0", #[], false, m_update_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("updateRTSLayerInfoInit_1", #["InitUpdatePaintable"], false, m_updateRTSLayerInfoInit_1), 
        ("updateRTSLayerInfoSelection_1", #["SelectionHudPaintable"], false, m_updateRTSLayerInfoSelection_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayerInfoPaintable


