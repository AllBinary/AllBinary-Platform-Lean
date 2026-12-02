-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CssStyleValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_isValid : JV := (JV.bool true)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "CssStyleValidation" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "CssStyleValidation" "commonStrings") "IS_VALID")])
            pure ()
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "cssStyleElementVector") "size_0" #[]))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_styleValidationInterface : JV := (<- JR.call (<- JR.getField this "cssStyleElementVector") "get_1" #[l_i])
                if JR.truth (JR.not (<- JR.call (<- JR.call l_styleValidationInterface "isValid_0" #[]) "booleanValue_0" #[])) then
                    l_isValid := (JV.bool false)
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "End: ") l_isValid), this, (<- JR.getField (<- JR.getInherited this "CssStyleValidation" "commonStrings") "IS_VALID")])
            pure ()
        return l_isValid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "CssStyleValidation" "commonStrings") "IS_VALID"), l_e])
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
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "StylesData" "getInstance_0" #[]) "NAME")])
    let mut l_styleNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "StyleData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call l_node "appendChild_1" #[l_styleNode])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "cssStyleElementVector") "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_styleDomNodeInterface : JV := (<- JR.call (<- JR.getField this "cssStyleElementVector") "get_1" #[l_i])
            let _ := (<- JR.call l_styleNode "appendChild_1" #[(<- JR.call l_styleDomNodeInterface "toXmlNode_1" #[l_document])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "cssStyleElementVector" (<- JR.new "BasicArrayListD" #[])
    pure this


def jinit_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "cssStyleElementVector" (<- JR.call (<- JR.callStatic "StylesValidationFactory" "getInstance_0" #[]) "getInstance_1" #[l_document])
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "cssStyleElementVector" (<- JR.callStatic "StylesValidationFactory" "getInstance_1" #[l_hashMap])
    pure this

initialize JR.registerClass {
    name := "CssStyleValidation",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation",
    super := "Validation",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("cssStyleElementVector", JV.null)],
    statics := #[],
    methods := #[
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

end jclass_CssStyleValidation


