-- Generated Code Do Not Modify
-- package views.admin.storefront
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AddValidationStoreFrontView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AddValidationStoreFrontView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_valid : JV := (JV.bool true)
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "newStoreFrontInterface") "isValid_0" #[]) (JV.bool false)) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.ne (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.getField this "newStoreFrontInterface") "getName_0" #[])]) JV.null) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.call (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.new "AbPath" #[(<- JR.call this "getStoreViewsPath_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])]) "isFile_0" #[]) then
            l_valid := (JV.bool false)
            pure ()
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddValidationStoreFrontView") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "AddValidationStoreFrontView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_getStoreViewsPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "newStoreFrontInterface") "getName_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "newStoreFrontInterface") "isValid_0" #[]) (JV.bool false)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "newStoreFrontInterface") "validationInfo_0" #[])])
            pure ()
        if JR.truth (<- JR.ne (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.getField this "newStoreFrontInterface") "getName_0" #[])]) JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Store name already used<br/>")])
            pure ()
        if JR.truth (<- JR.call (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.new "AbPath" #[(<- JR.call this "getStoreViewsPath_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])]) "isFile_0" #[]) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Store name clashes with template name<br/>")])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddValidationStoreFrontView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Form")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callStatic "ValidationOnlyTempUtil" "getInstance_0" #[]) "view_1" #[this])


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "HttpContextView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpContextView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "newStoreFrontInterface" (<- JR.new "StoreFront" #[(<- JR.call (<- JR.callInherited this "AddValidationStoreFrontView" "getPageContext_0" #[]) "getRequest_0" #[])])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "newStoreFrontInterface") "getName_0" #[]) JV.null) then
        let _ := (<- JR.call (<- JR.getField this "newStoreFrontInterface") "setName_1" #[(<- JR.call (<- JR.callInherited this "AddValidationStoreFrontView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
        pure ()
    pure this

initialize JR.registerClass {
    name := "AddValidationStoreFrontView",
    javaName := "views.admin.storefront.AddValidationStoreFrontView",
    super := "HttpContextView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_AddValidationStoreFrontView", JV.null), ("newStoreFrontInterface", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("getStoreViewsPath_0", #[], false, m_getStoreViewsPath_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("view_0", #[], false, m_view_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AddValidationStoreFrontView


