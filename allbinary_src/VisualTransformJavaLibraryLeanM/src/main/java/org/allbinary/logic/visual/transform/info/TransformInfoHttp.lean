-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoHttp

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TransformInfoHttp" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttp") "putF_3" #[(<- JR.concat (JV.str "Properties HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "set()")])
        pure ()
    let mut l_transformInfoData : JV := (<- JR.callStatic "TransformInfoData" "getInstance_0" #[])
    let _ := (<- JR.callInherited this "TransformInfoHttp" "setName_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "NAME")])])
    let _ := (<- JR.callInherited this "TransformInfoHttp" "setStoreName_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])])
    let _ := (<- JR.callInherited this "TransformInfoHttp" "setObjectFile_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECTFILENAME")])])
    let _ := (<- JR.callInherited this "TransformInfoHttp" "setObject_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECT")])])
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    let mut l_objectConfigString : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECTCONFIG")])
    if JR.truth (<- JR.call l_stringValidationUtil "isValidRequired_3" #[l_objectConfigString, (JV.int 10), (<- JR.getStatic "AbSqlData" "MAXBLOB")]) then
        let _ := (<- JR.callInherited this "TransformInfoHttp" "setObjectConfig_1" #[l_objectConfigString])
        pure ()
    else
        let _ := (<- JR.callInherited this "TransformInfoHttp" "setObjectConfig_1" #[(<- JR.call (<- JR.new "TransformInfoObjectConfig" #[this]) "toString_0" #[])])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECTCONFIGFILENAME")])])) then
        let _ := (<- JR.callInherited this "TransformInfoHttp" "setObjectConfigFile_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECTCONFIGFILENAME")])])
        pure ()
    let _ := (<- JR.callInherited this "TransformInfoHttp" "setTemplateFile_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "TEMPLATEFILENAME")])])
    let _ := (<- JR.callInherited this "TransformInfoHttp" "setTemplate_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "TEMPLATE")])])
    let _ := (<- JR.callInherited this "TransformInfoHttp" "setDataFile_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "DATAFILENAME")])])
    let _ := (<- JR.callInherited this "TransformInfoHttp" "setData_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "DATA")])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttp") "putF_3" #[(<- JR.callInherited this "TransformInfoHttp" "log_0" #[]), this, (JV.str "set()")])
        pure ()
    pure JV.null


def m_getWeblisketSession_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "abContext") "getWeblisketSession_0" #[])


def m_getPageContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "abContext") "getPageContext_0" #[])


def m_getPropertiesHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "abContext") "getPropertiesHashMap_0" #[])


def m_getTemplateFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")), (<- JR.callInherited this "TransformInfoHttp" "getTemplateFile_0" #[])])


def m_getObjectConfigFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")), (<- JR.callInherited this "TransformInfoHttp" "getObjectConfigFile_0" #[])])


def m_getDataFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")), (<- JR.callInherited this "TransformInfoHttp" "getDataFile_0" #[])])


def jinit_3_HashMap_PageContext_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let mut l_crud : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "TransformInfo" this #[]
    let _ <- jfields this
    JR.setField this "abContext" (<- JR.new "AbContext" #[l_propertiesHashMap, l_pageContext])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttp") "putF_3" #[(<- JR.concat (JV.str "Properties HashMap: ") (<- JR.call l_propertiesHashMap "toString_0" #[])), this, (JV.str "Constructor(HashMap, PageContext, boolean)")])
        pure ()
    let _ := (<- JR.callInherited this "TransformInfoHttp" "override_1" #[l_propertiesHashMap])
    pure this


def jinit_3_HttpServletRequest_HashMap_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_pageContext : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "TransformInfo" this #[]
    let _ <- jfields this
    JR.setField this "abContext" (<- JR.new "AbContext" #[l_propertiesHashMap, l_pageContext])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttp") "putF_3" #[(<- JR.concat (JV.str "Properties HashMap: ") (<- JR.call l_propertiesHashMap "toString_0" #[])), this, (JV.str "Constructor(HttpServletRequest, HashMap, PageContext)")])
        pure ()
    let _ := (<- JR.call this "set_1" #[(<- JR.call (<- JR.new "RequestParams" #[l_request]) "toHashMap_0" #[])])
    let _ := (<- JR.callInherited this "TransformInfoHttp" "override_1" #[l_propertiesHashMap])
    pure this


def jinit_3_HashMap_HashMap_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseHashMap : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_pageContext : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "TransformInfo" this #[]
    let _ <- jfields this
    JR.setField this "abContext" (<- JR.new "AbContext" #[l_propertiesHashMap, l_pageContext])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttp") "putF_3" #[(<- JR.concat (JV.str "Properties HashMap: ") (<- JR.call l_propertiesHashMap "toString_0" #[])), this, (JV.str "Constructor(HashMap, HashMap, PageContext)")])
        pure ()
    let _ := (<- JR.call this "set_1" #[l_databaseHashMap])
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TransformInfo" this #[]
    let _ <- jfields this
    JR.setField this "abContext" (<- JR.new "AbContext" #[l_propertiesHashMap, l_pageContext])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoHttp") "putF_3" #[(<- JR.concat (JV.str "Properties HashMap: ") (<- JR.call l_propertiesHashMap "toString_0" #[])), this, (JV.str "Constructor(HashMap, PageContext)")])
        pure ()
    let _ := (<- JR.call this "set_1" #[l_propertiesHashMap])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parentViewOfThisTransformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformInfo" this #[]
    let _ <- jfields this
    JR.setField this "abContext" (<- JR.new "AbContext" #[(<- JR.call l_parentViewOfThisTransformInfoInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_parentViewOfThisTransformInfoInterface "getPageContext_0" #[])])
    pure this

initialize JR.registerClass {
    name := "TransformInfoHttp",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoHttp",
    super := "TransformInfo",
    interfaces := #["TransformInfoHttpInterface"],
    isInterface := false,
    fields := #[("logUtil_TransformInfoHttp", JV.null), ("abContext", JV.null)],
    statics := #[],
    methods := #[
        ("set_1", #["HashMap"], false, m_set_1), 
        ("getWeblisketSession_0", #[], false, m_getWeblisketSession_0), 
        ("getPageContext_0", #[], false, m_getPageContext_0), 
        ("getPropertiesHashMap_0", #[], false, m_getPropertiesHashMap_0), 
        ("getTemplateFilePath_0", #[], false, m_getTemplateFilePath_0), 
        ("getObjectConfigFilePath_0", #[], false, m_getObjectConfigFilePath_0), 
        ("getDataFilePath_0", #[], false, m_getDataFilePath_0), 
        ("jinit_3", #["HashMap", "PageContext", "boolean"], false, jinit_3_HashMap_PageContext_boolean), 
        ("jinit_3", #["HttpServletRequest", "HashMap", "PageContext"], false, jinit_3_HttpServletRequest_HashMap_PageContext), 
        ("jinit_3", #["HashMap", "HashMap", "PageContext"], false, jinit_3_HashMap_HashMap_PageContext), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2), 
        ("jinit_1", #["TransformInfoHttp"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoHttp


