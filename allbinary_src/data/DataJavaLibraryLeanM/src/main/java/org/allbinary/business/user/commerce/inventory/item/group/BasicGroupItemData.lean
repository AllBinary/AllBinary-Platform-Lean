-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item.group
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicGroupItemData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicGroupItemData",
    javaName := "org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("ITEM_ONE", (JV.str "BASICGROUPITEM_ONE")), ("ITEM_TWO", (JV.str "BASICGROUPITEM_TWO")), ("ITEM_THREE", (JV.str "BASICGROUPITEM_THREE")), ("ITEM_FOUR", (JV.str "BASICGROUPITEM_FOUR")), ("ITEM_FIVE", (JV.str "BASICGROUPITEM_FIVE")), ("ITEM_SIX", (JV.str "BASICGROUPITEM_SIX")), ("ITEM_SEVEN", (JV.str "BASICGROUPITEM_SEVEN")), ("ITEM_EIGHT", (JV.str "BASICGROUPITEM_EIGHT")), ("ITEM_NINE", (JV.str "BASICGROUPITEM_NINE")), ("ITEM_TEN", (JV.str "BASICGROUPITEM_TEN"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicGroupItemData


