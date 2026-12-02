-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log.config
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogConfig

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_isEnabled_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isEnabled")


def m_enable_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "isEnabled" (JV.bool true)
    pure JV.null


def m_disable_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "isEnabled" (JV.bool false)
    pure JV.null


def m_getDescription_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "description")


def m_getFileName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "fileName")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "name" l_value
    pure JV.null


def m_setDescription_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "description" l_value
    pure JV.null


def m_setPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "path" l_value
    pure JV.null


def m_setFileName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "fileName" l_value
    pure JV.null


def m_getTypeVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logKeyVector : JV := (<- JR.new "BasicArrayListD" #[])
    return l_logKeyVector


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aName : JV := (JR.arg jargs 0)
    let mut l_aDescription : JV := (JR.arg jargs 1)
    let mut l_aPath : JV := (JR.arg jargs 2)
    let mut l_aFileName : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "isEnabled" (JV.bool false)
    JR.setField this "name" l_aName
    JR.setField this "description" l_aDescription
    JR.setField this "path" l_aPath
    JR.setField this "fileName" l_aFileName
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_enabledValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE"), (<- JR.call l_node "getChildNodes_0" #[])])
    let mut l_isEnabledString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_enabledValueNode])
    JR.setField this "isEnabled" (<- JR.call (<- JR.callStatic "BooleanUtil" "getInstance_0" #[]) "getFromString_1" #[l_isEnabledString])
    let mut l_logConfigData : JV := (<- JR.callStatic "LogConfigData" "getInstance_0" #[])
    let mut l_nameValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_logConfigData "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "name" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_nameValueNode])
    let mut l_descriptionValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_logConfigData "DESCRIPTION"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "description" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_descriptionValueNode])
    let mut l_fileValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_logConfigData "FILE"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "fileName" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_fileValueNode])
    pure this

initialize JR.registerClass {
    name := "LogConfig",
    javaName := "org.allbinary.logic.communication.log.config.LogConfig",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("isEnabled", (JV.bool false)), ("name", JV.null), ("description", JV.null), ("path", JV.null), ("fileName", JV.null)],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("isEnabled_0", #[], false, m_isEnabled_0), 
        ("enable_0", #[], false, m_enable_0), 
        ("disable_0", #[], false, m_disable_0), 
        ("getDescription_0", #[], false, m_getDescription_0), 
        ("getFileName_0", #[], false, m_getFileName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("setDescription_1", #["String"], false, m_setDescription_1), 
        ("setPath_1", #["String"], false, m_setPath_1), 
        ("setFileName_1", #["String"], false, m_setFileName_1), 
        ("getTypeVector_0", #[], false, m_getTypeVector_0), 
        ("jinit_4", #["String", "String", "String", "String"], false, jinit_4), 
        ("jinit_1", #["Node"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogConfig


