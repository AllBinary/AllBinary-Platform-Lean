-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.generator
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_IdGeneratorEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_IdGeneratorEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_IdGeneratorEntity" (JV.str "idgenerator")
    JR.setField this "NAME" (JV.str "NAME")
    JR.setField this "VALUE" (JV.str "VALUE")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField this "NAME"), l_name])
    let mut l_hashMap : JV := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_keysAndValues])
    if JR.truth (<- JR.ne (<- JR.call ((<- JR.call l_hashMap "get_1" #[(<- JR.getField this "NAME")])) "compareTo_1" #[l_name]) (JV.int 0)) then
        throw (<- JR.new "Exception" #[(JV.str "results do not match")])
    let mut l_value : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField this "VALUE")])
    return (<- JR.callStatic "Long" "parseLong_1" #[l_value])


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        let _ := (<- JR.call (<- JR.getField this "logUtil_IdGeneratorEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "IdGeneratorEntity" "INSERT")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_IdGeneratorEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "IdGeneratorEntity" "INSERT"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[(<- JR.getField this "NAME"), l_value])
        let _ := (<- JR.call (<- JR.getField this "logUtil_IdGeneratorEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "commonStrings") "delete")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil_IdGeneratorEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "commonStrings") "delete"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_map : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_map "put_2" #[(<- JR.getField this "NAME"), l_name])
    let _ := (<- JR.call l_map "put_2" #[(<- JR.getField this "VALUE"), (<- JR.call l_value "toString_0" #[])])
    let _ := (<- JR.call this "update_1" #[l_map])
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getField this "NAME"), (<- JR.call l_hashMap "get_1" #[(<- JR.getField this "NAME")]), l_hashMap])
    pure JV.null


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_returnStr : JV := (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.getField this "tableData")])
    return l_returnStr


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def m_deleteWhere_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[l_key, l_value])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    JR.setField this "tableData" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_IdGeneratorEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getField this "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField this "VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getField this "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "IdGeneratorEntity" "sqlStrings") "END")]) "toString_0" #[])
    let _ := (<- JR.callSuper "AbSqlBean" this "setTableName_1" #[(<- JR.getField this "tableName_IdGeneratorEntity")])
    pure this

initialize JR.registerClass {
    name := "IdGeneratorEntity",
    javaName := "org.allbinary.data.tables.generator.IdGeneratorEntity",
    super := "AbSqlBean",
    interfaces := #["IdGeneratorEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_IdGeneratorEntity", JV.null), ("tableName_IdGeneratorEntity", JV.null), ("tableData", JV.null), ("NAME", JV.null), ("VALUE", JV.null)],
    statics := #[],
    methods := #[
        ("get_1", #["String"], false, m_get_1), 
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("delete_1", #["String"], false, m_delete_1), 
        ("update_2", #["String", "Long"], false, m_update_2), 
        ("update_1", #["HashMap"], false, m_update_1), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("deleteWhere_2", #["String", "String"], false, m_deleteWhere_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_IdGeneratorEntity


