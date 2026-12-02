-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicItemData

def jfields (this : JV) : JM JV := do
    JR.setField this "ITEM" (JV.str "BASICITEM")
    JR.setField this "TOTAL" (JV.str "BASICITEM_TOTAL")
    JR.setField this "ID" (JV.str "BASICITEM_ID")
    JR.setField this "NUMBER" (JV.str "BASICITEM_NUMBER")
    JR.setField this "INBASKETS" (JV.str "BASICITEM_IN_BASKETS")
    JR.setField this "WEIGHT" (JV.str "BASICITEM_WEIGHT")
    JR.setField this "NEWORUSED" (JV.str "BASICITEM_NEW_OR_USED")
    JR.setField this "SUMMARY" (JV.str "BASICITEM_SUMMARY")
    JR.setField this "DISTRIBUTOR" (JV.str "BASICITEM_DISTRIBUTOR")
    JR.setField this "IDUSEDBYDISTRIBUTOR" (JV.str "BASICITEM_IDUSEDBYDISTRIBUTOR")
    JR.setField this "PRODUCEDBY" (JV.str "BASICITEM_PRODUCEDBY")
    JR.setField this "PRODUCTIONDATE" (JV.str "BASICITEM_PRODUCTIONDATE")
    JR.setField this "STARTPRODUCTIONDATE" (JV.str "BASICITEM_STARTPRODUCTIONDATE")
    JR.setField this "DESCRIPTION" (JV.str "BASICITEM_DESCRIPTION")
    JR.setField this "KEYWORDS" (JV.str "BASICITEM_KEYWORDS")
    JR.setField this "CATEGORY" (JV.str "BASICITEM_CATEGORY")
    JR.setField this "TYPE" (JV.str "BASICITEM_TYPE")
    JR.setField this "IMAGE" (JV.str "BASICITEM_IMG")
    JR.setField this "SMALLIMAGE" (JV.str "BASICITEM_SMALL_IMG")
    JR.setField this "MEDIUMIMAGE" (JV.str "BASICITEM_MEDIUM_IMG")
    JR.setField this "LARGEIMAGE" (JV.str "BASICITEM_LARGE_IMG")
    JR.setField this "PRICE" (JV.str "BASICITEM_PRICE")
    JR.setField this "COMMENT" (JV.str "BASICITEM_COMMENT")
    JR.setField this "CUSTOMS" (JV.str "BASICITEM_CUSTOMS")
    JR.setField this "DOWNLOADS" (JV.str "BASICITEM_DOWNLOADS")
    JR.setField this "GROUPS" (JV.str "BASICITEM_GROUPS")
    JR.setField this "OPTIONS" (JV.str "BASICITEM_OPTIONS")
    JR.setField this "PERMISSIONS" (JV.str "BASICITEM_PERMISSIONS")
    JR.setField this "SPECIALS" (JV.str "BASICITEM_SPECIALS")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BasicItemData" "instance" (<- JR.new "BasicItemData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BasicItemData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicItemData",
    javaName := "org.allbinary.business.user.commerce.inventory.item.BasicItemData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ITEM", JV.null), ("TOTAL", JV.null), ("ID", JV.null), ("NUMBER", JV.null), ("INBASKETS", JV.null), ("WEIGHT", JV.null), ("NEWORUSED", JV.null), ("SUMMARY", JV.null), ("DISTRIBUTOR", JV.null), ("IDUSEDBYDISTRIBUTOR", JV.null), ("PRODUCEDBY", JV.null), ("PRODUCTIONDATE", JV.null), ("STARTPRODUCTIONDATE", JV.null), ("DESCRIPTION", JV.null), ("KEYWORDS", JV.null), ("CATEGORY", JV.null), ("TYPE", JV.null), ("IMAGE", JV.null), ("SMALLIMAGE", JV.null), ("MEDIUMIMAGE", JV.null), ("LARGEIMAGE", JV.null), ("PRICE", JV.null), ("COMMENT", JV.null), ("CUSTOMS", JV.null), ("DOWNLOADS", JV.null), ("GROUPS", JV.null), ("OPTIONS", JV.null), ("PERMISSIONS", JV.null), ("SPECIALS", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicItemData


