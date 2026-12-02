-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BillingAddressHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getAddressForm_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "userName" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    if JR.truth (<- JR.eq (<- JR.getField this "userName") JV.null) then
        JR.setField this "userName" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEUSERNAME")])
        pure ()
    JR.setField this "streetAddress" (<- JR.new "StreetAddress" #[(<- JR.getField this "request")])
    pure JV.null


def m_drop_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.call (<- JR.new "BillingAddressesEntity" #[(<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")]) "drop_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "DROP")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to drop Admin table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "DROP"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.call (<- JR.new "BillingAddressesEntity" #[(<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")]) "createTable_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "create()")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to create user table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "EXCEPTION"), this, (JV.str "create()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_restore_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Restore Successful")
        let mut l_billingAddressesEntity : JV := (<- JR.new "BillingAddressesEntity" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "restoreTable_2" #[l_billingAddressesEntity, (<- JR.getField this "portion")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "restore()")])
            pure ()
        return l_result
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to restore backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "EXCEPTION"), this, (JV.str "restore()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_backup_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Backup Successful")
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "backupTable_1" #[(<- JR.new "BillingAddressesEntity" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "backup()")])
            pure ()
        return l_result
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to make backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "EXCEPTION"), this, (JV.str "backup()"), l_e])
                pure ()
            return l_error
        else
            throw jex3
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Successfully Added Billing Address")
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "BillingAddressesEntityFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])]) "add_1" #[(<- JR.getField this "streetAddress")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "add()")])
            pure ()
        return l_success
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let mut l_error : JV := (JV.str "Failed to add Billing Address")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "EXCEPTION"), this, (JV.str "add()"), l_e])
                pure ()
            return l_error
        else
            throw jex4
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Successfully Updated Billing Address")
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "BillingAddressesEntityFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])]) "update_1" #[(<- JR.getField this "streetAddress")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Successfull update of a user Billing Address table"), this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_error : JV := (JV.str "Failed update of a User Billing Address Table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex5
    pure JV.null


def m_setToShippingAddress_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_shippingAddressesEntityFactory : JV := (<- JR.callStatic "ShippingAddressesEntityFactory" "getInstance_0" #[])
        let mut l_streetAddress : JV := (<- JR.call (<- JR.call l_shippingAddressesEntityFactory "getInstance_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])]) "getDefault_0" #[])
        if JR.truth (<- JR.ne l_streetAddress JV.null) then
            let _ := (<- JR.call (<- JR.call l_shippingAddressesEntityFactory "getInstance_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])]) "add_1" #[l_streetAddress])
            pure ()
        else
            return (JV.str "No Shipping Address")
        return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let mut l_error : JV := (JV.str "Failed to Set Billing address to Shipping Address")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "EXCEPTION"), this, (JV.str "setToShippingAddress()"), l_e])
                pure ()
            return l_error
        else
            throw jex6
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Successfully Removed Billing Address")
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "BillingAddressesEntityFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])]) "remove_1" #[(<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "streetAddress") "getId_0" #[])])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "delete()")])
            pure ()
        return l_success
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let mut l_error : JV := (JV.str "Failed to remove Billing Address")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e])
                pure ()
            return l_error
        else
            throw jex7
    pure JV.null


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Successfully Set Billing Address")
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "BillingAddressesEntityFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])]) "setDefault_1" #[(<- JR.call (<- JR.getField this "streetAddress") "getId_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "set()")])
            pure ()
        return l_success
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            let mut l_error : JV := (JV.str "Failed to set billing Address")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressHelper" "commonStrings") "EXCEPTION"), this, (JV.str "set()"), l_e])
                pure ()
            return l_error
        else
            throw jex8
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Table" this #[]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
    JR.setField this "portion" (<- JR.new "Portion" #[l_hashMap])
    let _ := (<- JR.call this "getAddressForm_0" #[])
    pure this

initialize JR.registerClass {
    name := "BillingAddressHelper",
    javaName := "admin.taghelpers.BillingAddressHelper",
    super := "Table",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("stringUtil", JV.null), ("weblisketSession", JV.null), ("request", JV.null), ("userName", JV.null), ("streetAddress", JV.null), ("portion", JV.null)],
    statics := #[],
    methods := #[
        ("getAddressForm_0", #[], false, m_getAddressForm_0), 
        ("drop_0", #[], false, m_drop_0), 
        ("create_0", #[], false, m_create_0), 
        ("restore_0", #[], false, m_restore_0), 
        ("backup_0", #[], false, m_backup_0), 
        ("insert_0", #[], false, m_insert_0), 
        ("update_0", #[], false, m_update_0), 
        ("setToShippingAddress_0", #[], false, m_setToShippingAddress_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("set_0", #[], false, m_set_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BillingAddressHelper


