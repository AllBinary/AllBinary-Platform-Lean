-- Generated Code Do Not Modify
-- package org.allbinary.business.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InstallerInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InstallerInfo" "instance" (<- JR.new "InstallerInfo" #[])
    JR.setStatic "InstallerInfo" "PACKAGE" (<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "INIT_PATH")
    JR.setStatic "InstallerInfo" "userName" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setStatic "InstallerInfo" "password" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null


def m_write_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_FILEABPATH : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getStatic "InstallerInfo" "PACKAGE")), (<- JR.getStatic "InstallerInfo" "INITFILENAME")])
    try
        let mut l_newFile : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_FILEABPATH])
        let _ := (<- JR.call l_newFile "createNewFile_0" #[])
        let mut l_dataOutputStream : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_newFile])
        let mut l_cryptedUserName : JV := (<- JR.call (<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 1)]) "encrypt_1" #[(<- JR.call this "getUserName_0" #[])]) "getBytes_0" #[])
        let mut l_cryptedPassword : JV := (<- JR.call (<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 2)]) "encrypt_1" #[(<- JR.call this "getPassword_0" #[])]) "getBytes_0" #[])
        let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.callStatic "DatabaseEncoder" "encode_1" #[l_cryptedUserName])])
        let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.callStatic "DatabaseEncoder" "encode_1" #[l_cryptedPassword])])
        JR.setStatic "InstallerInfo" "hasRead" (JV.bool false)
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Failed"), this, (JV.str "write")])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_read_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_FILEABPATH : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getStatic "InstallerInfo" "PACKAGE")), (<- JR.getStatic "InstallerInfo" "INITFILENAME")])
    try
        let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_FILEABPATH])
        if JR.truth (<- JR.call l_file "isFile_0" #[]) then
            let mut l_iFile : JV := (<- JR.new "AbFileLocalInputStream" #[l_file])
            let mut l_iData : JV := (<- JR.new "AbDataInputStream" #[l_iFile])
            let mut l_decryptedUserName : JV := (<- JR.new "String" #[(<- JR.callStatic "DatabaseEncoder" "decode_1" #[(<- JR.call l_iData "readUTF_0" #[])])])
            let mut l_decryptedPassword : JV := (<- JR.new "String" #[(<- JR.callStatic "DatabaseEncoder" "decode_1" #[(<- JR.call l_iData "readUTF_0" #[])])])
            let _ := (<- JR.call this "setUserName_1" #[(<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 1)]) "decrypt_1" #[l_decryptedUserName])])
            let _ := (<- JR.call this "setPassword_1" #[(<- JR.call (<- JR.new "WeakCrypt" #[(JV.int 2)]) "decrypt_1" #[l_decryptedPassword])])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Not a File - Failed Loading: ") (<- JR.call l_FILEABPATH "toString_0" #[])), this, (JV.str "read")])
                pure ()
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Failed"), this, (JV.str "read")])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_setHasRead_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setStatic "InstallerInfo" "hasRead" l_value
    pure JV.null


def m_setUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    JR.setStatic "InstallerInfo" "userName" l_userName
    pure JV.null


def m_setPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_password : JV := (JR.arg jargs 0)
    JR.setStatic "InstallerInfo" "password" l_password
    pure JV.null


def m_updateIfNeeded_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.getStatic "InstallerInfo" "hasRead")) then
        JR.setStatic "InstallerInfo" "hasRead" (JV.bool true)
        let _ := (<- JR.call this "read_0" #[])
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.getStatic "InstallerInfo" "userName") JV.null) (do pure (<- JR.eq (<- JR.getStatic "InstallerInfo" "password") JV.null))) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Failed"), this, (JV.str "updateIfNeeded")])
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    return (<- JR.getStatic "InstallerInfo" "userName")


def m_getPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    return (<- JR.getStatic "InstallerInfo" "password")


def m_isValid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_password : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.getStatic "InstallerInfo" "userName") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getStatic "InstallerInfo" "userName") "compareTo_1" #[l_userName]) (JV.int 0)))) (do pure (<- JR.ne (<- JR.getStatic "InstallerInfo" "password") JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.getStatic "InstallerInfo" "password") "compareTo_1" #[l_password]) (JV.int 0)))) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InstallerInfo",
    javaName := "org.allbinary.business.init.InstallerInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null), ("INITFILENAME", (JV.str "installerdata.dat")), ("PACKAGE", JV.null), ("userName", JV.null), ("password", JV.null), ("hasRead", (JV.bool false))],
    methods := #[
        ("write_0", #[], false, m_write_0), 
        ("read_0", #[], false, m_read_0), 
        ("setHasRead_1", #["boolean"], true, m_setHasRead_1), 
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setPassword_1", #["String"], false, m_setPassword_1), 
        ("updateIfNeeded_0", #[], false, m_updateIfNeeded_0), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("getPassword_0", #[], false, m_getPassword_0), 
        ("isValid_2", #["String", "String"], false, m_isValid_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InstallerInfo


