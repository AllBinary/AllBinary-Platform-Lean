-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileAction

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "GenericProfileActionData" "NAME"), (<- JR.getField this "name")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toHashMap()")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getStatic "GenericProfileActionData" "NAME"), (<- JR.call this "toHashMap_0" #[])])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call (<- JR.call this "getGenericProfileActionScript_0" #[]) "toXmlNode_1" #[l_document])])
    return l_node


def m_getGenericProfileActionScript_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfileActionScript")


def m_setGenericProfileActionScript_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionScript : JV := (JR.arg jargs 0)
    JR.setField this "genericProfileActionScript" l_genericProfileActionScript
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionJPanel : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_actionNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "GenericProfileActionData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_actionNameNode JV.null) then
        JR.setField this "name" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_actionNameNode])
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "Profile Action Name Node Null")])
    let _ := (<- JR.call this "setGenericProfileActionScript_1" #[(<- JR.new "GenericProfileActionScript" #[(<- JR.getField this "genericProfileActionJPanel"), l_node])])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    let _ := (<- JR.call this "setGenericProfileActionScript_1" #[(<- JR.new "GenericProfileActionScript" #[(<- JR.getField this "genericProfileActionJPanel")])])
    pure this

initialize JR.registerClass {
    name := "GenericProfileAction",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("name", JV.null), ("genericProfileActionScript", JV.null), ("genericProfileActionJPanel", JV.null)],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("getGenericProfileActionScript_0", #[], false, m_getGenericProfileActionScript_0), 
        ("setGenericProfileActionScript_1", #["GenericProfileActionScript"], false, m_setGenericProfileActionScript_1), 
        ("jinit_2", #["GenericProfileActionJPanel", "Node"], false, jinit_2), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileAction


