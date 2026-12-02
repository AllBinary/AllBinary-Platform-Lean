-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DownloadItemsRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_vector : JV := (<- JR.call (<- JR.getField this "downloadableItem") "toVector_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "DownloadItemsEntityFactory" "getInstance_0" #[]) "getDownloadItemsEntityInstance_0" #[]) "insert_1" #[l_vector])
        let mut l_success : JV := (<- JR.concat (<- JR.concat (JV.str "Successfully inserted ") (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[])) (JV.str " into downloaditems table"))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "insert()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (<- JR.concat (<- JR.concat (JV.str "Failed to insert ") (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[])) (JV.str " into downloaditems table"))
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "inserts()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "DownloadItemsEntityFactory" "getInstance_0" #[]) "getDownloadItemsEntityInstance_0" #[]) "delete_1" #[(<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[])])
        let mut l_success : JV := (JV.str "Successfully deleted")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "delete()")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to delete")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Update Successful")
        let mut l_values : JV := (<- JR.call (<- JR.getField this "downloadableItem") "toHashMap_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "DownloadItemsEntityFactory" "getInstance_0" #[]) "getDownloadItemsEntityInstance_0" #[]) "update_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]) (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")) l_success), this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (<- JR.concat (JV.str "Failed to update: ") (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]))
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ModifyTable" this #[]
    let _ <- jfields this
    let mut l_inventoryTag : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "AbTagData" "PARENT")])
    let mut l_inventoryItemViewParentTagHelper : JV := (<- JR.callStatic "InventoryItemViewParentTagHelper" "getInstance_0" #[])
    let mut l_downloadableInventoryItemView : JV := (<- JR.call l_inventoryItemViewParentTagHelper "getDownloadableInventoryItemView_1" #[l_inventoryTag])
    JR.setField this "downloadableItem" (<- JR.call l_downloadableInventoryItemView "getDownloadableItem_0" #[])
    pure this

initialize JR.registerClass {
    name := "DownloadItemsRequestHelper",
    javaName := "admin.taghelpers.DownloadItemsRequestHelper",
    super := "ModifyTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("downloadableItem", JV.null)],
    statics := #[],
    methods := #[
        ("insert_0", #[], false, m_insert_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("update_0", #[], false, m_update_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DownloadItemsRequestHelper


