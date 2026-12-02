-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer.bodies.generic.title
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InsertTitleBodyValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InsertTitleBodyValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InsertTitleBodyValidationView") "putF_3" #[(JV.str "Started Validation"), this, (<- JR.getField (<- JR.getInherited this "InsertTitleBodyValidationView" "commonStrings") "IS_VALID")])
            pure ()
        let mut l_isValid : JV := (<- JR.call (<- JR.getInherited this "InsertTitleBodyValidationView" "titleBody") "isValid_0" #[])
        if JR.truth (<- JR.eq l_isValid (JV.bool true)) then
            let _ := (<- JR.call (<- JR.callStatic "CustomizerUtil" "getInstance_0" #[]) "insert_2" #[(<- JR.call this "getTransformInfoInterface_0" #[]), (<- JR.getInherited this "InsertTitleBodyValidationView" "titleBody")])
            pure ()
        return l_isValid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertTitleBodyValidationView") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getInherited this "InsertTitleBodyValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "InsertTitleBodyValidationView" "titleBody") "validationInfo_0" #[])])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertTitleBodyValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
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
        return (<- JR.call (<- JR.callStatic "StoreCustomizerComponentUtil" "getInstance_0" #[]) "generate_2" #[(<- JR.getInherited this "InsertTitleBodyValidationView" "abeClientInformation"), (<- JR.call this "getTransformInfoInterface_0" #[])])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertTitleBodyValidationView") "put_4" #[(<- JR.getField (<- JR.getInherited this "InsertTitleBodyValidationView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex2
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "TitleBodyCustomizerView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TitleBodyCustomizerView" this #[l_transformInfoInterface]
    let _ <- jfields this
    let mut l_requestHashMap : JV := (<- JR.call (<- JR.new "RequestParams" #[(<- JR.callInherited this "InsertTitleBodyValidationView" "getPageContext_0" #[])]) "toHashMap_0" #[])
    JR.setInherited this "InsertTitleBodyValidationView" "titleBody" (<- JR.new "TitleBodyValidation" #[l_requestHashMap])
    pure this

initialize JR.registerClass {
    name := "InsertTitleBodyValidationView",
    javaName := "views.business.context.modules.storefront.customizer.bodies.generic.title.InsertTitleBodyValidationView",
    super := "TitleBodyCustomizerView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_InsertTitleBodyValidationView", JV.null)],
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

end jclass_InsertTitleBodyValidationView


