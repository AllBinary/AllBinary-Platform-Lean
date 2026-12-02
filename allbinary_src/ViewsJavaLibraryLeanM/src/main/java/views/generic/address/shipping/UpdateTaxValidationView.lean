-- Generated Code Do Not Modify
-- package views.generic.address.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UpdateTaxValidationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setInherited this "UpdateTaxValidationView" "streetAddress" (<- JR.new "StreetAddress" #[(<- JR.callInherited this "UpdateTaxValidationView" "getRequest_0" #[])])
    let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.callStatic "TaxFactory" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getInherited this "UpdateTaxValidationView" "abeClientInformation"), l_storeFrontInterface]) "isValid_2" #[(<- JR.getInherited this "UpdateTaxValidationView" "streetAddress"), l_storeFrontInterface]) (JV.bool false)) then
        return (JV.bool false)
    let mut l_billingAddressesEntity : JV := (<- JR.new "ShippingAddressesEntity" #[(<- JR.call (<- JR.callInherited this "UpdateTaxValidationView" "getWeblisketSession_0" #[]) "getUserName_0" #[])])
    let mut l_streetAddressList : JV := (<- JR.call l_billingAddressesEntity "get_0" #[])
    if JR.truth (<- JR.eq l_streetAddressList JV.null) then
        return (JV.bool false)
    let mut l_count : JV := (JR.asI (JV.int 0))
    let mut l_size : JV := (JR.asI (<- JR.call l_streetAddressList "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_aStreetAddress : JV := (<- JR.call l_streetAddressList "get_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_aStreetAddress "getName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ShippingAddressData" "TAX")]) (JV.int 0)) then
                l_count := (JR.inc l_count)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.ne l_count (JV.int 1)) then
        return (JV.bool false)
    return (JV.bool true)


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.str "Unable to update tax location.")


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
    name := "UpdateTaxValidationView",
    javaName := "views.generic.address.shipping.UpdateTaxValidationView",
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

end jclass_UpdateTaxValidationView


