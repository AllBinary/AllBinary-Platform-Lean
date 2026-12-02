-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicOptionItemsRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "optionItem" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "optionValue" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "id" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    JR.setField this "optionOneTitle" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_TITLE")])
    JR.setField this "defaultOptionItem" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "DEFAULT_OPTION_ITEM")])
    JR.setField this "defaultOptionValue" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "DEFAULT_OPTION_VALUE")])
    let _ := (<- JR.call (<- JR.getField this "optionItem") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_ONE_ITEM")])])
    let _ := (<- JR.call (<- JR.getField this "optionValue") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_ONE_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "optionItem") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_TWO_ITEM")])])
    let _ := (<- JR.call (<- JR.getField this "optionValue") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_TWO_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "optionItem") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_THREE_ITEM")])])
    let _ := (<- JR.call (<- JR.getField this "optionValue") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_THREE_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "optionItem") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FOUR_ITEM")])])
    let _ := (<- JR.call (<- JR.getField this "optionValue") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FOUR_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "optionItem") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FIVE_ITEM")])])
    let _ := (<- JR.call (<- JR.getField this "optionValue") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FIVE_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "optionItem") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SIX_ITEM")])])
    let _ := (<- JR.call (<- JR.getField this "optionValue") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SIX_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "optionItem") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SEVEN_ITEM")])])
    let _ := (<- JR.call (<- JR.getField this "optionValue") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SEVEN_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "optionItem") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_EIGHT_ITEM")])])
    let _ := (<- JR.call (<- JR.getField this "optionValue") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_EIGHT_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "optionItem") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_NINE_ITEM")])])
    let _ := (<- JR.call (<- JR.getField this "optionValue") "add_1" #[(<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_NINE_VALUE")])])
    JR.setField this "timeEntered" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])
    JR.setField this "lastModified" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])
    pure JV.null


def m_getHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), (<- JR.getField this "id")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_ONE_ITEM"), (<- JR.call (<- JR.getField this "optionItem") "get_1" #[(JV.int 0)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_ONE_VALUE"), (<- JR.call (<- JR.getField this "optionValue") "get_1" #[(JV.int 0)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_TWO_ITEM"), (<- JR.call (<- JR.getField this "optionItem") "get_1" #[(JV.int 1)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_TWO_VALUE"), (<- JR.call (<- JR.getField this "optionValue") "get_1" #[(JV.int 1)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_THREE_ITEM"), (<- JR.call (<- JR.getField this "optionItem") "get_1" #[(JV.int 2)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_THREE_VALUE"), (<- JR.call (<- JR.getField this "optionValue") "get_1" #[(JV.int 2)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FOUR_ITEM"), (<- JR.call (<- JR.getField this "optionItem") "get_1" #[(JV.int 3)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FOUR_VALUE"), (<- JR.call (<- JR.getField this "optionValue") "get_1" #[(JV.int 3)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FIVE_ITEM"), (<- JR.call (<- JR.getField this "optionItem") "get_1" #[(JV.int 4)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FIVE_VALUE"), (<- JR.call (<- JR.getField this "optionValue") "get_1" #[(JV.int 4)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SIX_ITEM"), (<- JR.call (<- JR.getField this "optionItem") "get_1" #[(JV.int 5)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SIX_VALUE"), (<- JR.call (<- JR.getField this "optionValue") "get_1" #[(JV.int 5)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SEVEN_ITEM"), (<- JR.call (<- JR.getField this "optionItem") "get_1" #[(JV.int 6)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SEVEN_VALUE"), (<- JR.call (<- JR.getField this "optionValue") "get_1" #[(JV.int 6)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_EIGHT_ITEM"), (<- JR.call (<- JR.getField this "optionItem") "get_1" #[(JV.int 7)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_EIGHT_VALUE"), (<- JR.call (<- JR.getField this "optionValue") "get_1" #[(JV.int 7)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_NINE_ITEM"), (<- JR.call (<- JR.getField this "optionItem") "get_1" #[(JV.int 8)])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_NINE_VALUE"), (<- JR.call (<- JR.getField this "optionValue") "get_1" #[(JV.int 8)])])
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
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "optionValue") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call l_values "add_1" #[(<- JR.call (<- JR.getField this "optionValue") "get_1" #[l_index])])
                let _ := (<- JR.call l_values "add_1" #[(<- JR.call (<- JR.getField this "optionItem") "get_1" #[l_index])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call l_values "add_1" #[l_time])
        let _ := (<- JR.call l_values "add_1" #[l_time])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "BasicOptionItemsEntityFactory" "getInstance_0" #[]) "getBasicOptionItemsEntityInstance_0" #[]) "insert_1" #[l_values])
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
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "inserts()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "BasicOptionItemsEntityFactory" "getInstance_0" #[]) "getBasicOptionItemsEntityInstance_0" #[]) "delete_1" #[(<- JR.getField this "id")])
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
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Update Pricing Successful")
        let mut l_values : JV := (<- JR.call this "getHashMap_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "BasicOptionItemsEntityFactory" "getInstance_0" #[]) "getBasicOptionItemsEntityInstance_0" #[]) "update_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "id")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[l_success]) "toString_0" #[]), this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (<- JR.concat (JV.str "Failed to update: ") (<- JR.getField this "id"))
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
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
    name := "BasicOptionItemsRequestHelper",
    javaName := "admin.taghelpers.BasicOptionItemsRequestHelper",
    super := "ModifyTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicItemData", JV.null), ("request", JV.null), ("id", JV.null), ("optionOneTitle", JV.null), ("defaultOptionItem", JV.null), ("defaultOptionValue", JV.null), ("optionItem", JV.null), ("optionValue", JV.null), ("timeEntered", JV.null), ("lastModified", JV.null)],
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

end jclass_BasicOptionItemsRequestHelper


