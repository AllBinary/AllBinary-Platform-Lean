-- Generated Code Do Not Modify
-- package org.allbinary.business.time.created
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TimeCreatedView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED"), (<- JR.call (<- JR.call this "getTimeCreated_0" #[]) "toString_0" #[])])


def m_getTimeCreated_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeCreated")


def m_setTimeCreated_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeCreated : JV := (JR.arg jargs 0)
    JR.setField this "timeCreated" l_timeCreated
    pure JV.null


def jinit_1_TimeCreated (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeCreated : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setTimeCreated_1" #[l_timeCreated])
    pure this


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setTimeCreated_1" #[(<- JR.new "TimeCreated" #[(<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_node])])])
    pure this

initialize JR.registerClass {
    name := "TimeCreatedView",
    javaName := "org.allbinary.business.time.created.TimeCreatedView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("timeCreated", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("getTimeCreated_0", #[], false, m_getTimeCreated_0), 
        ("setTimeCreated_1", #["TimeCreated"], false, m_setTimeCreated_1), 
        ("jinit_1", #["TimeCreated"], false, jinit_1_TimeCreated), 
        ("jinit_1", #["Node"], false, jinit_1_Node)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TimeCreatedView


