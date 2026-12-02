-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.workflow
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkFlowEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_WorkFlowEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    JR.setField this "tableName_WorkFlowEntity" (JV.str "workflows")
    JR.setField this "METHOD_GET" (JV.str "get()")
    JR.setField this "METHOD_UPDATE" (JV.str "update")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "WorkFlowEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "WorkFlowEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_delete_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_storeName : JV := (JR.arg jargs 1)
    try
        let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME"), l_name])
        let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_storeName])
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_1" #[l_keysAndValues])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "delete")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_get_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_storeName : JV := (JR.arg jargs 1)
    try
        let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME"), l_name])
        let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_storeName])
        let mut l_hashMap : JV := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_keysAndValues])
        return (<- JR.call (<- JR.callStatic "DbWorkFlowFactory" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField this "abeClientInformation"), l_hashMap])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "FAILURE"), this, (<- JR.getField this "METHOD_GET"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "FAILURE"), this, (<- JR.getField this "METHOD_GET"), l_e])
                pure ()
            throw l_e
        else
            throw jex2
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    try
        let mut l_workFlowsVector : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_storeName])
        let mut l_hashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keysAndValues])
        let mut l_size : JV := (JR.asI (<- JR.call l_hashMapVector "size_0" #[]))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_workFlowHashMap : JV := (<- JR.call l_hashMapVector "get_1" #[l_i])
                if JR.truth (<- JR.ne l_workFlowHashMap JV.null) then
                    let _ := (<- JR.call l_workFlowsVector "add_1" #[(<- JR.call (<- JR.callStatic "DbWorkFlowFactory" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField this "abeClientInformation"), l_workFlowHashMap])])
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        return l_workFlowsVector
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "FAILURE"), this, (<- JR.getField this "METHOD_GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_updatedValues : JV := (JR.arg jargs 0)
    try
        let mut l_wherekeysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_wherekeysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME"), (<- JR.call l_updatedValues "get_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME")])])
        let _ := (<- JR.call l_wherekeysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.call l_updatedValues "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])])
        let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_2" #[l_wherekeysAndValues, l_updatedValues])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "commonStrings") "FAILURE"), this, (<- JR.getField this "METHOD_UPDATE"), l_e])
                pure ()
            pure ()
        else
            throw jex4
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_workFlowData : JV := (<- JR.callStatic "WorkFlowData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_WorkFlowEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getField l_workFlowData "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DynamicObjectData" "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_workFlowData "DATA")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlTypeStrings") "BLOB_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getField l_workFlowData "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "WorkFlowEntity" "setTableName_1" #[(<- JR.getField this "tableName_WorkFlowEntity")])
    pure this

initialize JR.registerClass {
    name := "WorkFlowEntity",
    javaName := "org.allbinary.data.tables.workflow.WorkFlowEntity",
    super := "AbSqlBean",
    interfaces := #["WorkFlowEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_WorkFlowEntity", JV.null), ("abeClientInformation", JV.null), ("tableName_WorkFlowEntity", JV.null), ("METHOD_GET", JV.null), ("METHOD_UPDATE", JV.null)],
    statics := #[],
    methods := #[
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("delete_2", #["String", "String"], false, m_delete_2), 
        ("get_2", #["String", "String"], false, m_get_2), 
        ("get_1", #["String"], false, m_get_1), 
        ("update_1", #["HashMap"], false, m_update_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkFlowEntity


