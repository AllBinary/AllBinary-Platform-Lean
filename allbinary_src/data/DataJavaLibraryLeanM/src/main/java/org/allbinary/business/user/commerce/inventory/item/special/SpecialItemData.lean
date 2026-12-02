-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item.special
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SpecialItemData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SpecialItemData",
    javaName := "org.allbinary.business.user.commerce.inventory.item.special.SpecialItemData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("START_TIME", (JV.str "SPECIALITEM_START_TIME")), ("END_TIME", (JV.str "SPECIALITEM_END_TIME"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SpecialItemData


