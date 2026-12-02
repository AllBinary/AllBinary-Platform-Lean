-- Generated Code Do Not Modify
-- package org.allbinary.business.time.modified
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TimeLastModifiedView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED"), (<- JR.call (<- JR.call this "getTimeLastModified_0" #[]) "toString_0" #[])])


def m_getTimeLastModified_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeLastModified")


def m_setTimeLastModified_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeLastModified : JV := (JR.arg jargs 0)
    JR.setField this "timeLastModified" l_timeLastModified
    pure JV.null


def jinit_1_TimeLastModified (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeLastModified : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setTimeLastModified_1" #[l_timeLastModified])
    pure this


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setTimeLastModified_1" #[(<- JR.new "TimeLastModified" #[(<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_node])])])
    pure this

initialize JR.registerClass {
    name := "TimeLastModifiedView",
    javaName := "org.allbinary.business.time.modified.TimeLastModifiedView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("timeLastModified", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("getTimeLastModified_0", #[], false, m_getTimeLastModified_0), 
        ("setTimeLastModified_1", #["TimeLastModified"], false, m_setTimeLastModified_1), 
        ("jinit_1", #["TimeLastModified"], false, jinit_1_TimeLastModified), 
        ("jinit_1", #["Node"], false, jinit_1_Node)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TimeLastModifiedView


