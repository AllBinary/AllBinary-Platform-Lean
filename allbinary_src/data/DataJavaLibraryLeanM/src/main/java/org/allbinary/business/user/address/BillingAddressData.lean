-- Generated Code Do Not Modify
-- package org.allbinary.business.user.address
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BillingAddressData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BillingAddressData",
    javaName := "org.allbinary.business.user.address.BillingAddressData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("MAX", (JR.asI (JV.int 255))), ("MIN", (JR.asI (JV.int 0))), ("MULTIPLE", (JV.str "BILLINGADDRESSES")), ("STATES", (JV.str "BILLINGADDRESS_STATES")), ("SETTOSHIPPINGADDRESS", (JV.str "Set To Shipping Address")), ("SELECT", (JV.str "Select Billing Address")), ("SETTOSHIPPINGADDRESSNAME", (JV.str "SETTOSHIPPINGADDRESS")), ("BILLINGADDRESSES", (JV.str "BILLINGADDRESSES")), ("BILLINGADDRESS", (JV.str "BILLINGADDRESS")), ("ID", (JV.str "BILLINGADDRESS_ID")), ("ADDRESS", (JV.str "BILLINGADDRESS_ADDRESS")), ("NAME", (JV.str "BILLINGADDRESS_NAME")), ("STREET", (JV.str "BILLINGADDRESS_STREET")), ("CITY", (JV.str "BILLINGADDRESS_CITY")), ("STATE", (JV.str "BILLINGADDRESS_STATE")), ("CODE", (JV.str "BILLINGADDRESS_CODE")), ("COUNTRY", (JV.str "BILLINGADDRESS_COUNTRY"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BillingAddressData


