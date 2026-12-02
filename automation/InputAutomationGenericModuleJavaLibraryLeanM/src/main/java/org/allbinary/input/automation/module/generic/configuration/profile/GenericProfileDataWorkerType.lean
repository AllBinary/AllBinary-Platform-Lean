-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileDataWorkerType

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GenericProfileDataWorkerType" "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    JR.setStatic "GenericProfileDataWorkerType" "SAVED_CAPTURE" (<- JR.getStatic "SavedCaptureGenericProfileDataWorkerType" "SAVED_CAPTURE")
    JR.setStatic "GenericProfileDataWorkerType" "SCREEN_CAPTURE" (<- JR.new "GenericProfileDataWorkerType" #[(<- JR.concat (JV.str "Screen ") (<- JR.call (<- JR.getStatic "InputImageType" "CAPTURE") "getName_0" #[]))])
    JR.setStatic "GenericProfileDataWorkerType" "COMPARISON" (<- JR.new "GenericProfileDataWorkerType" #[(<- JR.call (<- JR.getStatic "InputImageType" "COMPARISON") "getName_0" #[])])
    JR.setStatic "GenericProfileDataWorkerType" "MOTION" (<- JR.new "GenericProfileDataWorkerType" #[(<- JR.call (<- JR.getStatic "InputImageType" "MOTION") "getName_0" #[])])
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getStatic "GenericProfileDataWorkerData" "NAME"), (<- JR.getField this "name")])
    return l_node


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (JV.str "GenericProfileDataWorkerType: ") (<- JR.call this "getName_0" #[]))


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_name : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_node])
    return (<- JR.call (<- JR.getStatic "GenericProfileDataWorkerType" "hashMap") "get_1" #[l_name])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[l_name])
    let _ := (<- JR.call (<- JR.getStatic "GenericProfileDataWorkerType" "hashMap") "put_2" #[(<- JR.call this "getName_0" #[]), this])
    pure this

initialize JR.registerClass {
    name := "GenericProfileDataWorkerType",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType",
    super := "Object",
    interfaces := #["GenericProfileDataWorkerTypeInterface"],
    isInterface := false,
    fields := #[("name", JV.null)],
    statics := #[("hashMap", JV.null), ("SAVED_CAPTURE", JV.null), ("SCREEN_CAPTURE", JV.null), ("COMPARISON", JV.null), ("MOTION", JV.null)],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("getInstance_1", #["Node"], true, m_getInstance_1), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileDataWorkerType


