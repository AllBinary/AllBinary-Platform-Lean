-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.objectConfig
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoObjectConfigAndManipulatorFactoryBase

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_objectConfigFileAbPath : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    throw (<- JR.new "RuntimeException" #[])


def m_getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_document : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoObjectConfigAndManipulatorFactoryBase",
    javaName := "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase",
    super := "Object",
    interfaces := #["TransformInfoObjectConfigAndManipulatorFactoryInterface"],
    isInterface := false,
    fields := #[("commonStrings", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_3", #["AbeClientInformationInterface", "TransformInfoInterface", "AbPath"], false, m_getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath), 
        ("getInstance_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, m_getInstance_2), 
        ("getInstance_3", #["AbeClientInformationInterface", "TransformInfoInterface", "Document"], false, m_getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoObjectConfigAndManipulatorFactoryBase


