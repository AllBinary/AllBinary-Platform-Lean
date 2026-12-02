-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoBasic

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "storeFrontInterface") "getName_0" #[])


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getInherited this "TransformInfoBasic" "commonStrings") "NOT_IMPLEMENTED")


def m_override_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getObjectFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getObject_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getObjectConfigInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_setObjectConfigInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoObjectConfigInterface : JV := (JR.arg jargs 0)
    pure JV.null


def m_getTemplateFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getTemplateFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getTemplate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getDataFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getDataFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getDataDocument_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "Exception" #[(<- JR.getField (<- JR.getInherited this "TransformInfoBasic" "commonStrings") "NOT_IMPLEMENTED")])


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    pure JV.null


def m_setObjectFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    pure JV.null


def m_setObject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    pure JV.null


def m_setObjectConfigFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    pure JV.null


def m_setTemplateFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    pure JV.null


def m_setTemplate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    pure JV.null


def m_setDataFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    pure JV.null


def m_setData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    pure JV.null


def m_setChild_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_isChild_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_getImportUriPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_setImportUriPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_importUriPath : JV := (JR.arg jargs 0)
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getWeblisketSession_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbContext" this "getWeblisketSession_0" #[])


def m_getPageContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbContext" this "getPageContext_0" #[])


def m_getPropertiesHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbContext" this "getPropertiesHashMap_0" #[])


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_pageContext : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "AbContext" this #[l_propertiesHashMap, l_pageContext]
    let _ <- jfields this
    JR.setField this "storeFrontInterface" l_storeFrontInterface
    pure this

initialize JR.registerClass {
    name := "TransformInfoBasic",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoBasic",
    super := "AbContext",
    interfaces := #["TransformInfoHttpInterface"],
    isInterface := false,
    fields := #[("storeFrontInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("log_0", #[], false, m_log_0), 
        ("override_1", #["HashMap"], false, m_override_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("getObjectFile_0", #[], false, m_getObjectFile_0), 
        ("getObject_0", #[], false, m_getObject_0), 
        ("getObjectConfigInterface_0", #[], false, m_getObjectConfigInterface_0), 
        ("setObjectConfigInterface_1", #["TransformInfoObjectConfigInterface"], false, m_setObjectConfigInterface_1), 
        ("getTemplateFilePath_0", #[], false, m_getTemplateFilePath_0), 
        ("getTemplateFile_0", #[], false, m_getTemplateFile_0), 
        ("getTemplate_0", #[], false, m_getTemplate_0), 
        ("getDataFilePath_0", #[], false, m_getDataFilePath_0), 
        ("getDataFile_0", #[], false, m_getDataFile_0), 
        ("getDataDocument_0", #[], false, m_getDataDocument_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("setObjectFile_1", #["String"], false, m_setObjectFile_1), 
        ("setObject_1", #["Any"], false, m_setObject_1), 
        ("setObjectConfigFile_1", #["String"], false, m_setObjectConfigFile_1), 
        ("setTemplateFile_1", #["String"], false, m_setTemplateFile_1), 
        ("setTemplate_1", #["String"], false, m_setTemplate_1), 
        ("setDataFile_1", #["String"], false, m_setDataFile_1), 
        ("setData_1", #["String"], false, m_setData_1), 
        ("setChild_0", #[], false, m_setChild_0), 
        ("isChild_0", #[], false, m_isChild_0), 
        ("getImportUriPath_0", #[], false, m_getImportUriPath_0), 
        ("setImportUriPath_1", #["String"], false, m_setImportUriPath_1), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getWeblisketSession_0", #[], false, m_getWeblisketSession_0), 
        ("getPageContext_0", #[], false, m_getPageContext_0), 
        ("getPropertiesHashMap_0", #[], false, m_getPropertiesHashMap_0), 
        ("jinit_3", #["StoreFrontInterface", "HashMap", "PageContext"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoBasic


