-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfile

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getGenericProfileDataWorkerTypeVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "vector")


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileDataWorkerType : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "vector") "contains_1" #[l_genericProfileDataWorkerType])) then
        let _ := (<- JR.call (<- JR.getField this "vector") "add_1" #[l_genericProfileDataWorkerType])
        pure ()
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileDataWorkerType : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "vector") "remove_1" #[l_genericProfileDataWorkerType])
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getStatic "GenericProfileData" "NAME"), (<- JR.getField this "name")])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "vector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_genericProfileDataWorkerType : JV := (<- JR.call (<- JR.getField this "vector") "get_1" #[l_index])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_genericProfileDataWorkerType "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_getGenericProfileActions_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfileActions")


def m_setGenericProfileActions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActions : JV := (JR.arg jargs 0)
    JR.setField this "genericProfileActions" l_genericProfileActions
    pure JV.null


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[(<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_node])])
    JR.setField this "vector" (<- JR.new "BasicArrayListD" #[])
    let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Name: ") (<- JR.call this "getName_0" #[])) (JV.str " Child Nodes: ")) (<- JR.call l_nodeList "getLength_0" #[])), this, (JV.str "Contructor")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_profileNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_profileNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "GenericProfileDataWorkerData" "NAME")]) (JV.int 0)) then
                let mut l_genericProfileDataWorkerType : JV := (<- JR.callStatic "GenericProfileDataWorkerType" "getInstance_1" #[l_profileNode])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Adding GenericProfileDataWorkerType: ") (<- JR.call l_genericProfileDataWorkerType "toString_0" #[])), this, (JV.str "Contructor")])
                let _ := (<- JR.call (<- JR.getField this "vector") "add_1" #[l_genericProfileDataWorkerType])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[l_name])
    JR.setField this "vector" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "GenericProfile",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("name", JV.null), ("vector", JV.null), ("genericProfileActions", JV.null)],
    statics := #[],
    methods := #[
        ("getGenericProfileDataWorkerTypeVector_0", #[], false, m_getGenericProfileDataWorkerTypeVector_0), 
        ("add_1", #["GenericProfileDataWorkerType"], false, m_add_1), 
        ("remove_1", #["GenericProfileDataWorkerType"], false, m_remove_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("getGenericProfileActions_0", #[], false, m_getGenericProfileActions_0), 
        ("setGenericProfileActions_1", #["GenericProfileActions"], false, m_setGenericProfileActions_1), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["String"], false, jinit_1_String)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfile


