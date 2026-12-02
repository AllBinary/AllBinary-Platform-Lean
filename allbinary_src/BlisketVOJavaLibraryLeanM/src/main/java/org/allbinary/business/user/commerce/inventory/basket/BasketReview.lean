-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.basket
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasketReview

def jfields (this : JV) : JM JV := do
    JR.setField this "items" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_addItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_item : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "items") "add_1" #[l_item])
    pure JV.null


def m_getItems_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "items")


def m_removeItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_itemArray : JV := (<- JR.call (<- JR.getField this "items") "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_itemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.aget l_itemArray l_index)
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_item "getId_0" #[]) "compareTo_1" #[l_id]) (JV.int 0)) then
                let _ := (<- JR.call (<- JR.getField this "items") "remove_1" #[l_item])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_adjustItem_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_num : JV := (JR.arg jargs 1)
    let mut l_itemArray : JV := (<- JR.call (<- JR.getField this "items") "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_itemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.aget l_itemArray l_index)
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_item "getId_0" #[]) "compareTo_1" #[l_id]) (JV.int 0)) then
                let _ := (<- JR.call l_item "setNumber_1" #[l_num])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getTotalWeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_weightFloat : JV := (JR.asF (JV.float 0.0))
    let mut l_itemArray : JV := (<- JR.call (<- JR.getField this "items") "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_itemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.aget l_itemArray l_index)
            l_weightFloat := (JR.castLike l_weightFloat (<- JR.add l_weightFloat (<- JR.call (<- JR.new "Float" #[(<- JR.call l_item "getWeight_0" #[])]) "floatValue_0" #[])))
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call (<- JR.new "Float" #[l_weightFloat]) "toString_0" #[])


def m_getNumberOfItems_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "items") "size_0" #[])])


def m_getIds_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_idSet : JV := (<- JR.new "HashSet" #[])
    let mut l_itemArray : JV := (<- JR.call (<- JR.getField this "items") "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_itemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.aget l_itemArray l_index)
            let _ := (<- JR.call l_idSet "add_1" #[(<- JR.call l_item "getId_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_idSet


def m_getNumberOf_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_itemArray : JV := (<- JR.call (<- JR.getField this "items") "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_itemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.aget l_itemArray l_index)
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_item "getId_0" #[]) "compareTo_1" #[l_id]) (JV.int 0)) then
                return (<- JR.new "Integer" #[(<- JR.call l_item "getNumber_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.new "Integer" #[(JV.int 0)])


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "BasketData" "BASKET")])
    let mut l_itemArray : JV := (<- JR.call (<- JR.getField this "items") "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_itemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.aget l_itemArray l_index)
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call (<- JR.new "ItemView" #[l_item, (<- JR.new "BasicArrayListD" #[])]) "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasketReview",
    javaName := "org.allbinary.business.user.commerce.inventory.basket.BasketReview",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("items", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("addItem_1", #["Item"], false, m_addItem_1), 
        ("getItems_0", #[], false, m_getItems_0), 
        ("removeItem_1", #["String"], false, m_removeItem_1), 
        ("adjustItem_2", #["String", "String"], false, m_adjustItem_2), 
        ("getTotalWeight_0", #[], false, m_getTotalWeight_0), 
        ("getNumberOfItems_0", #[], false, m_getNumberOfItems_0), 
        ("getIds_0", #[], false, m_getIds_0), 
        ("getNumberOf_1", #["String"], false, m_getNumberOf_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasketReview


