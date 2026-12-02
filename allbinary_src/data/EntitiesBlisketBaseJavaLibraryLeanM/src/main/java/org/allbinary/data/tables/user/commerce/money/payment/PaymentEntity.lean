-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.money.payment
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PaymentEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_PaymentEntity" (JV.str "payment")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getLastId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "AbSqlBean" this "getLargestIntegerInColumnWhere_3" #[(<- JR.getStatic "PaymentData" "ID"), (<- JR.getStatic "UserData" "USERNAME"), l_userName])


def m_setDefault_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.arg jargs 1)
    try
        let mut l_updateKeyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_whereKeyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereKeyAndValue "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName])
        let mut l_paymentInterface : JV := (<- JR.call this "getDefault_1" #[l_userName])
        if JR.truth (<- JR.ne l_paymentInterface JV.null) then
            let _ := (<- JR.call l_updateKeyAndValue "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
            let _ := (<- JR.call l_whereKeyAndValue "put_2" #[(<- JR.getStatic "PaymentData" "ID"), (<- JR.call l_paymentInterface "getId_0" #[])])
            let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_2" #[l_whereKeyAndValue, l_updateKeyAndValue])
            pure ()
        let _ := (<- JR.call l_updateKeyAndValue "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT"), (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT")])
        let _ := (<- JR.call l_whereKeyAndValue "put_2" #[(<- JR.getStatic "PaymentData" "ID"), (<- JR.call l_index "toString_0" #[])])
        let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_2" #[l_whereKeyAndValue, l_updateKeyAndValue])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "SUCCESS"), this, (JV.str "setDefault")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "FAILURE"), this, (JV.str "setDefault"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    try
        let mut l_paymentVector : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_keyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_keyAndValue "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName])
        let mut l_paymentList : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keyAndValue])
        let mut l_size : JV := (JR.asI (<- JR.call l_paymentList "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_paymentHashMap : JV := (<- JR.call l_paymentList "get_1" #[l_index])
                let mut l_payment : JV := (<- JR.new "Payment" #[l_paymentHashMap])
                if JR.truth (<- JR.ne l_payment JV.null) then
                    let _ := (<- JR.call l_paymentVector "add_1" #[l_payment])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_paymentVector
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_getDefault_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    try
        let mut l_paymentHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_updateKeyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_updateKeyAndValue "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT"), (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT")])
        let _ := (<- JR.call l_updateKeyAndValue "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName])
        l_paymentHashMap := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_updateKeyAndValue])
        if JR.truth (<- JR.ne l_paymentHashMap JV.null) then
            let mut l_payment : JV := (<- JR.new "Payment" #[l_paymentHashMap])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "SUCCESS"), this, (JV.str "getDefault")])
                pure ()
            return l_payment
        else
            return JV.null
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "FAILURE"), this, (JV.str "getDefault"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_remove_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.arg jargs 1)
    try
        let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "PaymentData" "ID"), (<- JR.call l_index "toString_0" #[])])
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_1" #[l_whereHashMap])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "SUCCESS"), this, (JV.str "remove")])
            pure ()
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "FAILURE"), this, (JV.str "remove"), l_e])
                pure ()
            pure ()
        else
            throw jex3
    pure JV.null


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_paymentInterface : JV := (JR.arg jargs 1)
    try
        let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "PaymentIdGenerator" #[]) "getNext_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[l_userName])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_paymentInterface "getName_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_paymentInterface "getType_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_paymentInterface "getExpiration_0" #[])])
        let mut l_random : JV := (JR.asI (<- JR.call (<- JR.new "Random" #[]) "nextInt_1" #[(<- JR.getStatic "SuperCrypt" "KEYMAX")]))
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "SuperCrypt" #[l_random]) "encrypt_1" #[(<- JR.call l_paymentInterface "getNumber_0" #[])])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "Integer" #[l_random]) "toString_0" #[])])
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[l_time])
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_vector])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "SUCCESS"), this, (JV.str "add")])
            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "commonStrings") "FAILURE"), this, (JV.str "add"), l_e])
                pure ()
            pure ()
        else
            throw jex4
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_entryData : JV := (<- JR.callStatic "EntryData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_PaymentEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getStatic "PaymentData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL")]) "append_1" #[(<- JR.getStatic "UserData" "USERNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_entryData "DEFAULT")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "PaymentData" "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "PaymentData" "TYPE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "PaymentData" "EXPIRATION")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "PaymentData" "NUMBER")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_entryData "ENCRYPTION")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField l_entryData "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getStatic "PaymentData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_drop_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
    pure JV.null


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "PaymentEntity" "setTableName_1" #[(<- JR.getField this "tableName_PaymentEntity")])
    pure this

initialize JR.registerClass {
    name := "PaymentEntity",
    javaName := "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity",
    super := "AbSqlBean",
    interfaces := #["PaymentEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_PaymentEntity", JV.null), ("tableName_PaymentEntity", JV.null)],
    statics := #[],
    methods := #[
        ("getLastId_1", #["String"], false, m_getLastId_1), 
        ("setDefault_2", #["String", "Integer"], false, m_setDefault_2), 
        ("get_1", #["String"], false, m_get_1), 
        ("getDefault_1", #["String"], false, m_getDefault_1), 
        ("remove_2", #["String", "Integer"], false, m_remove_2), 
        ("add_2", #["String", "PaymentInterface"], false, m_add_2), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("drop_0", #[], false, m_drop_0), 
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentEntity


