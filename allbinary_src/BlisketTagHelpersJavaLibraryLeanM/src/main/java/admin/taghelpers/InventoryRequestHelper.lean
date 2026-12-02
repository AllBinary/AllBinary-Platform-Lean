-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_dataMappingInterface : JV := (<- JR.call this "getItemInterface_0" #[])
        let mut l_values : JV := (<- JR.call l_dataMappingInterface "toVector_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "insert_1" #[l_values])
        let mut l_success : JV := (JV.str "Successfully Added Product")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "insert()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to add item to Inventory")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "insert()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_dataMappingInterface : JV := (<- JR.call this "getItemInterface_0" #[])
        let mut l_id : JV := (<- JR.call l_dataMappingInterface "getKey_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "deleteWhere_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), l_id])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Successfully Removed the item with ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "=")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_id])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " from to the Inventory table")])
        let mut l_success : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (<- JR.getField (<- JR.getInherited this "InventoryRequestHelper" "tagStrings") "DO_START_TAG")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to remove item with from Inventory")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryRequestHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "InventoryRequestHelper" "tagStrings") "DO_START_TAG"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "delete_0" #[])
        let _ := (<- JR.call this "insert_0" #[])
        let mut l_success : JV := (JV.str "Item Successfully Updated")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed To Update Item")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_getItemInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "itemInterface")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ModifyTable" this #[]
    let _ <- jfields this
    let mut l_inventoryTag : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getStatic "AbTagData" "PARENT")])
    let mut l_itemView : JV := (<- JR.call (<- JR.callStatic "InventoryItemViewParentTagHelper" "getInstance_0" #[]) "getInventoryItemView_1" #[l_inventoryTag])
    JR.setField this "itemInterface" (<- JR.call l_itemView "getItemInterface_0" #[])
    pure this

initialize JR.registerClass {
    name := "InventoryRequestHelper",
    javaName := "admin.taghelpers.InventoryRequestHelper",
    super := "ModifyTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicItemData", JV.null), ("itemInterface", JV.null)],
    statics := #[],
    methods := #[
        ("insert_0", #[], false, m_insert_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("update_0", #[], false, m_update_0), 
        ("getItemInterface_0", #[], false, m_getItemInterface_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryRequestHelper


