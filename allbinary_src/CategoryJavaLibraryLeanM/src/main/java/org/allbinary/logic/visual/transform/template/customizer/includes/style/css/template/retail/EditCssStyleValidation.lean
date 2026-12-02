-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EditCssStyleValidation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "CssStyleValidation" this "isValid_0" #[])


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "CssStyleValidation" this "validationInfo_0" #[])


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
    let _ := (<- JR.call l_styleNode "appendChild_1" #[(<- JR.call (<- JR.new "ColorsView" #[]) "toXmlNode_1" #[l_document])])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getInherited this "EditCssStyleValidation" "cssStyleElementVector") "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_styleDomNodeInterface : JV := (<- JR.call (<- JR.getInherited this "EditCssStyleValidation" "cssStyleElementVector") "get_1" #[l_i])
            let _ := (<- JR.call l_styleNode "appendChild_1" #[(<- JR.call l_styleDomNodeInterface "toXmlNode_1" #[l_document])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CssStyleValidation" this #[]
    let _ <- jfields this
    pure this


def jinit_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CssStyleValidation" this #[l_document]
    let _ <- jfields this
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CssStyleValidation" this #[l_hashMap]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "EditCssStyleValidation",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation",
    super := "CssStyleValidation",
    interfaces := #["ValidationInterface", "DomNodeInterface"],
    isInterface := false,
    fields := #[],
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

end jclass_EditCssStyleValidation


