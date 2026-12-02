-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayerEvent

def jfields (this : JV) : JM JV := do
    JR.setField this "rtsLayer" (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "RTSLayerEvent: \n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "RTSLayer: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getRtsLayer_0" #[]) "toString_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getRtsLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rtsLayer")


def m_setRtsLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    JR.setField this "rtsLayer" l_rtsLayer
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AllBinaryEventObject" this #[l_rtsLayer]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSLayerEvent",
    javaName := "org.allbinary.game.layer.RTSLayerEvent",
    super := "AllBinaryEventObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("rtsLayer", JV.null)],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("getRtsLayer_0", #[], false, m_getRtsLayer_0), 
        ("setRtsLayer_1", #["PathFindingLayerInterface"], false, m_setRtsLayer_1), 
        ("jinit_1", #["PathFindingLayerInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayerEvent


