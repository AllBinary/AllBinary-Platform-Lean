-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.title
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TitleNotRequiredValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TitleNotRequiredValidation" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TitleNotRequiredValidation") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TitleNotRequiredValidation" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "TitleNotRequiredValidation" "commonStrings") "IS_VALID")])
            pure ()
        let mut l_valid : JV := (JV.bool true)
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidNotRequired_3" #[(<- JR.callInherited this "TitleNotRequiredValidation" "getTitle_0" #[]), (JV.int 0), (<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "MAXLEN")])) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Title: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "TitleNotRequiredValidation" "getTitle_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "End: ")])
            let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[l_valid])
            let _ := (<- JR.call (<- JR.getField this "logUtil_TitleNotRequiredValidation") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "TitleNotRequiredValidation" "commonStrings") "IS_VALID")])
            pure ()
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TitleNotRequiredValidation") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "TitleNotRequiredValidation" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Title is not valid.")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TitleNotRequiredValidation") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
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


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TitleView" this #[]
    let _ <- jfields this
    pure this


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TitleView" this #[l_node]
    let _ <- jfields this
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TitleView" this #[l_hashMap]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TitleNotRequiredValidation",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation",
    super := "TitleView",
    interfaces := #["ValidationInterface"],
    isInterface := false,
    fields := #[("logUtil_TitleNotRequiredValidation", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TitleNotRequiredValidation


