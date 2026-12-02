-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontInventoryStatistics

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getNumber_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.getField this "totalNumberOfItems")])


def m_getTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "totalInventorySaleValueMoney")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontInventoryStatisticsData" "getInstance_0" #[]) "NUMBEROFITEMS"), (<- JR.call (<- JR.call this "getNumber_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontInventoryStatisticsData" "getInstance_0" #[]) "TOTALVALUE"), (<- JR.call (<- JR.call this "getTotal_0" #[]) "toString_0" #[])])
    return l_hashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "totalInventorySaleValueMoney" (<- JR.new "Money" #[])
    let mut l_inventoryEntityInterface : JV := (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[])
    let mut l_itemVector : JV := (<- JR.call l_inventoryEntityInterface "getItems_1" #[l_storeFrontInterface])
    let mut l_size : JV := (JR.asI (<- JR.call l_itemVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_itemInterface : JV := (<- JR.call l_itemVector "get_1" #[l_index])
            let mut l_numberInStock : JV := (JR.asI (<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call l_itemInterface "getNumber_0" #[])]) "intValue_0" #[]))
            JR.setField this "totalNumberOfItems" (JR.asJ (<- JR.add (<- JR.getField this "totalNumberOfItems") (JR.toJ l_numberInStock)))
            let mut l_itemPriceMoney : JV := (<- JR.call l_itemInterface "getPrice_0" #[])
            let _ := (<- JR.call l_itemPriceMoney "multiply_1" #[l_numberInStock])
            let _ := (<- JR.call (<- JR.getField this "totalInventorySaleValueMoney") "add_1" #[(<- JR.call l_itemPriceMoney "toString_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "StoreFrontInventoryStatistics",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics",
    super := "Object",
    interfaces := #["StoreFrontInventoryStatisticsInterface"],
    isInterface := false,
    fields := #[("totalNumberOfItems", (JV.long 0)), ("totalInventorySaleValueMoney", JV.null)],
    statics := #[],
    methods := #[
        ("getNumber_0", #[], false, m_getNumber_0), 
        ("getTotal_0", #[], false, m_getTotal_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("jinit_1", #["StoreFrontInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontInventoryStatistics


