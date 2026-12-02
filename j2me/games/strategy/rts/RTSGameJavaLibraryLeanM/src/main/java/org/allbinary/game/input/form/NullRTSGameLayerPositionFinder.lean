-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullRTSGameLayerPositionFinder

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullRTSGameLayerPositionFinder" "instance" (<- JR.new "NullRTSGameLayerPositionFinder" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "NullRTSGameLayerPositionFinder" "instance")


def m_getLayerInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (<- JR.call (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[]) "getLayerInterface_1" #[l_geographicMapCellPosition])
    return l_layerInterface


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullRTSGameLayerPositionFinder",
    javaName := "org.allbinary.game.input.form.NullRTSGameLayerPositionFinder",
    super := "Object",
    interfaces := #["LayerPositionFinderInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getLayerInterface_1", #["GeographicMapCellPosition"], false, m_getLayerInterface_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullRTSGameLayerPositionFinder


