-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.workflow
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkFlowData

def jfields (this : JV) : JM JV := do
    JR.setField this "WORKFLOWS" (JV.str "WORKFLOWS")
    JR.setField this "WORKFLOW" (JV.str "WORKFLOW")
    JR.setField this "NAME" (JV.str "WORKFLOW_NAME")
    JR.setField this "DATA" (JV.str "WORKFLOW_DATA")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WorkFlowData" "instance" (<- JR.new "WorkFlowData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "WorkFlowData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkFlowData",
    javaName := "org.allbinary.logic.control.workflow.WorkFlowData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("WORKFLOWS", JV.null), ("WORKFLOW", JV.null), ("NAME", JV.null), ("DATA", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkFlowData


