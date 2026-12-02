-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointPathRunnableBase

def jfields (this : JV) : JM JV := do
    JR.setField this "layerDistanceUtil" (<- JR.callStatic "LayerDistanceUtil" "getInstance_0" #[])
    JR.setField this "pathFindingLayer" (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")
    JR.setField this "targetPathFindingLayer" (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")
    JR.setField this "priorityP" (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "runningP")


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isRunning : JV := (JR.arg jargs 0)
    JR.setField this "runningP" l_isRunning
    pure JV.null


def m_setThread_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_thread : JV := (JR.arg jargs 0)
    pure JV.null


def m_setTargetLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_waypointLayer : JV := (JR.arg jargs 0)
    JR.setField this "targetPathFindingLayer" l_waypointLayer
    let _ := (<- JR.call this "setPriority_0" #[])
    pure JV.null


def m_setPriority_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayer : JV := (<- JR.getField this "pathFindingLayer")
    let mut l_targetLayer : JV := (<- JR.getField this "targetPathFindingLayer")
    if JR.truth (<- JR.ne l_targetLayer JV.null) then
        let mut l_distance : JV := (JR.asI (<- JR.call (<- JR.getField this "layerDistanceUtil") "getDistance_2" #[l_targetLayer, l_pathFindingLayer]))
        let mut l_distanceCategory : JV := (JR.asI (<- JR.div l_distance (JV.int 70)))
        JR.setField this "priorityP" (JR.asI l_distanceCategory)
        pure ()
    pure JV.null


def m_getTargetLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "targetPathFindingLayer")


def m_setUnitLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unitLayer : JV := (JR.arg jargs 0)
    JR.setField this "pathFindingLayer" l_unitLayer
    pure JV.null


def m_getPriority_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "priorityP"))


def m_isDone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WaypointPathRunnableBase",
    javaName := "org.allbinary.game.layer.WaypointPathRunnableBase",
    super := "Object",
    interfaces := #["RunnableInterface", "PriorityRunnable"],
    isInterface := false,
    fields := #[("layerDistanceUtil", JV.null), ("pathFindingLayer", JV.null), ("targetPathFindingLayer", JV.null), ("priorityP", (JV.int 0)), ("runningP", (JV.bool false))],
    statics := #[],
    methods := #[
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("setThread_1", #["Thread"], false, m_setThread_1), 
        ("setTargetLayer_1", #["PathFindingLayerInterface"], false, m_setTargetLayer_1), 
        ("setPriority_0", #[], false, m_setPriority_0), 
        ("getTargetLayer_0", #[], false, m_getTargetLayer_0), 
        ("setUnitLayer_1", #["PathFindingLayerInterface"], false, m_setUnitLayer_1), 
        ("getPriority_0", #[], false, m_getPriority_0), 
        ("isDone_0", #[], false, m_isDone_0), 
        ("run_0", #[], false, m_run_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointPathRunnableBase


