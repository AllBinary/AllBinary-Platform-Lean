-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontsHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonPhoneStrings" (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_drop_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.call (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[]) "dropTable_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (<- JR.getField (<- JR.getInherited this "StoreFrontsHelper" "commonStrings") "DROP")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to drop storefronts table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "StoreFrontsHelper" "commonStrings") "DROP"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.call (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[]) "createTable_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "create()")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to create new storefronts table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsHelper" "commonStrings") "EXCEPTION"), this, (JV.str "create()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_restore_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Restore Successful")
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "restoreTable_2" #[(<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[]), (<- JR.getField this "portion")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "restore()")])
            pure ()
        return l_result
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to restore backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsHelper" "commonStrings") "EXCEPTION"), this, (JV.str "restore()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_backup_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Restore Successful")
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "backupTable_1" #[(<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "backup()")])
            pure ()
        return l_result
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to make backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsHelper" "commonStrings") "EXCEPTION"), this, (JV.str "backup()"), l_e])
                pure ()
            return l_error
        else
            throw jex3
    pure JV.null


def m_generateSelect_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")
        let mut l_storeNamesVector : JV := (<- JR.call (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[]) "getStoreFrontNames_0" #[])
        let mut l_storeSelect : JV := (<- JR.new "HtmlSelect" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.getField this "commonPhoneStrings") "ONE"), (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "SELECTSTORENAME"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let _ := (<- JR.call l_storeSelect "addAttribute_2" #[(<- JR.getStatic "StoreFrontsHelper" "CLASS"), (<- JR.getStatic "StoreFrontsHelper" "TEXT")])
        let mut l_size : JV := (JR.asI (<- JR.call l_storeNamesVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_storeName : JV := (<- JR.call l_storeNamesVector "get_1" #[l_index])
                let _ := (<- JR.call l_storeSelect "addOption_1" #[l_storeName])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        l_success := (<- JR.concat l_success l_storeSelect)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "generateSelect()")])
            pure ()
        return l_success
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let mut l_error : JV := (JV.str "Failed to generate storefronts select")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsHelper" "commonStrings") "EXCEPTION"), this, (JV.str "generateSelect()"), l_e])
                pure ()
            return l_error
        else
            throw jex4
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BasicTable" this #[]
    let _ <- jfields this
    JR.setField this "portion" (<- JR.new "Portion" #[l_hashMap])
    pure this

initialize JR.registerClass {
    name := "StoreFrontsHelper",
    javaName := "admin.taghelpers.StoreFrontsHelper",
    super := "BasicTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("portion", JV.null), ("commonPhoneStrings", JV.null)],
    statics := #[("CLASS", (JV.str "class")), ("TEXT", (JV.str "text"))],
    methods := #[
        ("drop_0", #[], false, m_drop_0), 
        ("create_0", #[], false, m_create_0), 
        ("restore_0", #[], false, m_restore_0), 
        ("backup_0", #[], false, m_backup_0), 
        ("generateSelect_0", #[], false, m_generateSelect_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontsHelper


