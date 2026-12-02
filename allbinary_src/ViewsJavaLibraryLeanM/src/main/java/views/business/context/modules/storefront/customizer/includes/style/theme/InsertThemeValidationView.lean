-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer.includes.style.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InsertThemeValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InsertThemeValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_isValid : JV := (JV.bool true)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InsertThemeValidationView") "putF_3" #[(JV.str "Started Validation"), this, (<- JR.getField (<- JR.getInherited this "InsertThemeValidationView" "commonStrings") "IS_VALID")])
            pure ()
        let mut l_themeValidation : JV := (<- JR.new "ThemeValidation" #[(<- JR.call this "getTransformInfoInterface_0" #[]), (<- JR.getField this "requestHashMap")])
        if JR.truth (<- JR.eq (<- JR.call l_themeValidation "isValid_0" #[]) (JV.bool false)) then
            l_isValid := (JV.bool false)
            pure ()
        JR.setInherited this "InsertThemeValidationView" "validationInterface" (<- JR.call l_themeValidation "getCssStyleValidation_0" #[])
        l_isValid := (<- JR.call (<- JR.getInherited this "InsertThemeValidationView" "validationInterface") "isValid_0" #[])
        if JR.truth (<- JR.eq l_isValid (JV.bool true)) then
            let _ := (<- JR.call (<- JR.callStatic "CustomizerUtil" "getInstance_0" #[]) "insert_2" #[(<- JR.call this "getTransformInfoInterface_0" #[]), (<- JR.getInherited this "InsertThemeValidationView" "validationInterface")])
            pure ()
        return l_isValid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertThemeValidationView") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getInherited this "InsertThemeValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertThemeValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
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


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.call (<- JR.callStatic "StoreCustomizerComponentUtil" "getInstance_0" #[]) "generate_2" #[(<- JR.getInherited this "InsertThemeValidationView" "abeClientInformation"), (<- JR.call this "getTransformInfoInterface_0" #[])])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertThemeValidationView") "put_4" #[(<- JR.getField (<- JR.getInherited this "InsertThemeValidationView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex2
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "ThemeCustomizerView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ThemeCustomizerView" this #[l_transformInfoInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_InsertThemeValidationView") "putF_3" #[(<- JR.getField (<- JR.getInherited this "InsertThemeValidationView" "commonStrings") "CONSTRUCTOR"), this, (JV.str "started")])
        pure ()
    JR.setField this "requestHashMap" (<- JR.call (<- JR.new "NameSpaceRequestParams" #[(<- JR.callInherited this "InsertThemeValidationView" "getPageContext_0" #[])]) "toHashMap_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_InsertThemeValidationView") "putF_3" #[(<- JR.getField (<- JR.getInherited this "InsertThemeValidationView" "commonStrings") "CONSTRUCTOR"), this, (JV.str "begin loading theme")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "InsertThemeValidationView",
    javaName := "views.business.context.modules.storefront.customizer.includes.style.theme.InsertThemeValidationView",
    super := "ThemeCustomizerView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_InsertThemeValidationView", JV.null), ("requestHashMap", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("view_0", #[], false, m_view_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InsertThemeValidationView


