-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ShippingMethodsData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ShippingMethodsData",
    javaName := "org.allbinary.business.user.commerce.shipping.ShippingMethodsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("SHIPPINGMETHODSORDERSUMMARIES", (JV.str "SHIPPINGMETHODS_ORDERSUMMARIES")), ("SHIPPINGMETHODORDERSUMMARY", (JV.str "SHIPPINGMETHOD_ORDERSUMMARY")), ("SHIPPINGMETHODS", (JV.str "SHIPPINGMETHODS")), ("NAME", (JV.str "SHIPPINGMETHODS_NAME")), ("SHIPPINGCOST", (JV.str "SHIPPINGMETHOD_SHIPPINGCOST")), ("TAXRATE", (JV.str "SHIPPINGMETHOD_TAXRATE")), ("SUBTOTAL", (JV.str "SHIPPINGMETHOD_SUBTOTAL")), ("TAX", (JV.str "SHIPPINGMETHOD_TAX")), ("TOTAL", (JV.str "SHIPPINGMETHOD_TOTAL"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ShippingMethodsData


