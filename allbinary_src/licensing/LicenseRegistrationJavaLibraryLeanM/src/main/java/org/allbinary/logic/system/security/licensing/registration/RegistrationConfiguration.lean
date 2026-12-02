-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing.registration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RegistrationConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "registrationCode" (JV.str "No Registration Code")
    JR.setField this "NAME" (JV.str "registrationid")
    JR.setField this "FILE" (JV.str "Registration.dat")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RegistrationConfiguration" "SINGLETON" (<- JR.new "RegistrationConfiguration" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RegistrationConfiguration" "SINGLETON")


def m_read_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileInputStreamFactory : JV := (<- JR.callStatic "FileStreamFactory" "getInstance_0" #[])
    let mut l_fileInputStream : JV := (<- JR.call l_fileInputStreamFactory "getFileInputStreamInstance_2" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField this "FILE")])
    let mut l_dataInputStream : JV := (<- JR.new "DataInputStream" #[l_fileInputStream])
    let _ := (<- JR.call this "setRegistrationCode_1" #[(<- JR.call l_dataInputStream "readUTF_0" #[])])
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Read Configuration: ")]) "append_1" #[(<- JR.call this "toString_0" #[])]) "toString_0" #[]), this, (JV.str "read")])
    pure JV.null


def m_write_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dataOutputStream : JV := JV.null
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Write Configuration: ")]) "append_1" #[(<- JR.call this "toString_0" #[])]) "toString_0" #[]), this, (JV.str "write")])
        let mut l_fileInputStreamFactory : JV := (<- JR.callStatic "FileStreamFactory" "getInstance_0" #[])
        let mut l_fileOutputStream : JV := (<- JR.call l_fileInputStreamFactory "getFileOutputStreamInstance_2" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField this "FILE")])
        l_dataOutputStream := (<- JR.new "AbDataOutputStream" #[l_fileOutputStream])
        let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.call this "getRegistrationCode_0" #[])])
        let _ := (<- JR.call l_dataOutputStream "flush_0" #[])
        pure ()
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_dataOutputStream])
        pure ()
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Registration Code: ")]) "append_1" #[(<- JR.call this "getRegistrationCode_0" #[])]) "toString_0" #[])


def m_setRegistrationCode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_registrationCode : JV := (JR.arg jargs 0)
    JR.setField this "registrationCode" l_registrationCode
    pure JV.null


def m_getRegistrationCode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "registrationCode")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        if JR.truth (<- JR.call (<- JR.callStatic "FileFactory" "getInstance_0" #[]) "isFile_1" #[(<- JR.getField this "FILE")]) then
            let _ := (<- JR.call this "read_0" #[])
            pure ()
        else
            let _ := (<- JR.call this "write_0" #[])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "RegistrationConfiguration",
    javaName := "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("registrationCode", JV.null), ("NAME", JV.null), ("FILE", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("read_0", #[], false, m_read_0), 
        ("write_0", #[], false, m_write_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("setRegistrationCode_1", #["String"], false, m_setRegistrationCode_1), 
        ("getRegistrationCode_0", #[], false, m_getRegistrationCode_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RegistrationConfiguration


