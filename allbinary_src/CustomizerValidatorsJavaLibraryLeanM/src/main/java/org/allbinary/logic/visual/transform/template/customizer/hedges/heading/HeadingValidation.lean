-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HeadingValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    JR.setField this "title" (<- JR.new "TitleValidation" #[l_hashMap])
    JR.setField this "logo" (<- JR.new "LogoValidation" #[l_hashMap])
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_valid : JV := (JV.bool true)
        let mut l_titleValid : JV := (JV.bool true)
        let mut l_logoValid : JV := (JV.bool true)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "HeadingValidation" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "HeadingValidation" "commonStrings") "IS_VALID")])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "title") "isValid_0" #[]) "booleanValue_0" #[])) then
            l_titleValid := (JV.bool false)
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "logo") "isValid_0" #[]) "booleanValue_0" #[])) then
            l_logoValid := (JV.bool false)
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "logo") "processLogoFile_0" #[])
            pure ()
        if JR.truth (<- JR.cand (JR.not (<- JR.call l_titleValid "booleanValue_0" #[])) (do pure (JR.not (<- JR.call l_logoValid "booleanValue_0" #[])))) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "HeadingValidation: ") l_valid), this, (<- JR.getField (<- JR.getInherited this "HeadingValidation" "commonStrings") "IS_VALID")])
            pure ()
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "HeadingValidation" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_valid : JV := (JV.bool true)
        let mut l_titleValid : JV := (JV.bool true)
        let mut l_logoValid : JV := (JV.bool true)
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "title") "isValid_0" #[]) "booleanValue_0" #[])) then
            l_titleValid := (JV.bool false)
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "logo") "isValid_0" #[]) "booleanValue_0" #[])) then
            l_logoValid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.cand (JR.not (<- JR.call l_titleValid "booleanValue_0" #[])) (do pure (JR.not (<- JR.call l_logoValid "booleanValue_0" #[])))) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (JR.not (<- JR.call l_valid "booleanValue_0" #[])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Include a title and/or logo for the header.")])
            pure ()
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
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "HeadingData" "NAME")])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call (<- JR.getField this "logo") "toXmlNode_1" #[l_document])])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call (<- JR.getField this "title") "toXmlNode_1" #[l_document])])
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "title" (<- JR.new "TitleValidation" #[])
    JR.setField this "logo" (<- JR.new "LogoValidation" #[])
    pure this


def jinit_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    let mut l_headingNodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getStatic "HeadingData" "NAME")])
    let mut l_titleNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "NAME"), (<- JR.call (<- JR.call l_headingNodeList "item_1" #[(JV.int 0)]) "getChildNodes_0" #[])])
    let mut l_logoNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "NAME"), (<- JR.call (<- JR.call l_headingNodeList "item_1" #[(JV.int 0)]) "getChildNodes_0" #[])])
    JR.setField this "title" (<- JR.new "TitleValidation" #[l_titleNode])
    JR.setField this "logo" (<- JR.new "LogoValidation" #[l_logoNode])
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_1" #[l_hashMap])
    pure this

initialize JR.registerClass {
    name := "HeadingValidation",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation",
    super := "Validation",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("title", JV.null), ("logo", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_1", #["HashMap"], false, m_getFormData_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Document"], false, jinit_1_Document), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HeadingValidation


