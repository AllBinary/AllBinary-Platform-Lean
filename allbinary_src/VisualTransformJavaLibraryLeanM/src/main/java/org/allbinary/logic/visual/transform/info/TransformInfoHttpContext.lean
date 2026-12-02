-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoHttpContext

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TransformInfoHttpContext" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "INSTALLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "TransformInfoHttpContext" "getStoreName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getTemplateFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.call this "getPath_0" #[]), (<- JR.callInherited this "TransformInfoHttpContext" "getTemplateFile_0" #[])])


def m_getObjectConfigFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.call this "getPath_0" #[]), (<- JR.callInherited this "TransformInfoHttpContext" "getObjectConfigFile_0" #[])])


def m_getDataFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.call this "getPath_0" #[]), (<- JR.callInherited this "TransformInfoHttpContext" "getDataFile_0" #[])])


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseHashMap : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_pageContext : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "TransformInfoHttp" this #[l_databaseHashMap, l_propertiesHashMap, l_pageContext]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Database HashMap: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_databaseHashMap "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nProperties HashMap: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_propertiesHashMap "toString_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttpContext") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "TransformInfoHttpContext" "commonStrings") "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.callInherited this "TransformInfoHttpContext" "setStoreName_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TransformInfoHttp" this #[l_propertiesHashMap, l_pageContext]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttpContext") "putF_3" #[(<- JR.concat (JV.str "Properties HashMap: ") (<- JR.call l_propertiesHashMap "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "TransformInfoHttpContext" "commonStrings") "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.callInherited this "TransformInfoHttpContext" "setStoreName_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure this

initialize JR.registerClass {
    name := "TransformInfoHttpContext",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoHttpContext",
    super := "TransformInfoHttp",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_TransformInfoHttpContext", JV.null)],
    statics := #[],
    methods := #[
        ("getPath_0", #[], false, m_getPath_0), 
        ("getTemplateFilePath_0", #[], false, m_getTemplateFilePath_0), 
        ("getObjectConfigFilePath_0", #[], false, m_getObjectConfigFilePath_0), 
        ("getDataFilePath_0", #[], false, m_getDataFilePath_0), 
        ("jinit_3", #["HashMap", "HashMap", "PageContext"], false, jinit_3), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoHttpContext


