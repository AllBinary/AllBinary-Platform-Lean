-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.objectConfig
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OverrideStoreTransformInfoObjectConfig

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_generate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objectConfigDocument : JV := (JR.arg jargs 0)
    let mut l_newObjectConfigDocument : JV := (<- JR.callSuper "GenericStoreTransformInfoObjectConfig" this "generate_1" #[l_objectConfigDocument])
    return l_newObjectConfigDocument


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GenericStoreTransformInfoObjectConfig" this #[l_abeClientInformation, l_transformInfoInterface]
    let _ <- jfields this
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_document : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "GenericStoreTransformInfoObjectConfig" this #[l_abeClientInformation, l_transformInfoInterface, l_document]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "OverrideStoreTransformInfoObjectConfig" "setDocument_1" #[(<- JR.call this "generate_1" #[(<- JR.callInherited this "OverrideStoreTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_type : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "GenericStoreTransformInfoObjectConfig" this #[l_abeClientInformation, l_transformInfoInterface, l_name, l_type]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "OverrideStoreTransformInfoObjectConfig" "setDocument_1" #[(<- JR.call this "generate_1" #[(<- JR.callInherited this "OverrideStoreTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "OverrideStoreTransformInfoObjectConfig",
    javaName := "org.allbinary.logic.visual.transform.info.objectConfig.OverrideStoreTransformInfoObjectConfig",
    super := "GenericStoreTransformInfoObjectConfig",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("generate_1", #["Document"], false, m_generate_1), 
        ("jinit_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, jinit_2), 
        ("jinit_3", #["AbeClientInformationInterface", "TransformInfoInterface", "Document"], false, jinit_3), 
        ("jinit_4", #["AbeClientInformationInterface", "TransformInfoInterface", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OverrideStoreTransformInfoObjectConfig


