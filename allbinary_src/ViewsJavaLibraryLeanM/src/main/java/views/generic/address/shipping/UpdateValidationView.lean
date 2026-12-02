-- Generated Code Do Not Modify
-- package views.generic.address.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UpdateValidationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setInherited this "UpdateValidationView" "streetAddress" (<- JR.new "StreetAddress" #[(<- JR.callInherited this "UpdateValidationView" "getRequest_0" #[])])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getInherited this "UpdateValidationView" "streetAddress") "isValid_0" #[]) (JV.bool false)) then
        return (JV.bool false)
    return (<- JR.call (<- JR.getInherited this "UpdateValidationView" "streetAddress") "isValid_0" #[])


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getInherited this "UpdateValidationView" "streetAddress") "validationInfo_0" #[])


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
    pure this

initialize JR.registerClass {
    name := "UpdateValidationView",
    javaName := "views.generic.address.shipping.UpdateValidationView",
    super := "ShippingAddressView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[],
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

end jclass_UpdateValidationView


