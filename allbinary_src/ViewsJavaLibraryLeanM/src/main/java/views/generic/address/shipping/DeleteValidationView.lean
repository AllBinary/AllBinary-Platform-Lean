-- Generated Code Do Not Modify
-- package views.generic.address.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DeleteValidationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.call (<- JR.callInherited this "DeleteValidationView" "getWeblisketSession_0" #[]) "getUserName_0" #[]) JV.null) then
        return (JV.bool false)
    let mut l_billingAddressesEntity : JV := (<- JR.new "ShippingAddressesEntity" #[(<- JR.call (<- JR.callInherited this "DeleteValidationView" "getWeblisketSession_0" #[]) "getUserName_0" #[])])
    JR.setInherited this "DeleteValidationView" "streetAddress" (<- JR.call l_billingAddressesEntity "get_1" #[(<- JR.new "Integer" #[(<- JR.getField this "value")])])
    if JR.truth (<- JR.eq (<- JR.getInherited this "DeleteValidationView" "streetAddress") JV.null) then
        return (JV.bool false)
    return (<- JR.call (<- JR.getInherited this "DeleteValidationView" "streetAddress") "isValid_0" #[])


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getInherited this "DeleteValidationView" "streetAddress") "validationInfo_0" #[])


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "ShippingAddressView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ShippingAddressView" this #[l_transformInfoInterface]
    let _ <- jfields this
    let mut l_httpTransformInfoInterface : JV := (<- JR.call this "getTransformInfoInterface_0" #[])
    JR.setField this "value" (<- JR.call (<- JR.call (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[]) "getRequest_0" #[]) "getParameter_1" #[(<- JR.getStatic "StreetAddressData" "ID")])
    pure this

initialize JR.registerClass {
    name := "DeleteValidationView",
    javaName := "views.generic.address.shipping.DeleteValidationView",
    super := "ShippingAddressView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("value", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DeleteValidationView


