-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "value" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(JV.str "VALUE")])
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Successfully Added Payment")
        let mut l_paymentEntity : JV := (<- JR.call (<- JR.callStatic "PaymentEntityFactory" "getInstance_0" #[]) "getPaymentEntityInstance_0" #[])
        let mut l_paymentInterface : JV := (<- JR.callStatic "PaymentFactory" "getInstance_1" #[(<- JR.getField this "request")])
        let _ := (<- JR.call l_paymentEntity "add_2" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[]), l_paymentInterface])
        let _ := (<- JR.call l_paymentEntity "setDefault_2" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[]), (<- JR.new "Integer" #[(<- JR.call l_paymentEntity "getLastId_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])])])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "addPayment()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to add Payment")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "EXCEPTION"), this, (JV.str "addPayment()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_select_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Successfully Selected Payment")
        let mut l_paymentEntity : JV := (<- JR.call (<- JR.callStatic "PaymentEntityFactory" "getInstance_0" #[]) "getPaymentEntityInstance_0" #[])
        let _ := (<- JR.call l_paymentEntity "setDefault_2" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[]), (<- JR.new "Integer" #[(<- JR.getField this "value")])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "selectPayment()")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to select Payment")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "EXCEPTION"), this, (JV.str "selectPayment()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Successfully Removed Payment")
        let mut l_paymentEntity : JV := (<- JR.call (<- JR.callStatic "PaymentEntityFactory" "getInstance_0" #[]) "getPaymentEntityInstance_0" #[])
        let _ := (<- JR.call l_paymentEntity "remove_2" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[]), (<- JR.new "Integer" #[(<- JR.getField this "value")])])
        let mut l_paymentInterface : JV := (<- JR.call l_paymentEntity "getDefault_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])])
        if JR.truth (<- JR.eq l_paymentInterface JV.null) then
            let _ := (<- JR.call l_paymentEntity "setDefault_2" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[]), (<- JR.new "Integer" #[(<- JR.call l_paymentEntity "getLastId_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])])])])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "removePayment()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to remove Payment")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "EXCEPTION"), this, (JV.str "removePayment()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_drop_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_paymentEntity : JV := (<- JR.call (<- JR.callStatic "PaymentEntityFactory" "getInstance_0" #[]) "getPaymentEntityInstance_0" #[])
        let mut l_success : JV := (<- JR.call l_paymentEntity "dropTable_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "DROP")])
            pure ()
        return l_success
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to drop Admin table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "DROP"), l_e])
                pure ()
            return l_error
        else
            throw jex3
    pure JV.null


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_paymentEntity : JV := (<- JR.call (<- JR.callStatic "PaymentEntityFactory" "getInstance_0" #[]) "getPaymentEntityInstance_0" #[])
        let mut l_success : JV := (<- JR.call l_paymentEntity "createTable_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "create()")])
            pure ()
        return l_success
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let mut l_error : JV := (JV.str "Failed to create user table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "EXCEPTION"), this, (JV.str "create()"), l_e])
                pure ()
            return l_error
        else
            throw jex4
    pure JV.null


def m_restore_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Restore Successful")
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "restoreTable_2" #[(<- JR.call (<- JR.callStatic "PaymentEntityFactory" "getInstance_0" #[]) "getPaymentEntityInstance_0" #[]), (<- JR.getField this "portion")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "restore()")])
            pure ()
        return l_result
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_error : JV := (JV.str "Failed to restore backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "EXCEPTION"), this, (JV.str "restore()"), l_e])
                pure ()
            return l_error
        else
            throw jex5
    pure JV.null


def m_backup_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Backup Successful")
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "backupTable_1" #[(<- JR.call (<- JR.callStatic "PaymentEntityFactory" "getInstance_0" #[]) "getPaymentEntityInstance_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "backup()")])
            pure ()
        return l_result
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let mut l_error : JV := (JV.str "Failed to make backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "EXCEPTION"), this, (JV.str "backup()"), l_e])
                pure ()
            return l_error
        else
            throw jex6
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getInherited this "PaymentHelper" "commonStrings") "NOT_IMPLEMENTED")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Table" this #[]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
    JR.setField this "portion" (<- JR.new "Portion" #[l_hashMap])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "PaymentHelper",
    javaName := "admin.taghelpers.PaymentHelper",
    super := "Table",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("weblisketSession", JV.null), ("request", JV.null), ("value", JV.null), ("portion", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("insert_0", #[], false, m_insert_0), 
        ("select_0", #[], false, m_select_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("drop_0", #[], false, m_drop_0), 
        ("create_0", #[], false, m_create_0), 
        ("restore_0", #[], false, m_restore_0), 
        ("backup_0", #[], false, m_backup_0), 
        ("update_0", #[], false, m_update_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentHelper


