-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.includes.meta
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MetasValidation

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
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "MetasValidation" "commonStrings") "IS_VALID"), l_e])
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


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "HtmlMetasData" "getInstance_0" #[]) "NAME")])
    let mut l_metaArray : JV := (<- JR.call (<- JR.getField this "metaValidationVector") "toArrayType_1" #[(<- JR.newArray "L" 1 #[(<- JR.call (<- JR.getField this "metaValidationVector") "size_0" #[])])])
    let mut l_size : JV := (JR.asI (<- JR.alen l_metaArray))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_metaValidation : JV := (<- JR.aget l_metaArray l_i)
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_metaValidation "toXmlNode_1" #[l_document])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_node


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
    JR.setField this "metaValidationVector" (<- JR.new "BasicArrayListD" #[])
    let mut l_contentValue : JV := (<- JR.concat (<- JR.call (<- JR.getField this "storeFrontInterface") "getName_0" #[]) (JV.str " E-Commerce Site"))
    let mut l_keywordsMetaValidation : JV := (<- JR.new "MetaValidation" #[(<- JR.getField (<- JR.callStatic "HtmlMetaAttributeDataFactory" "getInstance_0" #[]) "NAME"), (JV.str "Keywords"), (<- JR.getField (<- JR.callStatic "HtmlMetaAttributeValuesData" "getInstance_0" #[]) "KEYWORDS"), l_contentValue])
    let mut l_abstractMetaValidation : JV := (<- JR.new "MetaValidation" #[(<- JR.getField (<- JR.callStatic "HtmlMetaAttributeDataFactory" "getInstance_0" #[]) "NAME"), (JV.str "Abstract"), (<- JR.getField (<- JR.callStatic "HtmlMetaAttributeValuesData" "getInstance_0" #[]) "ABSTRACT"), l_contentValue])
    let mut l_descriptionMetaValidation : JV := (<- JR.new "MetaValidation" #[(<- JR.getField (<- JR.callStatic "HtmlMetaAttributeDataFactory" "getInstance_0" #[]) "NAME"), (JV.str "Description"), (<- JR.getField (<- JR.callStatic "HtmlMetaAttributeValuesData" "getInstance_0" #[]) "DESCRIPTION"), l_contentValue])
    let _ := (<- JR.call (<- JR.getField this "metaValidationVector") "add_1" #[l_keywordsMetaValidation])
    let _ := (<- JR.call (<- JR.getField this "metaValidationVector") "add_1" #[l_abstractMetaValidation])
    let _ := (<- JR.call (<- JR.getField this "metaValidationVector") "add_1" #[l_descriptionMetaValidation])
    pure this


def jinit_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    throw (<- JR.new "Exception" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "NOT_IMPLEMENTED")])

initialize JR.registerClass {
    name := "MetasValidation",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetasValidation",
    super := "Validation",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("storeFrontInterface", JV.null), ("metaValidationVector", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["Document"], false, jinit_1_Document)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MetasValidation


