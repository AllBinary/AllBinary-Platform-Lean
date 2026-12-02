-- Generated Code Do Not Modify
-- package org.allbinary.business.user.modules.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserConfigurationDomDocumentMapping

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    let mut l_node : JV := (<- JR.call (<- JR.new "UserConfigurationView" #[(<- JR.getField this "userConfigurationInterface")]) "toXmlNode_1" #[l_document])
    let _ := (<- JR.call l_document "appendChild_1" #[l_node])
    return l_document


def m_toDomDocumentString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.call this "toXmlDoc_0" #[])])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userConfigurationInterface" l_userConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "UserConfigurationDomDocumentMapping",
    javaName := "org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping",
    super := "Object",
    interfaces := #["DomDocumentMappingInterface"],
    isInterface := false,
    fields := #[("userConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("toDomDocumentString_0", #[], false, m_toDomDocumentString_0), 
        ("jinit_1", #["UserConfigurationInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserConfigurationDomDocumentMapping


