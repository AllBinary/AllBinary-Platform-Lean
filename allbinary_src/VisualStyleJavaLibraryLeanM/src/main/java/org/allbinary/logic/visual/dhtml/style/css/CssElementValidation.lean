-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style.css
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CssElementValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_CssElementValidation" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_valid : JV := (JV.bool true)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_CssElementValidation") "putF_3" #[(JV.str "CssElementValidation"), this, (<- JR.getField (<- JR.getInherited this "CssElementValidation" "commonStrings") "IS_VALID")])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_CssElementValidation") "putF_3" #[(<- JR.concat (JV.str "CssElementValidation: ") l_valid), this, (<- JR.getField (<- JR.getInherited this "CssElementValidation" "commonStrings") "IS_VALID")])
            pure ()
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CssElementValidation") "put_4" #[(JV.str "Failed to validate data"), this, (<- JR.getField (<- JR.getInherited this "CssElementValidation" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "CssElementValidation" "getValue_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Css Style is not valid.")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CssElementValidation") "put_4" #[(JV.str "Failed to generate validation info error"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Data")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CssElementView" this #[]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CssElementView" this #[l_node]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CssElementValidation",
    javaName := "org.allbinary.logic.visual.dhtml.style.css.CssElementValidation",
    super := "CssElementView",
    interfaces := #["ValidationInterface"],
    isInterface := false,
    fields := #[("logUtil_CssElementValidation", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CssElementValidation


