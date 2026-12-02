-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ItemView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "itemInterface") "toHashMap_0" #[])
    let mut l_keySet : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "ItemData" "ITEM")])
    let mut l_basicItemView : JV := (<- JR.new "BasicItemView" #[(<- JR.getField this "itemInterface"), (<- JR.getField this "vector")])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_basicItemView "toXmlNode_1" #[l_document])])
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_nameArray : JV := (<- JR.call l_keySet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_nameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_name : JV := (<- JR.aget l_nameArray l_index)
            let mut l_value : JV := (<- JR.call l_hashMap "get_1" #[l_name])
            l_value := (<- JR.call l_stringUtil "getNonNull_1" #[l_value])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_name, l_value])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_shippingAddressNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "StreetAddressData" "NAME")])
    let _ := (<- JR.call l_shippingAddressNode "appendChild_1" #[(<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getShippingAddress_0" #[]) "toXmlNode_1" #[l_document])])
    return l_node


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemInterface : JV := (JR.arg jargs 0)
    let mut l_vector : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "itemInterface" l_itemInterface
    JR.setField this "vector" l_vector
    pure this

initialize JR.registerClass {
    name := "ItemView",
    javaName := "org.allbinary.business.user.commerce.inventory.item.ItemView",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("itemInterface", JV.null), ("vector", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_2", #["OrderItemInterface", "BasicArrayList"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ItemView


