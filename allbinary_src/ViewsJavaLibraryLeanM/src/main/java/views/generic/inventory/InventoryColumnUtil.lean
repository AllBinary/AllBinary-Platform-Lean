-- Generated Code Do Not Modify
-- package views.generic.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryColumnUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InventoryColumnUtil" "instance" (<- JR.new "InventoryColumnUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InventoryColumnUtil" "instance")


def m_getColumnWhereLike_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inventoryEntity : JV := (JR.arg jargs 0)
    let mut l_category : JV := (JR.arg jargs 1)
    let mut l_column : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Start Category: ") l_category), this, (JV.str "getKeywords")])
    let mut l_keywords : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_vectorOfHashMaps : JV := (<- JR.call l_inventoryEntity "getAllRows_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vectorOfHashMaps "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_hashMap : JV := (<- JR.call l_vectorOfHashMaps "get_1" #[l_index])
            let mut l_categoryName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "CATEGORY")])
            if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_categoryName])) (do pure (<- JR.call l_categoryName "startsWith_1" #[l_category]))) then
                let _ := (<- JR.call l_keywords "add_1" #[(<- JR.call l_hashMap "get_1" #[l_column])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_keywords


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InventoryColumnUtil",
    javaName := "views.generic.inventory.InventoryColumnUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicItemData", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getColumnWhereLike_3", #["InventoryEntity", "String", "String"], false, m_getColumnWhereLike_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryColumnUtil


