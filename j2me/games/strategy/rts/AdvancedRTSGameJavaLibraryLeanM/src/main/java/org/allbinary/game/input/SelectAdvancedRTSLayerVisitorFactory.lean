-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SelectAdvancedRTSLayerVisitorFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SelectAdvancedRTSLayerVisitorFactory" "instance" (<- JR.new "SelectAdvancedRTSLayerVisitorFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SelectAdvancedRTSLayerVisitorFactory" "instance")


def m_create_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedRTSLayersPlayerGameInput : JV := (JR.arg jargs 0)
    return (<- JR.new "SelectAdvancedRTSLayerVisitor" #[l_selectedRTSLayersPlayerGameInput])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SelectAdvancedRTSLayerVisitorFactory",
    javaName := "org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory",
    super := "Object",
    interfaces := #["SelectRTSLayerVisitorFactoryInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("create_1", #["SelectedRTSLayersPlayerGameInput"], false, m_create_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SelectAdvancedRTSLayerVisitorFactory


