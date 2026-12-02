-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.includes.meta
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MetaValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_valid : JV := (JV.bool true)
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "MetaValidation" "commonStrings") "IS_VALID"), l_e])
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
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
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


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_htmlMetaAttributeDataFactory : JV := (<- JR.callStatic "HtmlMetaAttributeDataFactory" "getInstance_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getField (<- JR.callStatic "HtmlMetaData" "getInstance_0" #[]) "LABEL") "toString_0" #[]), (<- JR.getField this "label")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getField l_htmlMetaAttributeDataFactory "NAME") "toString_0" #[]), (<- JR.getField this "name")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getField l_htmlMetaAttributeDataFactory "HTTP_EQUIV") "toString_0" #[]), (<- JR.getField this "httpEquiv")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getField l_htmlMetaAttributeDataFactory "CONTENT") "toString_0" #[]), (<- JR.getField this "content")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.call (<- JR.getField (<- JR.callStatic "HtmlMetaData" "getInstance_0" #[]) "NAME") "toString_0" #[]), (<- JR.call this "toHashMap_0" #[])])
    return l_node


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_htmlMetaAttributeData : JV := (JR.arg jargs 0)
    let mut l_label : JV := (JR.arg jargs 1)
    let mut l_attributeValue : JV := (JR.arg jargs 2)
    let mut l_contentValue : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "label" l_label
    if JR.truth (<- JR.call l_htmlMetaAttributeData "equals_1" #[(<- JR.getField (<- JR.callStatic "HtmlMetaAttributeDataFactory" "getInstance_0" #[]) "HTTP_EQUIV")]) then
        JR.setField this "httpEquiv" l_attributeValue
        pure ()
    else
        if JR.truth (<- JR.call l_htmlMetaAttributeData "equals_1" #[(<- JR.getField (<- JR.callStatic "HtmlMetaAttributeDataFactory" "getInstance_0" #[]) "NAME")]) then
            JR.setField this "name" l_attributeValue
            pure ()
    JR.setField this "content" l_contentValue
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    throw (<- JR.new "Exception" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "NOT_IMPLEMENTED")])

initialize JR.registerClass {
    name := "MetaValidation",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation",
    super := "Validation",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("label", JV.null), ("name", JV.null), ("httpEquiv", JV.null), ("content", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_4", #["HtmlMetaAttributeData", "String", "String", "String"], false, jinit_4), 
        ("jinit_1", #["Document"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MetaValidation


