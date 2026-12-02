-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TransformInfoEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_TransformInfoEntity" (JV.str "transforminfo")
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "TransformInfoEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "TransformInfoEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME"), l_value])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "commonStrings") "delete")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransformInfoEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_pageContext : JV := (JR.arg jargs 2)
    let mut l_transformInfoData : JV := (<- JR.callStatic "TransformInfoData" "getInstance_0" #[])
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField l_transformInfoData "NAME"), l_name])
    let mut l_hashMap : JV := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_keysAndValues])
    if JR.truth (<- JR.ne l_hashMap JV.null) then
        let mut l_anyType : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECTCONFIG")])
        if JR.truth (<- JR.ne l_anyType JV.null) then
            let mut l_string : JV := l_anyType
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "OBJECTCONFIG"), (<- JR.new "String" #[(<- JR.callStatic "Encoder" "decode_1" #[l_string])])])
            pure ()
        let mut l_objectData : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "DATA")])
        if JR.truth (<- JR.ne l_objectData JV.null) then
            let mut l_string : JV := l_objectData
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "DATA"), (<- JR.new "String" #[(<- JR.callStatic "Encoder" "decode_1" #[l_string])])])
            pure ()
        return (<- JR.call (<- JR.getField this "transformInfoFactoryInterface") "getInstance_3" #[l_hashMap, l_propertiesHashMap, l_pageContext])
    else
        return JV.null
    pure JV.null


def m_getObjectConfigs_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    let mut l_objectConfigVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_objectConfigColumnVector : JV := (<- JR.callInherited this "TransformInfoEntity" "getColumnWhere_3" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "OBJECTCONFIG"), (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_storeName])
    let mut l_size : JV := (JR.asI (<- JR.call l_objectConfigColumnVector "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_objectConfigString : JV := (<- JR.call l_objectConfigColumnVector "get_1" #[l_i])
            l_objectConfigString := (<- JR.new "String" #[(<- JR.callStatic "Encoder" "decode_1" #[l_objectConfigString])])
            let _ := (<- JR.call l_objectConfigVector "add_1" #[(<- JR.call (<- JR.getField this "transformInfoObjectConfigAndManipulatorFactoryInterface") "getInstance_3" #[(<- JR.getField this "abeClientInformation"), this, (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_objectConfigString])])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_objectConfigVector


def m_getNames_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    let mut l_viewNameVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_columnVector : JV := (<- JR.callInherited this "TransformInfoEntity" "getColumnWhere_3" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME"), (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_storeName])
    let mut l_size : JV := (JR.asI (<- JR.call l_columnVector "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_viewNameString : JV := (<- JR.call l_columnVector "get_1" #[l_i])
            let _ := (<- JR.call l_viewNameVector "add_1" #[l_viewNameString])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_viewNameVector


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoData : JV := (<- JR.callStatic "TransformInfoData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlStrings") "CREATE_TABLE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName_TransformInfoEntity")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlStrings") "START")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "OBJECTFILENAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "OBJECT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "OBJECTCONFIGFILENAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "OBJECTCONFIG")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "TEMPLATEFILENAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "TEMPLATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "DATAFILENAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "DATA")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlStrings") "PRIMARY_KEY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoData "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "TransformInfoEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_updatedValues : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME"), (<- JR.call l_updatedValues "get_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME")]), l_updatedValues])
    pure JV.null


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoObjectConfigGeneratorFactoryInterface : JV := (JR.arg jargs 0)
    let mut l_transformInfoObjectConfigAndManipulatorFactoryInterface : JV := (JR.arg jargs 1)
    let mut l_transformInfoFactoryInterface : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "TransformInfoEntity" "setTableName_1" #[(<- JR.getField this "tableName_TransformInfoEntity")])
    JR.setField this "transformInfoObjectConfigGeneratorFactoryInterface" l_transformInfoObjectConfigGeneratorFactoryInterface
    JR.setField this "transformInfoObjectConfigAndManipulatorFactoryInterface" l_transformInfoObjectConfigAndManipulatorFactoryInterface
    JR.setField this "transformInfoFactoryInterface" l_transformInfoFactoryInterface
    pure this

initialize JR.registerClass {
    name := "TransformInfoEntity",
    javaName := "org.allbinary.data.tables.transform.info.TransformInfoEntity",
    super := "AbSqlBean",
    interfaces := #["TransformInfoEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_TransformInfoEntity", JV.null), ("tableName_TransformInfoEntity", JV.null), ("abeClientInformation", JV.null), ("transformInfoFactoryInterface", JV.null), ("transformInfoObjectConfigAndManipulatorFactoryInterface", JV.null), ("transformInfoObjectConfigGeneratorFactoryInterface", JV.null)],
    statics := #[],
    methods := #[
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("delete_1", #["String"], false, m_delete_1), 
        ("get_3", #["String", "HashMap", "PageContext"], false, m_get_3), 
        ("getObjectConfigs_1", #["String"], false, m_getObjectConfigs_1), 
        ("getNames_1", #["String"], false, m_getNames_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("update_1", #["HashMap"], false, m_update_1), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_3", #["TransformInfoObjectConfigGeneratorFactoryInterface", "TransformInfoObjectConfigAndManipulatorFactoryBase", "TransformInfoFactoryInterface"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoEntity


