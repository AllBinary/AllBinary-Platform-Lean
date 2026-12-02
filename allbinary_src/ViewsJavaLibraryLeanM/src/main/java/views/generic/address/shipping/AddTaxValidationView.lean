-- Generated Code Do Not Modify
-- package views.generic.address.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AddTaxValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AddTaxValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        JR.setInherited this "AddTaxValidationView" "streetAddress" (<- JR.new "StreetAddress" #[(<- JR.callInherited this "AddTaxValidationView" "getRequest_0" #[])])
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])])
        let mut l_taxInterface : JV := (<- JR.call (<- JR.callStatic "TaxFactory" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getInherited this "AddTaxValidationView" "abeClientInformation"), l_storeFrontInterface])
        if JR.truth (<- JR.eq l_taxInterface JV.null) then
            return (JV.bool false)
        if JR.truth (<- JR.eq (<- JR.call l_taxInterface "isValid_2" #[(<- JR.getInherited this "AddTaxValidationView" "streetAddress"), l_storeFrontInterface]) (JV.bool false)) then
            return (JV.bool false)
        let mut l_billingAddressesEntity : JV := (<- JR.new "ShippingAddressesEntity" #[(<- JR.call (<- JR.callInherited this "AddTaxValidationView" "getWeblisketSession_0" #[]) "getUserName_0" #[])])
        let mut l_streetAddressList : JV := (<- JR.call l_billingAddressesEntity "get_0" #[])
        if JR.truth (<- JR.eq l_streetAddressList JV.null) then
            return (JV.bool false)
        let mut l_size : JV := (JR.asI (<- JR.call l_streetAddressList "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_aStreetAddress : JV := (<- JR.call l_streetAddressList "get_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_aStreetAddress "getName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ShippingAddressData" "TAX")]) (JV.int 0)) then
                    return (JV.bool false)
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddTaxValidationView") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getInherited this "AddTaxValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])])
        let mut l_taxInterface : JV := (<- JR.call (<- JR.callStatic "TaxFactory" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getInherited this "AddTaxValidationView" "abeClientInformation"), l_storeFrontInterface])
        if JR.truth (<- JR.eq l_taxInterface JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Unable to Load Tax Component<br/>")])
            pure ()
        else
            if JR.truth (<- JR.eq (<- JR.call l_taxInterface "isValid_2" #[(<- JR.getInherited this "AddTaxValidationView" "streetAddress"), l_storeFrontInterface]) (JV.bool false)) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Unable to validate address with Tax Component<br/>")])
                pure ()
            pure ()
        let mut l_billingAddressesEntity : JV := (<- JR.new "ShippingAddressesEntity" #[(<- JR.call (<- JR.callInherited this "AddTaxValidationView" "getWeblisketSession_0" #[]) "getUserName_0" #[])])
        let mut l_streetAddressList : JV := (<- JR.call l_billingAddressesEntity "get_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.call l_streetAddressList "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_aStreetAddress : JV := (<- JR.call l_streetAddressList "get_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_aStreetAddress "getName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ShippingAddressData" "TAX")]) (JV.int 0)) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Not a valid tax location<br/>")])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddTaxValidationView") "put_4" #[(JV.str "Failed to create validateInfo"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Creating ValidationInfo")
        else
            throw jex1
    pure JV.null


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
    name := "AddTaxValidationView",
    javaName := "views.generic.address.shipping.AddTaxValidationView",
    super := "ShippingAddressView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_AddTaxValidationView", JV.null)],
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

end jclass_AddTaxValidationView


