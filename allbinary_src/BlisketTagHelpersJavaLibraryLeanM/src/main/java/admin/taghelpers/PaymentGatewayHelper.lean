-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_paymentGatewayInterface : JV := (<- JR.call (<- JR.new "PaymentGatewayInterfaceFactory" #[]) "getInstance_1" #[(<- JR.getField this "httpServletRequest")])
        let _ := (<- JR.call l_paymentGatewayInterface "setStoreName_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getStoreName_0" #[])])
        let _ := (<- JR.call (<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[]) "add_1" #[l_paymentGatewayInterface])
        let mut l_success : JV := (JV.str "Successfully Added New Payment Gateway")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "insert()")])
            pure ()
        return (<- JR.concat l_success (JV.str "<br/>"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to add")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "EXCEPTION"), this, (JV.str "add()"), l_e])
                pure ()
            return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat l_error (JV.str "<br>")) (JV.str "Exception: ")) l_e) (JV.str "<br>"))
        else
            throw jex1
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_paymentGatewayInterface : JV := (<- JR.call (<- JR.new "PaymentGatewayInterfaceFactory" #[]) "getInstance_1" #[(<- JR.getField this "httpServletRequest")])
        let _ := (<- JR.call l_paymentGatewayInterface "setStoreName_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getStoreName_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Gateway Name: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_paymentGatewayInterface "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " HashMap=")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_paymentGatewayInterface "toHashMap_1" #[(JV.bool true)]) "toString_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "update()")])
            pure ()
        let _ := (<- JR.call (<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[]) "update_1" #[l_paymentGatewayInterface])
        let mut l_success : JV := (JV.str "Successfully Updated Payment Gateway information")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "update()")])
            pure ()
        return (<- JR.concat l_success (JV.str "<br/>"))
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to update payment gateway information")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat l_error (JV.str "<br/>")) (JV.str "Exception: ")) l_e) (JV.str "<br/>"))
        else
            throw jex2
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_paymentGatewayInterface : JV := (<- JR.call (<- JR.new "PaymentGatewayInterfaceFactory" #[]) "getInstance_1" #[(<- JR.getField this "httpServletRequest")])
        let _ := (<- JR.call l_paymentGatewayInterface "setStoreName_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getStoreName_0" #[])])
        let mut l_storeName : JV := (<- JR.call l_paymentGatewayInterface "getStoreName_0" #[])
        let mut l_gatewayName : JV := (<- JR.call l_paymentGatewayInterface "getName_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[]) "remove_2" #[l_storeName, (<- JR.call (<- JR.callStatic "BasicPaymentTypeUtil" "getInstance_0" #[]) "get_1" #[l_gatewayName])])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Successfully Removed payment gateway where store name=")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_storeName])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and gateway name=")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_gatewayName])
        let mut l_success : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "delete()")])
            pure ()
        return (<- JR.concat l_success (JV.str "<br/>"))
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to remove payment gateway from table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "EXCEPTION"), this, (JV.str "remove()"), l_e])
                pure ()
            return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat l_error (JV.str "<br/>")) (JV.str "Exception: ")) l_e) (JV.str "<br>"))
        else
            throw jex3
    pure JV.null


def m_drop_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.call (<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[]) "dropTable_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "DROP")])
            pure ()
        return l_success
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let mut l_error : JV := (JV.str "Failed to drop payment transaction result table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "DROP"), l_e])
                pure ()
            return l_error
        else
            throw jex4
    pure JV.null


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.call (<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[]) "createTable_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "create()")])
            pure ()
        return l_success
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_error : JV := (JV.str "Failed to create payment transaction result table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "EXCEPTION"), this, (JV.str "create()"), l_e])
                pure ()
            return l_error
        else
            throw jex5
    pure JV.null


def m_restore_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Restore Successful")
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "restoreTable_2" #[(<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[]), (<- JR.getField this "portion")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "restore()")])
            pure ()
        return l_result
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let mut l_error : JV := (JV.str "Failed to restore backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "EXCEPTION"), this, (JV.str "restore()"), l_e])
                pure ()
            return l_error
        else
            throw jex6
    pure JV.null


def m_backup_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Restore Successful")
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "backupTable_1" #[(<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "backup()")])
            pure ()
        return l_result
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let mut l_error : JV := (JV.str "Failed to make backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "EXCEPTION"), this, (JV.str "backup()"), l_e])
                pure ()
            return l_error
        else
            throw jex7
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BasicTable" this #[]
    let _ <- jfields this
    try
        JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
        JR.setField this "httpServletRequest" (<- JR.call l_pageContext "getRequest_0" #[])
        JR.setField this "portion" (<- JR.new "Portion" #[l_hashMap])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENTERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PaymentGatewayHelper" "commonStrings") "CONSTRUCTOR"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayHelper",
    javaName := "admin.taghelpers.PaymentGatewayHelper",
    super := "BasicTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("weblisketSession", JV.null), ("httpServletRequest", JV.null), ("portion", JV.null)],
    statics := #[],
    methods := #[
        ("insert_0", #[], false, m_insert_0), 
        ("update_0", #[], false, m_update_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("drop_0", #[], false, m_drop_0), 
        ("create_0", #[], false, m_create_0), 
        ("restore_0", #[], false, m_restore_0), 
        ("backup_0", #[], false, m_backup_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayHelper


