-- Generated Code Do Not Modify
-- package org.allbinary.business.installer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitDbCrypted

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InitDbCrypted" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "SQL_FILE" (JV.str "initWeblisket.sql")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addUsers_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.getField (<- JR.getInherited this "InitDbCrypted" "commonStrings") "START"), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_USERS")])
        JR.setField this "userDbInitInfo" (<- JR.new "UserDbInitInfo" #[])
        JR.setField this "inventoryDbInitInfo" (<- JR.new "InventoryDbInitInfo" #[])
        JR.setField this "historyDbInitInfo" (<- JR.new "HistoryDbInitInfo" #[])
        JR.setField this "staticpagesDbInitInfo" (<- JR.new "StaticPagesDbInitInfo" #[])
        JR.setField this "logDbInitInfo" (<- JR.new "LogDbInitInfo" #[])
        let mut l_CUSTOMERDB : JV := (<- JR.call (<- JR.getField this "userDbInitInfo") "getName_0" #[])
        let mut l_CUSTOMERDBUSER : JV := (<- JR.call (<- JR.getField this "userDbInitInfo") "getUserName_0" #[])
        let mut l_CUSTOMERDBPASSWORD : JV := (<- JR.call (<- JR.getField this "userDbInitInfo") "getPassword_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDbUser_3" #[l_CUSTOMERDB, l_CUSTOMERDBUSER, l_CUSTOMERDBPASSWORD])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_USER") l_CUSTOMERDBUSER), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_USERS")])
            return (JV.bool false)
        let mut l_INVENTORYDB : JV := (<- JR.call (<- JR.getField this "inventoryDbInitInfo") "getName_0" #[])
        let mut l_INVENTORYDBUSER : JV := (<- JR.call (<- JR.getField this "inventoryDbInitInfo") "getUserName_0" #[])
        let mut l_INVENTORYDBPASSWORD : JV := (<- JR.call (<- JR.getField this "inventoryDbInitInfo") "getPassword_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDbUser_3" #[l_INVENTORYDB, l_INVENTORYDBUSER, l_INVENTORYDBPASSWORD])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_USER") l_INVENTORYDBUSER), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_USERS")])
            return (JV.bool false)
        let mut l_HISTORYDB : JV := (<- JR.call (<- JR.getField this "historyDbInitInfo") "getName_0" #[])
        let mut l_HISTORYDBUSER : JV := (<- JR.call (<- JR.getField this "historyDbInitInfo") "getUserName_0" #[])
        let mut l_HISTORYDBPASSWORD : JV := (<- JR.call (<- JR.getField this "historyDbInitInfo") "getPassword_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDbUser_3" #[l_HISTORYDB, l_HISTORYDBUSER, l_HISTORYDBPASSWORD])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_USER") l_HISTORYDBUSER), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_USERS")])
            return (JV.bool false)
        let mut l_STATICPAGESDB : JV := (<- JR.call (<- JR.getField this "staticpagesDbInitInfo") "getName_0" #[])
        let mut l_STATICPAGESDBUSER : JV := (<- JR.call (<- JR.getField this "staticpagesDbInitInfo") "getUserName_0" #[])
        let mut l_STATICPAGESDBPASSWORD : JV := (<- JR.call (<- JR.getField this "staticpagesDbInitInfo") "getPassword_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDbUser_3" #[l_STATICPAGESDB, l_STATICPAGESDBUSER, l_STATICPAGESDBPASSWORD])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_USER") l_STATICPAGESDBUSER), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_USERS")])
            return (JV.bool false)
        let mut l_LOGDB : JV := (<- JR.call (<- JR.getField this "logDbInitInfo") "getName_0" #[])
        let mut l_LOGDBUSER : JV := (<- JR.call (<- JR.getField this "logDbInitInfo") "getUserName_0" #[])
        let mut l_LOGDBPASSWORD : JV := (<- JR.call (<- JR.getField this "logDbInitInfo") "getPassword_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDbUser_3" #[l_LOGDB, l_LOGDBUSER, l_LOGDBPASSWORD])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_USER") l_LOGDBUSER), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_USERS")])
            return (JV.bool false)
        let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.getField (<- JR.getInherited this "InitDbCrypted" "commonStrings") "END"), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_USERS")])
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "put_4" #[(<- JR.getField (<- JR.getInherited this "InitDbCrypted" "commonStrings") "EXCEPTION"), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_USERS"), l_e])
            return (JV.bool true)
        else
            throw jex0
    pure JV.null


def m_addDatabases_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.getField (<- JR.getInherited this "InitDbCrypted" "commonStrings") "START"), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_DATABASES")])
        JR.setField this "userDbInitInfo" (<- JR.new "UserDbInitInfo" #[])
        JR.setField this "inventoryDbInitInfo" (<- JR.new "InventoryDbInitInfo" #[])
        JR.setField this "historyDbInitInfo" (<- JR.new "HistoryDbInitInfo" #[])
        JR.setField this "staticpagesDbInitInfo" (<- JR.new "StaticPagesDbInitInfo" #[])
        JR.setField this "logDbInitInfo" (<- JR.new "LogDbInitInfo" #[])
        let mut l_CUSTOMERDB : JV := (<- JR.call (<- JR.getField this "userDbInitInfo") "getName_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDb_1" #[l_CUSTOMERDB])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_DATABASE") l_CUSTOMERDB), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_DATABASES")])
            return (JV.bool false)
        let mut l_INVENTORYDB : JV := (<- JR.call (<- JR.getField this "inventoryDbInitInfo") "getName_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDb_1" #[l_INVENTORYDB])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_DATABASE") l_INVENTORYDB), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_DATABASES")])
            return (JV.bool false)
        let mut l_HISTORYDB : JV := (<- JR.call (<- JR.getField this "historyDbInitInfo") "getName_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDb_1" #[l_HISTORYDB])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_DATABASE") l_HISTORYDB), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_DATABASES")])
            return (JV.bool false)
        let mut l_STATICPAGESDB : JV := (<- JR.call (<- JR.getField this "staticpagesDbInitInfo") "getName_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDb_1" #[l_STATICPAGESDB])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_DATABASE") l_STATICPAGESDB), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_DATABASES")])
            return (JV.bool false)
        let mut l_LOGDB : JV := (<- JR.call (<- JR.getField this "logDbInitInfo") "getName_0" #[])
        if JR.truth (JR.not (<- JR.callInherited this "InitDbCrypted" "addDb_1" #[l_LOGDB])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "UNABLE_TO_CREATE_DATABASE") l_LOGDB), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_DATABASES")])
            return (JV.bool false)
        let mut l_file : JV := (<- JR.call (<- JR.callStatic "FileFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.getField this "SQL_FILE")])
        let _ := (<- JR.call l_file "createNewFile_0" #[])
        let mut l_idOutData : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_file])
        let _ := (<- JR.call l_idOutData "writeBytes_1" #[(<- JR.call (<- JR.getInherited this "InitDbCrypted" "sqlCommandLog") "toString_0" #[])])
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "put_4" #[(<- JR.getField (<- JR.getInherited this "InitDbCrypted" "commonStrings") "EXCEPTION"), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_DATABASES"), l_e])
            return (JV.bool true)
        else
            throw jex1
    pure JV.null


def m_addTables_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.getField (<- JR.getInherited this "InitDbCrypted" "commonStrings") "START"), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_TABLES")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "BillingAddressesEntityFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.getField (<- JR.getInherited this "InitDbCrypted" "stringUtil") "EMPTY_STRING")]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "ShippingAddressesEntityFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.getField (<- JR.getInherited this "InitDbCrypted" "stringUtil") "EMPTY_STRING")]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "PaymentEntityFactory" "getInstance_0" #[]) "getPaymentEntityInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "QuoteRequestEntityFactory" "getInstance_0" #[]) "getQuoteRequestEntityInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "OrderItemsEntityFactory" "getInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "TransactionEntityFactory" "getInstance_0" #[]) "getTransactionEntityInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "TransactionResultEntityFactory" "getInstance_0" #[]) "getTransactionResultEntityInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.new "InitInfoEntity" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "LogTableEntityFactory" "getInstance_0" #[]) "getLogTableEntityInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "StaticPagesEntityFactory" "getInstance_0" #[]) "getStaticPagesEntityInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[]) "createTable_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "putF_3" #[(<- JR.concat (<- JR.getInherited this "InitDbCrypted" "ADD_TABLES_RESULTS_LABEL") (<- JR.call l_stringBuffer "toString_0" #[])), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_TABLES")])
        return (JV.bool true)
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil_InitDbCrypted") "put_4" #[(<- JR.getField (<- JR.getInherited this "InitDbCrypted" "commonStrings") "EXCEPTION"), this, (<- JR.getInherited this "InitDbCrypted" "METHOD_ADD_TABLES"), l_e])
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbDatabaseManagement" this #[l_databaseConnectionInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InitDbCrypted",
    javaName := "org.allbinary.business.installer.InitDbCrypted",
    super := "AbDatabaseManagement",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_InitDbCrypted", JV.null), ("userDbInitInfo", JV.null), ("inventoryDbInitInfo", JV.null), ("historyDbInitInfo", JV.null), ("staticpagesDbInitInfo", JV.null), ("logDbInitInfo", JV.null), ("SQL_FILE", JV.null)],
    statics := #[],
    methods := #[
        ("addUsers_0", #[], false, m_addUsers_0), 
        ("addDatabases_0", #[], false, m_addDatabases_0), 
        ("addTables_0", #[], false, m_addTables_0), 
        ("jinit_1", #["DatabaseConnectionInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitDbCrypted


