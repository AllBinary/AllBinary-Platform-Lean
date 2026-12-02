-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.money.payment.transaction
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransactionEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TransactionEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_TransactionEntity" (JV.str "vtrans")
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
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "commonStrings") "SUCCESS"), this, (JV.str "remove")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "commonStrings") "FAILURE"), this, (JV.str "remove"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_add_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_orderNumber : JV := (JR.arg jargs 1)
    let mut l_paymentTransactionInterface : JV := (JR.arg jargs 2)
    try
        let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_values "add_1" #[l_orderNumber])
        let _ := (<- JR.call l_values "add_1" #[l_userName])
        let _ := (<- JR.call l_values "addAllList_1" #[(<- JR.call l_paymentTransactionInterface "toVector_0" #[])])
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
        let _ := (<- JR.call l_values "add_1" #[l_time])
        let _ := (<- JR.call l_values "add_1" #[l_time])
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "commonStrings") "SUCCESS"), this, (JV.str "add")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransactionEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "commonStrings") "FAILURE"), this, (JV.str "add"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentTransactionKeysFactory : JV := (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlStrings") "CREATE_TABLE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName_TransactionEntity")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlStrings") "START")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "UserData" "USERNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "TRXTYPE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "TENDER") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ACCT") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXPDATE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "AMT") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "AUTHCODE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "MICR") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "CHECKNUM") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "NAME") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "STREET") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "CITY") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "STATE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ZIP") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "DL") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EMAIL") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "COMMENT1") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "COMMENT2") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ORIGID") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "PONUM") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "DESC") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "DESC1TO4") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "INVNUM") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SHIPTOZIP") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SWIPE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "TAXAMT") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "COMMCARD") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "DUTYAMT") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "FREIGHTAMT") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ORDERDATE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "TAXEXEMPT") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "COUNTRYCODE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "CUSTCODE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "CVV2") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ABA") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ACCTTYPE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "DISCOUNT") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "FIRSTNAME") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "LASTNAME") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SHIPFROMZIP") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "PRENOTE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "CHKTYPE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "DOB") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "PHONENUM") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SS") "toString_0" #[])]) "append_1" #[(JV.str " VARCHAR(30) NOT NULL,")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "COMPANYNAME") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "COUNTRY") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SHIPTOCITY") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SHIPTOFIRSTNAME") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SHIPTOLASTNAME") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SHIPTOSTATE") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SHIPTOSTREET") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SPECIAL1") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SPECIAL2") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SPECIAL3") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getStatic "OrderData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "TransactionEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "TransactionEntity" "setTableName_1" #[(<- JR.getField this "tableName_TransactionEntity")])
    pure this

initialize JR.registerClass {
    name := "TransactionEntity",
    javaName := "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntity",
    super := "AbSqlBean",
    interfaces := #["TransactionEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_TransactionEntity", JV.null), ("tableName_TransactionEntity", JV.null)],
    statics := #[],
    methods := #[
        ("remove_2", #["String", "String"], false, m_remove_2), 
        ("add_3", #["String", "String", "PaymentTransactionInterface"], false, m_add_3), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransactionEntity


