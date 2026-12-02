-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.shipping.modules
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicWeightShippingModuleView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_shippingMethodNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "ShippingMethodData" "NAME")])
        let _ := (<- JR.call l_shippingMethodNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "ShippingMethodData" "NAME"), (<- JR.callInherited this "BasicWeightShippingModuleView" "getName_0" #[])])])
        let _ := (<- JR.call l_shippingMethodNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "ShippingMethodData" "DESCRIPTION"), (<- JR.callInherited this "BasicWeightShippingModuleView" "getDescription_0" #[])])])
        return l_shippingMethodNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicWeightShippingModuleView" "commonStrings") "EXCEPTION"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
        return l_document
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicWeightShippingModuleView" "commonStrings") "EXCEPTION"), this, (JV.str "toXmlDoc"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.getField (<- JR.getInherited this "BasicWeightShippingModuleView" "commonStrings") "NOT_IMPLEMENTED")
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicWeightShippingModuleView" "commonStrings") "EXCEPTION"), this, (JV.str "view"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicWeightShippingModule" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicWeightShippingModuleView",
    javaName := "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView",
    super := "BasicWeightShippingModule",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicWeightShippingModuleView


