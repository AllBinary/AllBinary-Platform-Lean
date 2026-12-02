-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoHttpStore

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TransformInfoHttpStore" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getStoreName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getTemplateFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.call this "getPath_0" #[]), (<- JR.callInherited this "TransformInfoHttpStore" "getTemplateFile_0" #[])])


def m_getObjectConfigFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.call this "getPath_0" #[]), (<- JR.callInherited this "TransformInfoHttpStore" "getObjectConfigFile_0" #[])])


def m_getDataFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.call this "getPath_0" #[]), (<- JR.callInherited this "TransformInfoHttpStore" "getDataFile_0" #[])])


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "TransformInfoHttp" this "setStoreName_1" #[l_value])
    pure JV.null


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "TransformInfoHttp" this "getStoreName_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TransformInfoHttp" this #[l_propertiesHashMap, l_pageContext, (JV.bool true)]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttpStore") "putF_3" #[(<- JR.concat (JV.str "Properties HashMap: ") (<- JR.call l_propertiesHashMap "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "TransformInfoHttpStore" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this


def jinit_3_HashMap_HashMap_PageContext (this : JV) (jargs : Array JV) : JM JV := do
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
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttpStore") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "Constructor(HashMap, HashMap , PageContext)")])
        pure ()
    let _ := (<- JR.call this "setStoreName_1" #[(<- JR.call l_databaseHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])])
    pure this


def jinit_3_StoreFrontInterface_HashMap_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_pageContext : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "TransformInfoHttp" this #[l_propertiesHashMap, l_pageContext]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttpStore") "putF_3" #[(<- JR.concat (JV.str "Properties HashMap: ") (<- JR.call l_propertiesHashMap "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "TransformInfoHttpStore" "commonStrings") "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.call this "setStoreName_1" #[(<- JR.call l_storeFrontInterface "getName_0" #[])])
    pure this

initialize JR.registerClass {
    name := "TransformInfoHttpStore",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore",
    super := "TransformInfoHttp",
    interfaces := #["TransformInfoHttpStoreInterface"],
    isInterface := false,
    fields := #[("logUtil_TransformInfoHttpStore", JV.null)],
    statics := #[],
    methods := #[
        ("getPath_0", #[], false, m_getPath_0), 
        ("getTemplateFilePath_0", #[], false, m_getTemplateFilePath_0), 
        ("getObjectConfigFilePath_0", #[], false, m_getObjectConfigFilePath_0), 
        ("getDataFilePath_0", #[], false, m_getDataFilePath_0), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2), 
        ("jinit_3", #["HashMap", "HashMap", "PageContext"], false, jinit_3_HashMap_HashMap_PageContext), 
        ("jinit_3", #["StoreFrontInterface", "HashMap", "PageContext"], false, jinit_3_StoreFrontInterface_HashMap_PageContext)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoHttpStore


