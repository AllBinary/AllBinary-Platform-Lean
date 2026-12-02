-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSGameLayerPositionFinder

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RTSGameLayerPositionFinder" "instance" (<- JR.new "RTSGameLayerPositionFinder" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RTSGameLayerPositionFinder" "instance")


def m_getLayerInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[]) "getLayerInterface_1" #[l_geographicMapCellPosition])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSGameLayerPositionFinder",
    javaName := "org.allbinary.game.input.RTSGameLayerPositionFinder",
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

end jclass_RTSGameLayerPositionFinder


