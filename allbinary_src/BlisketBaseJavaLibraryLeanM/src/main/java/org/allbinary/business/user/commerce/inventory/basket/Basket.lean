-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.basket
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Basket

def jfields (this : JV) : JM JV := do
    JR.setField this "items" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addItem_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_num : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "items") "containsKey_1" #[l_id]) then
        let mut l_oldNumStr : JV := (<- JR.new "String" #[(<- JR.call (<- JR.getField this "items") "get_1" #[l_id])])
        let mut l_oldNumInt : JV := (<- JR.callStatic "Integer" "valueOf_1" #[l_oldNumStr])
        let mut l_numInt : JV := (<- JR.callStatic "Integer" "valueOf_1" #[l_num])
        let mut l_newNumInt : JV := (<- JR.new "Integer" #[(<- JR.add (<- JR.call l_oldNumInt "intValue_0" #[]) (<- JR.call l_numInt "intValue_0" #[]))])
        let _ := (<- JR.call (<- JR.getField this "items") "put_2" #[l_id, (<- JR.call l_newNumInt "toString_0" #[])])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "items") "put_2" #[l_id, l_num])
        pure ()
    pure JV.null


def m_removeItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "items") "remove_1" #[l_id])
    pure JV.null


def m_adjustItem_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_num : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.gt (<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[l_num]) "intValue_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "items") "put_2" #[l_id, l_num])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "items") "remove_1" #[l_id])
        pure ()
    pure JV.null


def m_getTotalWeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemsAndNumberInBasket : JV := (<- JR.call this "getItems_0" #[])
    let mut l_totalWeight : JV := (<- JR.new "Money" #[])
    if JR.truth (<- JR.gt (<- JR.call l_itemsAndNumberInBasket "size_0" #[]) (JV.int 0)) then
        let mut l_items : JV := (<- JR.call l_itemsAndNumberInBasket "keySet_0" #[])
        let mut l_product : JV := JV.null
        let mut l_weightFloat : JV := JV.null
        let mut l_itemArray : JV := (<- JR.call l_items "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_itemArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_product := (<- JR.new "String" #[(<- JR.aget l_itemArray l_index)])
                l_weightFloat := (<- JR.new "Float" #[(<- JR.call (<- JR.new "InventoryEntity" #[]) "getWeight_1" #[l_product])])
                l_weightFloat := (<- JR.new "Float" #[(<- JR.mul (<- JR.call (<- JR.call this "getNumberOf_1" #[l_product]) "floatValue_0" #[]) (<- JR.call l_weightFloat "floatValue_0" #[]))])
                let _ := (<- JR.call l_totalWeight "add_1" #[(<- JR.call l_weightFloat "toString_0" #[])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return (<- JR.call l_totalWeight "toString_0" #[])


def m_getNumberOfItems_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "items") "size_0" #[])])


def m_getIds_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_set : JV := (<- JR.call (<- JR.getField this "items") "keySet_0" #[])
    return l_set


def m_getItems_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "items")


def m_getNumberOf_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_product : JV := (JR.arg jargs 0)
    let mut l_numStr : JV := (<- JR.call (<- JR.getField this "items") "get_1" #[l_product])
    return (<- JR.callStatic "Integer" "valueOf_1" #[l_numStr])


def m_getSubTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemsAndNumberInBasket : JV := (<- JR.call this "getItems_0" #[])
    let mut l_subTotal : JV := (<- JR.new "Money" #[])
    if JR.truth (<- JR.gt (<- JR.call l_itemsAndNumberInBasket "size_0" #[]) (JV.int 0)) then
        let mut l_items : JV := (<- JR.call l_itemsAndNumberInBasket "keySet_0" #[])
        let mut l_inventoryEntityFactory : JV := (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[])
        let mut l_inventoryEntity : JV := (<- JR.call l_inventoryEntityFactory "getInventoryEntityInstance_0" #[])
        let mut l_itemArray : JV := (<- JR.call l_items "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_itemArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_product : JV := (<- JR.new "String" #[(<- JR.aget l_itemArray l_index)])
                let mut l_itemInterface : JV := (<- JR.call l_inventoryEntity "getItem_1" #[l_product])
                let mut l_productTotal : JV := (<- JR.call l_itemInterface "getPrice_0" #[])
                let _ := (<- JR.call l_productTotal "multiply_1" #[(<- JR.call (<- JR.call this "getNumberOf_1" #[l_product]) "intValue_0" #[])])
                let _ := (<- JR.call l_subTotal "add_1" #[(<- JR.call l_productTotal "toString_0" #[])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_subTotal


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "Basket",
    javaName := "org.allbinary.business.user.commerce.inventory.basket.Basket",
    super := "Object",
    interfaces := #["BasketInterface", "Serializable"],
    isInterface := false,
    fields := #[("items", JV.null)],
    statics := #[],
    methods := #[
        ("addItem_2", #["String", "String"], false, m_addItem_2), 
        ("removeItem_1", #["String"], false, m_removeItem_1), 
        ("adjustItem_2", #["String", "String"], false, m_adjustItem_2), 
        ("getTotalWeight_0", #[], false, m_getTotalWeight_0), 
        ("getNumberOfItems_0", #[], false, m_getNumberOfItems_0), 
        ("getIds_0", #[], false, m_getIds_0), 
        ("getItems_0", #[], false, m_getItems_0), 
        ("getNumberOf_1", #["String"], false, m_getNumberOf_1), 
        ("getSubTotal_0", #[], false, m_getSubTotal_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Basket


