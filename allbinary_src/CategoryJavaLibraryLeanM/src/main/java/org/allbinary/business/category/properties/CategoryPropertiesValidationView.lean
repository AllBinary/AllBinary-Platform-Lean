-- Generated Code Do Not Modify
-- package org.allbinary.business.category.properties
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryPropertiesValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getInherited this "CategoryPropertiesValidationView" "categoryPropertiesInterface") "isValid_0" #[])


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "CategoryPropertiesValidationView" "categoryPropertiesInterface") "validationInfo_0" #[])])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate validation info error"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Data")
        else
            throw jex0
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPropertiesInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CategoryPropertiesView" this #[l_categoryPropertiesInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CategoryPropertiesValidationView",
    javaName := "org.allbinary.business.category.properties.CategoryPropertiesValidationView",
    super := "CategoryPropertiesView",
    interfaces := #["ValidationInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("jinit_1", #["CategoryPropertiesInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryPropertiesValidationView


