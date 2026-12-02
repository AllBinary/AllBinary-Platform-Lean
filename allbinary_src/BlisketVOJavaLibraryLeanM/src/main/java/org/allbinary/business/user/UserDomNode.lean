-- Generated Code Do Not Modify
-- package org.allbinary.business.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserDomNode

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_EMPTY_STRING : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "dataMappingInterface") "toHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_EMPTY_STRING])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENCRYPTION"), l_EMPTY_STRING])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "UserData" "PASSWORD"), l_EMPTY_STRING])
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "UserData" "NAME"), l_hashMap])


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dataMappingInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "dataMappingInterface" l_dataMappingInterface
    pure this

initialize JR.registerClass {
    name := "UserDomNode",
    javaName := "org.allbinary.business.user.UserDomNode",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("dataMappingInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TableMappingInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserDomNode


