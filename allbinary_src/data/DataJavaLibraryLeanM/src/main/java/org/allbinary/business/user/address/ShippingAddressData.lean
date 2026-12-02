-- Generated Code Do Not Modify
-- package org.allbinary.business.user.address
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ShippingAddressData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ShippingAddressData",
    javaName := "org.allbinary.business.user.address.ShippingAddressData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("SETTOBILLINGADDRESS", (JV.str "Set To Billing Address")), ("SELECT", (JV.str "Select Shipping Address")), ("SELECTNAME", (JV.str "SELECTSHIPPINGADDRESS")), ("MULTIPLE", (JV.str "SHIPPINGADDRESSES")), ("SHIPPINGADDRESSES", (JV.str "SHIPPINGADDRESSES")), ("SHIPPINGADDRESS", (JV.str "SHIPPINGADDRESS")), ("ID", (JV.str "SHIPPINGADDRESS_ID")), ("ADDRESS", (JV.str "SHIPPINGADDRESS_ADDRESS")), ("NAME", (JV.str "SHIPPINGADDRESS_NAME")), ("STREET", (JV.str "SHIPPINGADDRESS_STREET")), ("CITY", (JV.str "SHIPPINGADDRESS_CITY")), ("STATE", (JV.str "SHIPPINGADDRESS_STATE")), ("CODE", (JV.str "SHIPPINGADDRESS_CODE")), ("COUNTRY", (JV.str "SHIPPINGADDRESS_COUNTRY")), ("TAX", (JV.str "SHIPPINGADDRESS_TAX"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ShippingAddressData


