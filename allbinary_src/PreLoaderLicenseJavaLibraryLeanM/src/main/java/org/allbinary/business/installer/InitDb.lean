-- Generated Code Do Not Modify
-- package org.allbinary.business.installer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitDb

def jfields (this : JV) : JM JV := do
    JR.setField this "METHOD_CALL_GET_HOST_NAME" (JV.str "getHostName")
    JR.setField this "METHOD_CALL_ADD_USERS" (JV.str "addUsers")
    JR.setField this "METHOD_CALL_ADD_DATABASES" (JV.str "addDatabases")
    JR.setField this "METHOD_CALL_ADD_TABLES" (JV.str "addTables")
    JR.setField this "METHOD_CALL_TEMP_MAIN_PATH" (JV.str "useTemporaryMainPath")
    JR.setField this "METHOD_CALL_MAIN_PATH" (JV.str "useNormalMainPath")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setHelper_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    JR.setField this "anyType" l_anyType
    pure JV.null


def m_getHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "anyType")


def m_getHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_dynamicClass : JV := (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_dynamicClass "getMethod_2" #[(<- JR.getField this "METHOD_CALL_GET_HOST_NAME"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            return JV.null
        else
            throw jex0
    pure JV.null


def m_addUsers_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_dynamicClass : JV := (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_dynamicClass "getMethod_2" #[(<- JR.getField this "METHOD_CALL_ADD_USERS"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
        return (<- JR.call l_result "booleanValue_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_addDatabases_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_dynamicClass : JV := (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_dynamicClass "getMethod_2" #[(<- JR.getField this "METHOD_CALL_ADD_DATABASES"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
        return (<- JR.call l_result "booleanValue_0" #[])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def m_addTables_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_dynamicClass : JV := (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_dynamicClass "getMethod_2" #[(<- JR.getField this "METHOD_CALL_ADD_TABLES"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
        return (<- JR.call l_result "booleanValue_0" #[])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            return (JV.bool false)
        else
            throw jex3
    pure JV.null


def m_useTemporaryMainPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_dynamicClass : JV := (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_dynamicClass "getMethod_2" #[(<- JR.getField this "METHOD_CALL_TEMP_MAIN_PATH"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
        return (<- JR.call l_result "booleanValue_0" #[])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            return (JV.bool false)
        else
            throw jex4
    pure JV.null


def m_useNormalMainPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_dynamicClass : JV := (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_dynamicClass "getMethod_2" #[(<- JR.getField this "METHOD_CALL_MAIN_PATH"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
        return (<- JR.call l_result "booleanValue_0" #[])
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            return (JV.bool false)
        else
            throw jex5
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dbConnectionInfo : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InitDb",
    javaName := "org.allbinary.business.installer.InitDb",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("anyType", JV.null), ("METHOD_CALL_GET_HOST_NAME", JV.null), ("METHOD_CALL_ADD_USERS", JV.null), ("METHOD_CALL_ADD_DATABASES", JV.null), ("METHOD_CALL_ADD_TABLES", JV.null), ("METHOD_CALL_TEMP_MAIN_PATH", JV.null), ("METHOD_CALL_MAIN_PATH", JV.null)],
    statics := #[],
    methods := #[
        ("setHelper_1", #["Any"], false, m_setHelper_1), 
        ("getHelper_0", #[], false, m_getHelper_0), 
        ("getHostName_0", #[], false, m_getHostName_0), 
        ("addUsers_0", #[], false, m_addUsers_0), 
        ("addDatabases_0", #[], false, m_addDatabases_0), 
        ("addTables_0", #[], false, m_addTables_0), 
        ("useTemporaryMainPath_0", #[], false, m_useTemporaryMainPath_0), 
        ("useNormalMainPath_0", #[], false, m_useNormalMainPath_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["DbConnectionInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitDb


