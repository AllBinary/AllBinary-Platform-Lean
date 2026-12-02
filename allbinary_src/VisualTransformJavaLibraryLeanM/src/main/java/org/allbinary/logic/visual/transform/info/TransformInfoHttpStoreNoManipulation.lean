-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoHttpStoreNoManipulation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setObjectConfigFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "TransformInfoHttpStoreNoManipulation" "setObjectConfigFileName_1" #[l_value])
    let _ := (<- JR.callInherited this "TransformInfoHttpStoreNoManipulation" "setObjectConfigInterface_1" #[(<- JR.call (<- JR.callStatic "TransformInfoObjectConfigNoManipulationFactory" "getInstance_0" #[]) "getInstance_2" #[this, (<- JR.callInherited this "TransformInfoHttpStoreNoManipulation" "getObjectConfigFilePath_0" #[])])])
    pure JV.null


def m_setObjectConfig_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    throw (<- JR.new "Exception" #[(JV.str "Should not set from config")])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TransformInfoHttpStore" this #[l_propertiesHashMap, l_pageContext]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoHttpStoreNoManipulation",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreNoManipulation",
    super := "TransformInfoHttpStore",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("setObjectConfigFile_1", #["String"], false, m_setObjectConfigFile_1), 
        ("setObjectConfig_1", #["String"], false, m_setObjectConfig_1), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoHttpStoreNoManipulation


