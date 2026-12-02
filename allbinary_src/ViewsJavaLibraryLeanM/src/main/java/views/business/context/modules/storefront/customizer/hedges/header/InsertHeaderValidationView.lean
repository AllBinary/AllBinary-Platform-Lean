-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer.hedges.header
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InsertHeaderValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InsertHeaderValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "LOGOPATH" (JV.str "logo/")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InsertHeaderValidationView") "putF_3" #[(JV.str "topbarValidation"), this, (<- JR.getField (<- JR.getInherited this "InsertHeaderValidationView" "commonStrings") "IS_VALID")])
            pure ()
        let mut l_isValid : JV := (<- JR.call (<- JR.getInherited this "InsertHeaderValidationView" "heading") "isValid_0" #[])
        if JR.truth (<- JR.eq l_isValid (JV.bool true)) then
            let _ := (<- JR.call (<- JR.callStatic "CustomizerUtil" "getInstance_0" #[]) "insert_2" #[(<- JR.call this "getTransformInfoInterface_0" #[]), this])
            pure ()
        return l_isValid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertHeaderValidationView") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getInherited this "InsertHeaderValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "InsertHeaderValidationView" "heading") "validationInfo_0" #[])])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertHeaderValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Getting Validation Info")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "TopBarView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TopBarView" this #[l_transformInfoInterface]
    let _ <- jfields this
    let mut l_multipartRequestHashMap : JV := (<- JR.call (<- JR.new "MultipartRequestParams" #[(<- JR.callInherited this "InsertHeaderValidationView" "getPageContext_0" #[])]) "toHashMap_0" #[])
    let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.callInherited this "InsertHeaderValidationView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
    let mut l_fullPath : JV := (<- JR.concat (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (<- JR.call l_storeFrontInterface "getCurrentHostNamePath_0" #[])) (<- JR.getField this "LOGOPATH"))
    let _ := (<- JR.call l_multipartRequestHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGEPATH"), l_fullPath])
    JR.setInherited this "InsertHeaderValidationView" "heading" (<- JR.new "HeadingValidation" #[l_multipartRequestHashMap])
    pure this

initialize JR.registerClass {
    name := "InsertHeaderValidationView",
    javaName := "views.business.context.modules.storefront.customizer.hedges.header.InsertHeaderValidationView",
    super := "TopBarView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_InsertHeaderValidationView", JV.null), ("LOGOPATH", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InsertHeaderValidationView


