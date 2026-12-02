-- Generated Code Do Not Modify
-- package tags.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TransformInfoTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "name" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "name")])
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
    pure JV.null


def m_setObjectFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "objectFile" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "OBJECTFILENAME"), (<- JR.getField this "objectFile")])
    pure JV.null


def m_setObject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "anyType" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "OBJECT"), (<- JR.getField this "anyType")])
    pure JV.null


def m_setTemplateFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "templateFile" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "TEMPLATEFILENAME"), (<- JR.getField this "templateFile")])
    pure JV.null


def m_setTemplate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "template" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "TEMPLATE"), (<- JR.getField this "template")])
    pure JV.null


def m_setDataFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "dataFile" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "DATAFILENAME"), (<- JR.getField this "dataFile")])
    pure JV.null


def m_setData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "data" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "DATA"), (<- JR.getField this "data")])
    pure JV.null


def m_setObjectConfigFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "objectConfigFile" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "OBJECTCONFIGFILENAME"), (<- JR.getField this "objectConfigFile")])
    pure JV.null


def m_setObjectConfig_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "objectConfig" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "OBJECTCONFIG"), (<- JR.getField this "objectConfig")])
    pure JV.null


def m_setType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "type" l_value
    let _ := (<- JR.call (<- JR.callInherited this "TransformInfoTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "OutputTypeData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "type")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoTag") "putF_3" #[(<- JR.concat (JV.str "TransformInfoTag type set: ") (<- JR.getField this "type")), this, (JV.str "setType")])
        pure ()
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getObjectFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "objectFile")


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (JR.asI (<- JR.callSuper "ModifyTag" this "doStartTag_0" #[]))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "TransformInfoTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "TransformInfoTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ModifyTag" this #[(<- JR.new "TransformInfoRequestHelperFactory" #[])]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tagHelperFactoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ModifyTag" this #[l_tagHelperFactoryInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoTag",
    javaName := "tags.transform.info.TransformInfoTag",
    super := "ModifyTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_TransformInfoTag", JV.null), ("name", JV.null), ("storeName", JV.null), ("objectFile", JV.null), ("anyType", JV.null), ("objectConfigFile", JV.null), ("objectConfig", JV.null), ("templateFile", JV.null), ("template", JV.null), ("dataFile", JV.null), ("data", JV.null), ("type", JV.null)],
    statics := #[],
    methods := #[
        ("setName_1", #["String"], false, m_setName_1), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("setObjectFile_1", #["String"], false, m_setObjectFile_1), 
        ("setObject_1", #["String"], false, m_setObject_1), 
        ("setTemplateFile_1", #["String"], false, m_setTemplateFile_1), 
        ("setTemplate_1", #["String"], false, m_setTemplate_1), 
        ("setDataFile_1", #["String"], false, m_setDataFile_1), 
        ("setData_1", #["String"], false, m_setData_1), 
        ("setObjectConfigFile_1", #["String"], false, m_setObjectConfigFile_1), 
        ("setObjectConfig_1", #["String"], false, m_setObjectConfig_1), 
        ("setType_1", #["String"], false, m_setType_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("getObjectFile_0", #[], false, m_getObjectFile_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["TagHelperFactoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoTag


