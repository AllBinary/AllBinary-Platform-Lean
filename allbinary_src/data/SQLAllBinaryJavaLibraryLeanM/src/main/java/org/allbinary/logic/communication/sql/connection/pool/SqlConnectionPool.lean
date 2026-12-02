-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql.connection.pool
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SqlConnectionPool

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "stdUtil" (<- JR.callStatic "StdUtil" "getInstance_0" #[])
    JR.setField this "connectionHashMap" JV.null
    JR.setField this "FIRST_NEW_CONNECTION_CREATED" (JV.str "First New Connection Created: ")
    JR.setField this "FIRST" (JV.str "First ")
    JR.setField this "NEW_CONNECTION_FOR" (JV.str "New Connection For ")
    JR.setField this "CREATED" (JV.str " Created")
    JR.setField this "NUMBER_OF_SQL_CONNECTIONS_FOR" (JV.str "Number Of Sql Connections for: ")
    JR.setField this "NUMBER_OF_SQL_CONNECTION_VECTORS" (JV.str "Number Of Sql Connection Vectors: ")
    JR.setField this "IS" (JV.str " is ")
    JR.setField this "CONNECTION_ALLREADY_CLOSED" (JV.str "Connection AllReady Closed")
    JR.setField this "METHOD_GET" (JV.str "get()")
    JR.setField this "METHOD_ADD" (JV.str "add()")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SqlConnectionPool" "instance" (<- JR.new "SqlConnectionPool" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SqlConnectionPool" "instance")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_url : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.getField this "connectionHashMap") JV.null) then
        JR.setField this "connectionHashMap" (<- JR.call (<- JR.getField this "stdUtil") "createHashMap_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGPOOL")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "FIRST_NEW_CONNECTION_CREATED") l_url), this, (<- JR.getField this "METHOD_GET")])
            pure ()
        return (<- JR.callStatic "DriverManager" "getConnection_1" #[l_url])
    else
        let mut l_connectionVector : JV := (<- JR.call (<- JR.getField this "connectionHashMap") "get_1" #[l_url])
        if JR.truth (<- JR.eq l_connectionVector JV.null) then
            l_connectionVector := (<- JR.new "BasicArrayListD" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGPOOL")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "FIRST")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "NEW_CONNECTION_FOR")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_url])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "CREATED")])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_GET")])
                pure ()
            return (<- JR.callStatic "DriverManager" "getConnection_1" #[l_url])
        else
            if JR.truth (<- JR.eq (<- JR.call l_connectionVector "size_0" #[]) (JV.int 0)) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGPOOL")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "NEW_CONNECTION_FOR")]) "append_1" #[l_url]) "append_1" #[(<- JR.getField this "CREATED")]) "toString_0" #[]), this, (<- JR.getField this "METHOD_GET")])
                    pure ()
                return (<- JR.callStatic "DriverManager" "getConnection_1" #[l_url])
            else
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let mut l_size : JV := (JR.asI (<- JR.call l_connectionVector "size_0" #[]))
                if true then
                    let mut l_i : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_i l_size)) then break
                        let mut l_sqlConnection : JV := (<- JR.call l_connectionVector "get_1" #[l_i])
                        if JR.truth (JR.not (<- JR.call l_sqlConnection "isClosed_0" #[])) then
                            let _ := (<- JR.call l_connectionVector "remove_1" #[l_sqlConnection])
                            let _ := (<- JR.call (<- JR.getField this "connectionHashMap") "put_2" #[l_url, l_connectionVector])
                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGPOOL")]) then
                                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "NUMBER_OF_SQL_CONNECTIONS_FOR")])
                                let _ := (<- JR.call l_stringBuffer "append_1" #[l_url])
                                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "IS")])
                                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_connectionVector "size_0" #[])])
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "NUMBER_OF_SQL_CONNECTION_VECTORS") (<- JR.call (<- JR.getField this "connectionHashMap") "size_0" #[])), this, (<- JR.getField this "METHOD_GET")])
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_GET")])
                                pure ()
                            return l_sqlConnection
                        l_i := (JR.inc l_i)
                        pure ()
                    pure ()
                pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGPOOL")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "NEW_CONNECTION_FOR")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_url])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "CREATED")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_GET")])
        pure ()
    return (<- JR.callStatic "DriverManager" "getConnection_1" #[l_url])


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_url : JV := (JR.arg jargs 0)
    let mut l_sqlConnection : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call l_sqlConnection "isClosed_0" #[])) then
        let mut l_connectionVector : JV := JV.null
        if JR.truth (<- JR.eq (<- JR.getField this "connectionHashMap") JV.null) then
            JR.setField this "connectionHashMap" (<- JR.call (<- JR.getField this "stdUtil") "createHashMap_0" #[])
            l_connectionVector := (<- JR.new "BasicArrayListD" #[])
            let _ := (<- JR.call l_connectionVector "add_1" #[l_sqlConnection])
            pure ()
        else
            l_connectionVector := (<- JR.call (<- JR.getField this "connectionHashMap") "get_1" #[l_url])
            if JR.truth (<- JR.eq l_connectionVector JV.null) then
                l_connectionVector := (<- JR.new "BasicArrayListD" #[])
                pure ()
            let _ := (<- JR.call l_connectionVector "add_1" #[l_sqlConnection])
            let _ := (<- JR.call (<- JR.getField this "connectionHashMap") "put_2" #[l_url, l_connectionVector])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGPOOL")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "NUMBER_OF_SQL_CONNECTIONS_FOR")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_url])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "IS")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_connectionVector "size_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "NUMBER_OF_SQL_CONNECTION_VECTORS") (<- JR.call (<- JR.getField this "connectionHashMap") "size_0" #[])), this, (<- JR.getField this "METHOD_ADD")])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_ADD")])
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGPOOL")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "CONNECTION_ALLREADY_CLOSED"), this, (<- JR.getField this "METHOD_ADD")])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SqlConnectionPool",
    javaName := "org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("stdUtil", JV.null), ("connectionHashMap", JV.null), ("FIRST_NEW_CONNECTION_CREATED", JV.null), ("FIRST", JV.null), ("NEW_CONNECTION_FOR", JV.null), ("CREATED", JV.null), ("NUMBER_OF_SQL_CONNECTIONS_FOR", JV.null), ("NUMBER_OF_SQL_CONNECTION_VECTORS", JV.null), ("IS", JV.null), ("CONNECTION_ALLREADY_CLOSED", JV.null), ("METHOD_GET", JV.null), ("METHOD_ADD", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_1", #["String"], false, m_get_1), 
        ("add_2", #["String", "Connection"], false, m_add_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SqlConnectionPool


