-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item.option
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicOptionItemData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicOptionItemData",
    javaName := "org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("OPTION_ONE_TITLE", (JV.str "BASICOPTIONITEM_OPTION_ONE_TITLE")), ("DEFAULT_OPTION_ITEM", (JV.str "BASICOPTIONITEM_DEFAULT_OPTION_ITEM")), ("DEFAULT_OPTION_VALUE", (JV.str "BASICOPTIONITEM_DEFAULT_OPTION_VALUE")), ("OPTION_ONE_ONE_ITEM", (JV.str "BASICOPTIONITEM_OPTION_ONE_ONE_ITEM")), ("OPTION_ONE_ONE_VALUE", (JV.str "BASICOPTIONITEM_OPTION_ONE_ONE_VALUE")), ("OPTION_ONE_TWO_ITEM", (JV.str "BASICOPTIONITEM_OPTION_ONE_TWO_ITEM")), ("OPTION_ONE_TWO_VALUE", (JV.str "BASICOPTIONITEM_OPTION_ONE_TWO_VALUE")), ("OPTION_ONE_THREE_ITEM", (JV.str "BASICOPTIONITEM_OPTION_ONE_THREE_ITEM")), ("OPTION_ONE_THREE_VALUE", (JV.str "BASICOPTIONITEM_OPTION_ONE_THREE_VALUE")), ("OPTION_ONE_FOUR_ITEM", (JV.str "BASICOPTIONITEM_OPTION_ONE_FOUR_ITEM")), ("OPTION_ONE_FOUR_VALUE", (JV.str "BASICOPTIONITEM_OPTION_ONE_FOUR_VALUE")), ("OPTION_ONE_FIVE_ITEM", (JV.str "BASICOPTIONITEM_OPTION_ONE_FIVE_ITEM")), ("OPTION_ONE_FIVE_VALUE", (JV.str "BASICOPTIONITEM_OPTION_ONE_FIVE_VALUE")), ("OPTION_ONE_SIX_ITEM", (JV.str "BASICOPTIONITEM_OPTION_ONE_SIX_ITEM")), ("OPTION_ONE_SIX_VALUE", (JV.str "BASICOPTIONITEM_OPTION_ONE_SIX_VALUE")), ("OPTION_ONE_SEVEN_ITEM", (JV.str "BASICOPTIONITEM_OPTION_ONE_SEVEN_ITEM")), ("OPTION_ONE_SEVEN_VALUE", (JV.str "BASICOPTIONITEM_OPTION_ONE_SEVEN_VALUE")), ("OPTION_ONE_EIGHT_ITEM", (JV.str "BASICOPTIONITEM_OPTION_ONE_EIGHT_ITEM")), ("OPTION_ONE_EIGHT_VALUE", (JV.str "BASICOPTIONITEM_OPTION_ONE_EIGHT_VALUE")), ("OPTION_ONE_NINE_ITEM", (JV.str "BASICOPTIONITEM_OPTION_ONE_NINE_ITEM")), ("OPTION_ONE_NINE_VALUE", (JV.str "BASICOPTIONITEM_OPTION_ONE_NINE_VALUE"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicOptionItemData


