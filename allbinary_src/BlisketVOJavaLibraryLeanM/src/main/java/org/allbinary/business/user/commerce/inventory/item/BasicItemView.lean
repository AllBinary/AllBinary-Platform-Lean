-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicItemView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "toXmlNode")])
        pure ()
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "itemInterface") "toHashMap_0" #[])
    let mut l_EMPTY_STRING : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "IMAGE"), l_EMPTY_STRING])
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_keySet : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ITEM")])
    let mut l_nameArray : JV := (<- JR.call l_keySet "toArray_0" #[])
    let mut l_size2 : JV := (JR.asI (<- JR.alen l_nameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            let mut l_name : JV := (<- JR.aget l_nameArray l_index)
            let mut l_value : JV := (<- JR.call l_hashMap "get_1" #[l_name])
            l_value := (<- JR.call l_stringUtil "getNonNull_1" #[l_value])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_name, l_value])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_totalNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.getField this "basicItemData") "TOTAL"), (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getTotal_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_node "appendChild_1" #[l_totalNode])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "vector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_domNodeInterface : JV := (<- JR.call (<- JR.getField this "vector") "get_1" #[l_index])
            let mut l_customNode : JV := (<- JR.call l_domNodeInterface "toXmlNode_1" #[l_document])
            let _ := (<- JR.call l_node "appendChild_1" #[l_customNode])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemInterface : JV := (JR.arg jargs 0)
    let mut l_vector : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "itemInterface" l_itemInterface
    JR.setField this "vector" l_vector
    pure this

initialize JR.registerClass {
    name := "BasicItemView",
    javaName := "org.allbinary.business.user.commerce.inventory.item.BasicItemView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("basicItemData", JV.null), ("itemInterface", JV.null), ("vector", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_2", #["ItemInterface", "BasicArrayList"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicItemView


