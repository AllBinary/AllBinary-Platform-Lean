-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoHttpSearch

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "TransformInfoHttpSearch" "getStoreName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getTemplateFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.call this "getPath_0" #[]), (<- JR.callInherited this "TransformInfoHttpSearch" "getTemplateFile_0" #[])])


def m_getObjectConfigFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.call this "getPath_0" #[]), (<- JR.callInherited this "TransformInfoHttpSearch" "getObjectConfigFile_0" #[])])


def m_getDataFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.call this "getPath_0" #[]), (<- JR.callInherited this "TransformInfoHttpSearch" "getDataFile_0" #[])])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchRequest : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformInfoHttp" this #[(<- JR.call l_searchRequest "getPropertiesHashMap_0" #[]), (<- JR.call l_searchRequest "getPageContext_0" #[])]
    let _ <- jfields this
    if JR.truth (<- JR.ne (<- JR.call (<- JR.call l_searchRequest "getStoreFront_0" #[]) "getName_0" #[]) JV.null) then
        let _ := (<- JR.callInherited this "TransformInfoHttpSearch" "setStoreName_1" #[(<- JR.call (<- JR.call l_searchRequest "getStoreFront_0" #[]) "getName_0" #[])])
        pure ()
    else
        let _ := (<- JR.callInherited this "TransformInfoHttpSearch" "setStoreName_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        pure ()
    let mut l_dataFileName : JV := (<- JR.call l_searchRequest "getXslFile_0" #[])
    let _ := (<- JR.callInherited this "TransformInfoHttpSearch" "setTemplateFile_1" #[l_dataFileName])
    pure this

initialize JR.registerClass {
    name := "TransformInfoHttpSearch",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch",
    super := "TransformInfoHttp",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getPath_0", #[], false, m_getPath_0), 
        ("getTemplateFilePath_0", #[], false, m_getTemplateFilePath_0), 
        ("getObjectConfigFilePath_0", #[], false, m_getObjectConfigFilePath_0), 
        ("getDataFilePath_0", #[], false, m_getDataFilePath_0), 
        ("jinit_1", #["SearchRequest"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoHttpSearch


