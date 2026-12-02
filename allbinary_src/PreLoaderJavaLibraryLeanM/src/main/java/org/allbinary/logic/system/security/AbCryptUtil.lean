-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbCryptUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "streamUtil" (<- JR.callStatic "StreamUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbCryptUtil" "instance" (<- JR.new "AbCryptUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbCryptUtil" "instance")


def m_decrypt_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_outputStream : JV := JV.null
    try
        l_outputStream := (<- JR.call (<- JR.getField this "streamUtil") "get_3" #[l_inputStream, (<- JR.new "ByteArrayOutputStream" #[]), (<- JR.newArray "B" 1 #[(JV.int 16384)])])
        let mut l_abCrypt : JV := (<- JR.new "AbCrypt" #[(<- JR.getField (<- JR.callStatic "KeySpecFactory" "getInstance_0" #[]) "DESEDE")])
        let _ := (<- JR.call l_abCrypt "init_1" #[l_key])
        return (<- JR.call l_abCrypt "decrypt_1" #[(<- JR.call l_outputStream "toByteArray_0" #[])])
    finally
        let _ := (<- JR.call (<- JR.getField this "streamUtil") "close_1" #[l_outputStream])
        let _ := (<- JR.call (<- JR.getField this "streamUtil") "close_1" #[l_inputStream])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbCryptUtil",
    javaName := "org.allbinary.logic.system.security.AbCryptUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("streamUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("decrypt_2", #["InputStream", "String"], false, m_decrypt_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbCryptUtil


