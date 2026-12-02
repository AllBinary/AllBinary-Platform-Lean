-- Generated Code Do Not Modify
-- package views.generic.address.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ValidationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_billingAddressesEntity : JV := (<- JR.new "ShippingAddressesEntity" #[(<- JR.call (<- JR.callInherited this "ValidationView" "getWeblisketSession_0" #[]) "getUserName_0" #[])])
    JR.setInherited this "ValidationView" "streetAddressList" (<- JR.call l_billingAddressesEntity "get_0" #[])
    if JR.truth (<- JR.eq (<- JR.getInherited this "ValidationView" "streetAddressList") JV.null) then
        return (JV.bool false)
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getInherited this "ValidationView" "streetAddressList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_streetAddress : JV := (<- JR.call (<- JR.getInherited this "ValidationView" "streetAddressList") "get_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call l_streetAddress "isValid_0" #[]) (JV.bool false)) then
                let _ := (<- JR.call (<- JR.getInherited this "ValidationView" "streetAddressList") "remove_1" #[l_streetAddress])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.lt (<- JR.call (<- JR.getInherited this "ValidationView" "streetAddressList") "size_0" #[]) (JV.int 1)) then
        return (JV.bool false)
    return (JV.bool true)


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.str "No Shipping Addresses to display.<br />")


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "ShippingAddressesView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ShippingAddressesView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ValidationView",
    javaName := "views.generic.address.shipping.ValidationView",
    super := "ShippingAddressesView",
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

end jclass_ValidationView


