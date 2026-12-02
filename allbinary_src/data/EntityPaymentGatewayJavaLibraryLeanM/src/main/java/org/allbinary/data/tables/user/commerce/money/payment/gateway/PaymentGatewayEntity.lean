-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.money.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PaymentGatewayEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_PaymentGatewayEntity" (JV.str "paymentgateways")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentGatewayInterface : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "START"), this, (JV.str "add")])
            pure ()
        let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "PaymentGatewayIdGenerator" #[]) "getNext_0" #[])])
        let _ := (<- JR.call l_vector "addAllList_1" #[(<- JR.call (<- JR.new "PaymentGatewayEncryptedMapping" #[l_paymentGatewayInterface]) "toVector_0" #[])])
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[l_time])
        let _ := (<- JR.call l_vector "add_1" #[l_time])
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_vector])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "END"), this, (JV.str "add")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "FAILURE"), this, (JV.str "add"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentGatewayInterface : JV := (JR.arg jargs 0)
    try
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
        let _ := (<- JR.call l_paymentGatewayInterface "setLastModified_1" #[l_time])
        let mut l_whereKeyValuePairs : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereKeyValuePairs "put_2" #[(<- JR.call (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME") "toString_0" #[]), (<- JR.call l_paymentGatewayInterface "getStoreName_0" #[])])
        let _ := (<- JR.call l_whereKeyValuePairs "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), (<- JR.call l_paymentGatewayInterface "getName_0" #[])])
        if JR.truth (<- JR.ne (<- JR.call l_whereKeyValuePairs "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "Don't update TimeCreated for update")])
        let mut l_updateHashMap : JV := (<- JR.call (<- JR.new "PaymentGatewayEncryptedMapping" #[l_paymentGatewayInterface]) "toHashMap_0" #[])
        let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_2" #[l_whereKeyValuePairs, l_updateHashMap])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "SUCCESS"), this, (JV.str "update")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "FAILURE"), this, (JV.str "update"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_getPaymentGatewayInterface_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    let mut l_paymentType : JV := (JR.arg jargs 1)
    try
        let mut l_paymentGatewayHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_whereKeyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereKeyAndValue "put_2" #[(<- JR.call (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME") "toString_0" #[]), l_storeName])
        let _ := (<- JR.call l_whereKeyAndValue "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), (<- JR.call l_paymentType "getName_0" #[])])
        l_paymentGatewayHashMap := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_whereKeyAndValue])
        if JR.truth (<- JR.ne l_paymentGatewayHashMap JV.null) then
            let mut l_userName : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "UserData" "USERNAME") "toString_0" #[])])
            let mut l_password : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "UserData" "PASSWORD") "toString_0" #[])])
            let mut l_special1 : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL1") "toString_0" #[])])
            let mut l_special2 : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL2") "toString_0" #[])])
            let mut l_special3 : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL3") "toString_0" #[])])
            let mut l_special4 : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL4") "toString_0" #[])])
            let mut l_special5 : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL5") "toString_0" #[])])
            let mut l_special6 : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL6") "toString_0" #[])])
            let mut l_special7 : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL7") "toString_0" #[])])
            let mut l_special8 : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL8") "toString_0" #[])])
            let mut l_special9 : JV := (<- JR.call l_paymentGatewayHashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL9") "toString_0" #[])])
            let mut l_superCrypt : JV := (<- JR.new "SuperCrypt" #[(<- JR.getStatic "PaymentGatewayData" "CRYPTNUM")])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "UserData" "USERNAME") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_userName])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "UserData" "PASSWORD") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_password])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL1") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_special1])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL2") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_special2])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL3") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_special3])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL4") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_special4])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL5") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_special5])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL6") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_special6])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL7") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_special7])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL8") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_special8])])
            let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL9") "toString_0" #[]), (<- JR.call l_superCrypt "decrypt_1" #[l_special9])])
            let mut l_paymentGatewayInterface : JV := (<- JR.call (<- JR.new "PaymentGatewayInterfaceFactory" #[]) "getInstance_1" #[l_paymentGatewayHashMap])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "SUCCESS"), this, (JV.str "getPaymentGatewayInterface()")])
                pure ()
            return l_paymentGatewayInterface
        else
            return (<- JR.call (<- JR.new "PaymentGatewayInterfaceFactory" #[]) "getInstance_1" #[l_paymentType])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "put_4" #[(<- JR.concat (JV.str "Command Failed for paymentType: ") (<- JR.call l_paymentType "getName_0" #[])), this, (JV.str "getPaymentGatewayInterface"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_findPaymentTypeVectorByStore_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    try
        let mut l_paymentGatewayNameVector : JV := (<- JR.new "BasicArrayListD" #[])
        l_paymentGatewayNameVector := (<- JR.callSuper "AbSqlBean" this "getColumnWhere_3" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), (<- JR.call (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME") "toString_0" #[]), l_storeName])
        if JR.truth (<- JR.ne l_paymentGatewayNameVector JV.null) then
            let mut l_paymentGatewayVector : JV := (<- JR.new "BasicArrayListD" #[])
            let mut l_size : JV := (JR.asI (<- JR.call l_paymentGatewayNameVector "size_0" #[]))
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i l_size)) then break
                    let mut l_paymentTypeString : JV := (<- JR.call l_paymentGatewayNameVector "get_1" #[l_i])
                    let mut l_paymentType : JV := (<- JR.call (<- JR.callStatic "BasicPaymentTypeUtil" "getInstance_0" #[]) "get_1" #[l_paymentTypeString])
                    let _ := (<- JR.call l_paymentGatewayVector "add_1" #[l_paymentType])
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "SUCCESS"), this, (JV.str "findPaymentTypeVectorByStore()")])
                pure ()
            return l_paymentGatewayVector
        else
            return (<- JR.new "BasicArrayListD" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "FAILURE"), this, (JV.str "findPaymentTypeVectorByStore"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def m_remove_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    let mut l_paymentType : JV := (JR.arg jargs 1)
    try
        let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.call (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME") "toString_0" #[]), l_storeName])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), (<- JR.call l_paymentType "getName_0" #[])])
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_1" #[l_whereHashMap])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "SUCCESS"), this, (JV.str "remove")])
            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "FAILURE"), this, (JV.str "remove"), l_e])
                pure ()
            pure ()
        else
            throw jex4
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlStrings") "CREATE_TABLE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName_PaymentGatewayEntity")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlStrings") "START")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "ID") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentData" "METHOD")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "MODE") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTPROTOCOL") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTSERVER") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTPORT") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTPATH") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVERPROTOCOL") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVER") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVERPORT") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVERPATH") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "UserData" "PASSWORD")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TIMEOUT") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPROTOCOL") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYSERVER") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPORT") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPATH") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYUSERNAME") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPASSWORD") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYTIMEOUT") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL1") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL2") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL3") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL4") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL5") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL6") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL7") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL8") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL9") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlStrings") "PRIMARY_KEY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "ID") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "PaymentGatewayEntity" "setTableName_1" #[(<- JR.getField this "tableName_PaymentGatewayEntity")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "CONSTRUCTOR"), this, (<- JR.getField (<- JR.getInherited this "PaymentGatewayEntity" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayEntity",
    javaName := "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity",
    super := "AbSqlBean",
    interfaces := #["PaymentGatewayEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_PaymentGatewayEntity", JV.null), ("tableName_PaymentGatewayEntity", JV.null)],
    statics := #[],
    methods := #[
        ("add_1", #["PaymentGatewayInterface"], false, m_add_1), 
        ("update_1", #["PaymentGatewayInterface"], false, m_update_1), 
        ("getPaymentGatewayInterface_2", #["String", "BasicPaymentType"], false, m_getPaymentGatewayInterface_2), 
        ("findPaymentTypeVectorByStore_1", #["String"], false, m_findPaymentTypeVectorByStore_1), 
        ("remove_2", #["String", "BasicPaymentType"], false, m_remove_2), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayEntity


