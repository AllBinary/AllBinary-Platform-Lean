-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.order
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OrderData",
    javaName := "org.allbinary.business.user.commerce.inventory.order.OrderData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("ORDERS", (JV.str "ORDERS")), ("ORDER", (JV.str "ORDER")), ("ID", (JV.str "ORDER_ID")), ("CUSTOMERCOMMENT", (JV.str "ORDER_CUSTOMER_COMMENT")), ("CUSTOMERCANCELCOMMENT", (JV.str "ORDER_CUSTOMER_CANCEL_COMMENT")), ("STORECOMMENT", (JV.str "ORDER_STORE_COMMENT")), ("STORECANCELCOMMENT", (JV.str "ORDER_STORE_CANCEL_COMMENT"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderData


