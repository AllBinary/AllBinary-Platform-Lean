-- Generated Code Do Not Modify
-- package org.allbinary.business.init.db
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DbConnectionInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "SCHEMA_SEP" (JV.str "://")
    JR.setField this "USER_NAME_KEY" (JV.str "?user=")
    JR.setField this "PASSWORD_KEY" (JV.str "&password=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateUrl_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateHost_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getHost_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getUserNameKey_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getUserName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getPasswordKey_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getPassword_0" #[])])
    JR.setField this "url" (<- JR.call l_stringBuffer "toString_0" #[])
    pure JV.null


def m_getUrl_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "url")


def m_getJdbcDriver_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "jdbcDriver")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userName")


def m_getPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "password")


def m_updateHost_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getSchema_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SCHEMA_SEP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getServer_0" #[])])
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.call this "getPort_0" #[]) JV.null) (do pure (<- JR.gt (<- JR.call (<- JR.call this "getPort_0" #[]) "length_0" #[]) (JV.int 1)))) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getPort_0" #[])])
        pure ()
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    JR.setField this "host" (<- JR.call l_stringBuffer "toString_0" #[])
    pure JV.null


def m_getHost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "host")


def m_getSchema_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "schema")


def m_getServer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "server")


def m_getPort_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "port")


def m_setJdbcDriver_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "jdbcDriver" l_value
    pure JV.null


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "name" l_value
    let _ := (<- JR.call this "updateUrl_0" #[])
    pure JV.null


def m_setUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "userName" l_value
    let _ := (<- JR.call this "updateUrl_0" #[])
    pure JV.null


def m_setPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "password" l_value
    let _ := (<- JR.call this "updateUrl_0" #[])
    pure JV.null


def m_setSchema_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "schema" l_value
    let _ := (<- JR.call this "updateUrl_0" #[])
    pure JV.null


def m_setServer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "server" l_value
    let _ := (<- JR.call this "updateUrl_0" #[])
    pure JV.null


def m_setPort_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "port" l_value
    let _ := (<- JR.call this "updateUrl_0" #[])
    pure JV.null


def m_getUserNameKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "USER_NAME_KEY")


def m_getPasswordKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "PASSWORD_KEY")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DbConnectionInfo",
    javaName := "org.allbinary.business.init.db.DbConnectionInfo",
    super := "Object",
    interfaces := #["DatabaseConnectionInfoInterface"],
    isInterface := false,
    fields := #[("jdbcDriver", JV.null), ("name", JV.null), ("userName", JV.null), ("password", JV.null), ("schema", JV.null), ("server", JV.null), ("port", JV.null), ("url", JV.null), ("host", JV.null), ("SCHEMA_SEP", JV.null), ("USER_NAME_KEY", JV.null), ("PASSWORD_KEY", JV.null)],
    statics := #[],
    methods := #[
        ("updateUrl_0", #[], false, m_updateUrl_0), 
        ("getUrl_0", #[], false, m_getUrl_0), 
        ("getJdbcDriver_0", #[], false, m_getJdbcDriver_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("getPassword_0", #[], false, m_getPassword_0), 
        ("updateHost_0", #[], false, m_updateHost_0), 
        ("getHost_0", #[], false, m_getHost_0), 
        ("getSchema_0", #[], false, m_getSchema_0), 
        ("getServer_0", #[], false, m_getServer_0), 
        ("getPort_0", #[], false, m_getPort_0), 
        ("setJdbcDriver_1", #["String"], false, m_setJdbcDriver_1), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setPassword_1", #["String"], false, m_setPassword_1), 
        ("setSchema_1", #["String"], false, m_setSchema_1), 
        ("setServer_1", #["String"], false, m_setServer_1), 
        ("setPort_1", #["String"], false, m_setPort_1), 
        ("getUserNameKey_0", #[], false, m_getUserNameKey_0), 
        ("getPasswordKey_0", #[], false, m_getPasswordKey_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DbConnectionInfo


