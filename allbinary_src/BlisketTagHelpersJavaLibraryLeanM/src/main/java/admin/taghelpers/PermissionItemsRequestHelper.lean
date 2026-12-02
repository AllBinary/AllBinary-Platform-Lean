-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PermissionItemsRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "id" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    JR.setField this "number" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "NUMBER")])
    JR.setField this "enabled" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE")])
    JR.setField this "who" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PermissionItemData" "WHO")])
    JR.setField this "what" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PermissionItemData" "WHAT")])
    JR.setField this "type" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PermissionItemData" "TYPE")])
    JR.setField this "remoteAddr" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PermissionItemData" "REMOTE_ADDR")])
    JR.setField this "startTime" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PermissionItemData" "START_TIME")])
    JR.setField this "endTime" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PermissionItemData" "END_TIME")])
    JR.setField this "price" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRICE")])
    JR.setField this "timeEntered" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])
    JR.setField this "lastModified" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])
    pure JV.null


def m_getHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), (<- JR.getField this "id")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "NUMBER"), (<- JR.getField this "number")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE"), (<- JR.getField this "enabled")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "PermissionItemData" "WHO"), (<- JR.getField this "who")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "PermissionItemData" "WHAT"), (<- JR.getField this "what")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "PermissionItemData" "TYPE"), (<- JR.getField this "type")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "PermissionItemData" "REMOTE_ADDR"), (<- JR.getField this "remoteAddr")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "PermissionItemData" "START_TIME"), (<- JR.getField this "startTime")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "PermissionItemData" "END_TIME"), (<- JR.getField this "endTime")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRICE"), (<- JR.getField this "price")])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_time])
    return l_values


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
        let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "id")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "number")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "enabled")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "who")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "what")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "type")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "remoteAddr")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "startTime")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "endTime")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "price")])
        let _ := (<- JR.call l_values "add_1" #[l_time])
        let _ := (<- JR.call l_values "add_1" #[l_time])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "PermissionItemsEntityFactory" "getInstance_0" #[]) "getPermissionItemsEntityInstance_0" #[]) "insert_1" #[l_values])
        let mut l_success : JV := (<- JR.concat (<- JR.concat (JV.str "Successfully inserted ") (<- JR.getField this "id")) (JV.str " into items table"))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "insert()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (<- JR.concat (<- JR.concat (JV.str "Failed to insert ") (<- JR.getField this "id")) (JV.str " into items table"))
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "inserts()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "PermissionItemsEntityFactory" "getInstance_0" #[]) "getPermissionItemsEntityInstance_0" #[]) "delete_1" #[(<- JR.getField this "id")])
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
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Update Pricing Successful")
        let mut l_values : JV := (<- JR.call this "getHashMap_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "PermissionItemsEntityFactory" "getInstance_0" #[]) "getPermissionItemsEntityInstance_0" #[]) "update_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "id")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[l_success]) "toString_0" #[]), this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (<- JR.concat (JV.str "Failed to update: ") (<- JR.getField this "id"))
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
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
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "PermissionItemsRequestHelper",
    javaName := "admin.taghelpers.PermissionItemsRequestHelper",
    super := "ModifyTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicItemData", JV.null), ("request", JV.null), ("id", JV.null), ("enabled", JV.null), ("number", JV.null), ("who", JV.null), ("what", JV.null), ("type", JV.null), ("remoteAddr", JV.null), ("startTime", JV.null), ("endTime", JV.null), ("price", JV.null), ("timeEntered", JV.null), ("lastModified", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("getHashMap_0", #[], false, m_getHashMap_0), 
        ("insert_0", #[], false, m_insert_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("update_0", #[], false, m_update_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PermissionItemsRequestHelper


