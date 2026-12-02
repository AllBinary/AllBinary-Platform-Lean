-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.money.payment.transaction
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransactionResultEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TransactionResultEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_TransactionResultEntity" (JV.str "vresults")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_remove_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_orderNumber : JV := (JR.arg jargs 1)
    try
        let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "OrderData" "ID"), l_orderNumber])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName])
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_1" #[l_whereHashMap])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionResultEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "commonStrings") "SUCCESS"), this, (JV.str "remove")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionResultEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "commonStrings") "FAILURE"), this, (JV.str "remove"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_add_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_orderNumber : JV := (JR.arg jargs 1)
    let mut l_transactionResultInterface : JV := (JR.arg jargs 2)
    try
        let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_values "add_1" #[l_orderNumber])
        let _ := (<- JR.call l_values "add_1" #[l_userName])
        let _ := (<- JR.call l_values "addAllList_1" #[(<- JR.call l_transactionResultInterface "getValues_0" #[])])
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])
        let _ := (<- JR.call l_values "add_1" #[l_time])
        let _ := (<- JR.call l_values "add_1" #[l_time])
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionResultEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "commonStrings") "SUCCESS"), this, (JV.str "add")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionResultEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "commonStrings") "FAILURE"), this, (JV.str "add"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_getTransactionResultInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_orderNumber : JV := (JR.arg jargs 0)
    try
        let mut l_resultHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_updateKeyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_updateKeyAndValue "put_2" #[(<- JR.getStatic "OrderData" "ID"), l_orderNumber])
        l_resultHashMap := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_updateKeyAndValue])
        if JR.truth (<- JR.ne l_resultHashMap JV.null) then
            let mut l_transactionResult : JV := (<- JR.new "TransactionResult" #[l_resultHashMap])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionResultEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "commonStrings") "SUCCESS"), this, (JV.str "getTransactionResultInterface")])
                pure ()
            return l_transactionResult
        else
            return JV.null
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionResultEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "commonStrings") "FAILURE"), this, (JV.str "getTransactionResultInterface"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentTransactionKeysFactory : JV := (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_TransactionResultEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getStatic "OrderData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "UserData" "USERNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "RESULT") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "MAX_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "PNREF") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "TWELVE_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "RESPMSG") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "BLOB_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "AUTHCODE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "SIX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "AVSADDR") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "ONE_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "AVSZIP") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "ONE_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ORIGRESULT") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "STATUS") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "FRAUDCODE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "TWO_INT_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "FRAUDMSG") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "MAX_INT_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ERRCODE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "MAX_INT_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SCORE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "THREE_INT_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "REASON1") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "REASON2") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "REASON3") "toString_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION1") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION2") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION3") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION4") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION5") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION6") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION7") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "FOUR_INT_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getStatic "OrderData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionResultEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "TransactionResultEntity" "setTableName_1" #[(<- JR.getField this "tableName_TransactionResultEntity")])
    pure this

initialize JR.registerClass {
    name := "TransactionResultEntity",
    javaName := "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntity",
    super := "AbSqlBean",
    interfaces := #["TransactionResultEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_TransactionResultEntity", JV.null), ("tableName_TransactionResultEntity", JV.null)],
    statics := #[],
    methods := #[
        ("remove_2", #["String", "String"], false, m_remove_2), 
        ("add_3", #["String", "String", "TransactionResultInterface"], false, m_add_3), 
        ("getTransactionResultInterface_1", #["String"], false, m_getTransactionResultInterface_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransactionResultEntity


