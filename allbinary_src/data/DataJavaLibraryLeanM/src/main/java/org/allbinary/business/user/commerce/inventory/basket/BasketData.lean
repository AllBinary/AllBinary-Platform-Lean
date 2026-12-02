-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.basket
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasketData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasketData",
    javaName := "org.allbinary.business.user.commerce.inventory.basket.BasketData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("BASKET", (JV.str "BASKET")), ("NAME", (JV.str "NAME")), ("BASKETREVIEW", (JV.str "BASKET_REVIEW")), ("TOTALWEIGHT", (JV.str "BASKET_TOTALWEIGTH")), ("ITEMTOTAL", (JV.str "BASKET_ITEMTOTAL")), ("ITEMTOTALINBASKET", (JV.str "BASKET_ITEMTOTALINBASKET")), ("SUBTOTAL", (JV.str "BASKET_SUBTOTAL")), ("ISEMPTY", (JV.str "BASKET_ISEMPTY")), ("INSERT", (JV.str "BASKET_INSERT")), ("DELETE", (JV.str "BASKET_DELETE")), ("ADJUST", (JV.str "BASKET_ADJUST"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasketData


