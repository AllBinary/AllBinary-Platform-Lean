-- Generated Code Do Not Modify
-- package org.allbinary.business.init.db
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DbInitInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "directory" (<- JR.callStatic "Directory" "getInstance_0" #[])
    JR.setField this "httpData" (<- JR.callStatic "HttpData" "getInstance_0" #[])
    JR.setField this "GET_URL" (JV.str "getUrl")
    JR.setField this "PACKAGE" (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "DBINITPATH")
    JR.setField this "hasRead" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getUrl_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_url : JV := (<- JR.callSuper "DbConnectionInfo" this "getUrl_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.getField (<- JR.getField this "httpData") "URL_LABEL") l_url), this, (<- JR.getField this "GET_URL")])
        pure ()
    return l_url


def m_write_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_PATH : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (<- JR.getField this "PACKAGE")), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let _ := (<- JR.call (<- JR.getField this "directory") "create_1" #[l_PATH])
    let mut l_FILEABPATH : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (<- JR.getField this "PACKAGE")), (<- JR.getField this "initFileName")])
    try
        let mut l_newFile : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_FILEABPATH])
        let _ := (<- JR.call l_newFile "createNewFile_0" #[])
        let mut l_dataOutputStream : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_newFile])
        try
            let mut l_cryptedJdbcDriver : JV := (<- JR.call (<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 1)]) "encrypt_1" #[(<- JR.callInherited this "DbInitInfo" "getJdbcDriver_0" #[])]) "getBytes_0" #[])
            let mut l_cryptedName : JV := (<- JR.call (<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 2)]) "encrypt_1" #[(<- JR.call this "getName_0" #[])]) "getBytes_0" #[])
            let mut l_cryptedUserName : JV := (<- JR.call (<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 3)]) "encrypt_1" #[(<- JR.call this "getUserName_0" #[])]) "getBytes_0" #[])
            let mut l_cryptedPassword : JV := (<- JR.call (<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 4)]) "encrypt_1" #[(<- JR.call this "getPassword_0" #[])]) "getBytes_0" #[])
            let mut l_cryptedSchema : JV := (<- JR.call (<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 5)]) "encrypt_1" #[(<- JR.call this "getSchema_0" #[])]) "getBytes_0" #[])
            let mut l_cryptedServer : JV := (<- JR.call (<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 6)]) "encrypt_1" #[(<- JR.call this "getServer_0" #[])]) "getBytes_0" #[])
            let mut l_cryptedPort : JV := (<- JR.call (<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 7)]) "encrypt_1" #[(<- JR.call this "getPort_0" #[])]) "getBytes_0" #[])
            let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.callStatic "DatabaseEncoder" "encode_1" #[l_cryptedJdbcDriver])])
            let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.callStatic "DatabaseEncoder" "encode_1" #[l_cryptedName])])
            let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.callStatic "DatabaseEncoder" "encode_1" #[l_cryptedUserName])])
            let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.callStatic "DatabaseEncoder" "encode_1" #[l_cryptedPassword])])
            let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.callStatic "DatabaseEncoder" "encode_1" #[l_cryptedSchema])])
            let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.callStatic "DatabaseEncoder" "encode_1" #[l_cryptedServer])])
            let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.callStatic "DatabaseEncoder" "encode_1" #[l_cryptedPort])])
            JR.setField this "hasRead" (JV.bool false)
            pure ()
        finally
            let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_dataOutputStream])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (JV.str "Failed Write: ") (<- JR.call l_FILEABPATH "toString_0" #[])), this, (JV.str "write"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_load_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_FILEABPATH : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (<- JR.getField this "PACKAGE")), (<- JR.getField this "initFileName")])
    try
        let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_FILEABPATH])
        if JR.truth (<- JR.call l_file "isFile_0" #[]) then
            let mut l_iFile : JV := (<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_file])
            let mut l_iData : JV := (<- JR.new "AbDataInputStream" #[l_iFile])
            try
                let mut l_decryptedJdbcDriver : JV := (<- JR.new "String" #[(<- JR.callStatic "DatabaseEncoder" "decode_1" #[(<- JR.call l_iData "readUTF_0" #[])])])
                let mut l_decryptedName : JV := (<- JR.new "String" #[(<- JR.callStatic "DatabaseEncoder" "decode_1" #[(<- JR.call l_iData "readUTF_0" #[])])])
                let mut l_decryptedUserName : JV := (<- JR.new "String" #[(<- JR.callStatic "DatabaseEncoder" "decode_1" #[(<- JR.call l_iData "readUTF_0" #[])])])
                let mut l_decryptedPassword : JV := (<- JR.new "String" #[(<- JR.callStatic "DatabaseEncoder" "decode_1" #[(<- JR.call l_iData "readUTF_0" #[])])])
                let mut l_decryptedSchema : JV := (<- JR.new "String" #[(<- JR.callStatic "DatabaseEncoder" "decode_1" #[(<- JR.call l_iData "readUTF_0" #[])])])
                let mut l_decryptedServer : JV := (<- JR.new "String" #[(<- JR.callStatic "DatabaseEncoder" "decode_1" #[(<- JR.call l_iData "readUTF_0" #[])])])
                let mut l_decryptedPort : JV := (<- JR.new "String" #[(<- JR.callStatic "DatabaseEncoder" "decode_1" #[(<- JR.call l_iData "readUTF_0" #[])])])
                let _ := (<- JR.callInherited this "DbInitInfo" "setJdbcDriver_1" #[(<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 1)]) "decrypt_1" #[l_decryptedJdbcDriver])])
                let _ := (<- JR.callInherited this "DbInitInfo" "setName_1" #[(<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 2)]) "decrypt_1" #[l_decryptedName])])
                let _ := (<- JR.callInherited this "DbInitInfo" "setUserName_1" #[(<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 3)]) "decrypt_1" #[l_decryptedUserName])])
                let _ := (<- JR.callInherited this "DbInitInfo" "setPassword_1" #[(<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 4)]) "decrypt_1" #[l_decryptedPassword])])
                let _ := (<- JR.callInherited this "DbInitInfo" "setSchema_1" #[(<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 5)]) "decrypt_1" #[l_decryptedSchema])])
                let _ := (<- JR.callInherited this "DbInitInfo" "setServer_1" #[(<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 6)]) "decrypt_1" #[l_decryptedServer])])
                let _ := (<- JR.callInherited this "DbInitInfo" "setPort_1" #[(<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 7)]) "decrypt_1" #[l_decryptedPort])])
                let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
                pure ()
            finally
                let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_iData])
                pure ()
            pure ()
        else
            JR.setField this "hasRead" (JV.bool false)
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Not a File - Failed Loading: ") (<- JR.call l_FILEABPATH "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "LOAD")])
                pure ()
            pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (JV.str "Failed Loading: ") (<- JR.call l_FILEABPATH "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "LOAD"), l_e])
                pure ()
            pure ()
        else
            throw jex2
    pure JV.null


def m_setHasRead_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "hasRead" l_value
    pure JV.null


def m_updateIfNeeded_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (JR.not (<- JR.getField this "hasRead")) then
            JR.setField this "hasRead" (JV.bool true)
            let _ := (<- JR.call this "load_0" #[])
            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "updateIfNeeded"), l_e])
                pure ()
            pure ()
        else
            throw jex4
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Name: ") (<- JR.callSuper "DbConnectionInfo" this "getName_0" #[])), this, (JV.str "getName")])
        pure ()
    return (<- JR.callSuper "DbConnectionInfo" this "getName_0" #[])


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Name: ") (<- JR.callSuper "DbConnectionInfo" this "getUserName_0" #[])), this, (JV.str "getUserName")])
        pure ()
    return (<- JR.callSuper "DbConnectionInfo" this "getUserName_0" #[])


def m_getPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    return (<- JR.callSuper "DbConnectionInfo" this "getPassword_0" #[])


def m_getSchema_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    return (<- JR.callSuper "DbConnectionInfo" this "getSchema_0" #[])


def m_getServer_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    return (<- JR.callSuper "DbConnectionInfo" this "getServer_0" #[])


def m_getPort_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    return (<- JR.callSuper "DbConnectionInfo" this "getPort_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_initFileName : JV := (JR.arg jargs 0)
    let mut l_read : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "DbConnectionInfo" this #[]
    let _ <- jfields this
    JR.setField this "initFileName" l_initFileName
    if JR.truth l_read then
        let _ := (<- JR.call this "updateIfNeeded_0" #[])
        pure ()
    else
        let _ := (<- JR.call this "setHasRead_1" #[(JV.bool true)])
        pure ()
    pure this

initialize JR.registerClass {
    name := "DbInitInfo",
    javaName := "org.allbinary.business.init.db.DbInitInfo",
    super := "DbConnectionInfo",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("directory", JV.null), ("httpData", JV.null), ("GET_URL", JV.null), ("PACKAGE", JV.null), ("initFileName", JV.null), ("hasRead", (JV.bool false))],
    statics := #[],
    methods := #[
        ("getUrl_0", #[], false, m_getUrl_0), 
        ("write_0", #[], false, m_write_0), 
        ("load_0", #[], false, m_load_0), 
        ("setHasRead_1", #["boolean"], false, m_setHasRead_1), 
        ("updateIfNeeded_0", #[], false, m_updateIfNeeded_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("getPassword_0", #[], false, m_getPassword_0), 
        ("getSchema_0", #[], false, m_getSchema_0), 
        ("getServer_0", #[], false, m_getServer_0), 
        ("getPort_0", #[], false, m_getPort_0), 
        ("jinit_2", #["String", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DbInitInfo


