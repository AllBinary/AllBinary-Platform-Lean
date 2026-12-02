-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "MESSAGE" (JV.str "message")
    JR.setField this "isFirstException" (JV.bool true)
    JR.setField this "timeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 200000)])
    JR.setField this "stringBuffer" (<- JR.new "StringMaker" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LogUtil" "instance" (<- JR.new "LogUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LogUtil" "instance")


def m_putL_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_log : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_log JV.null) then
        return JV.null
    let mut l_specialMessage : JV := (<- JR.call l_log "getSpecialMessage_0" #[])
    let mut l_anyType : JV := (<- JR.call l_log "getObject_0" #[])
    let mut l_functionName : JV := (<- JR.call l_log "getFunctionName_0" #[])
    let mut l_exception : JV := (<- JR.call l_log "getThrowable_0" #[])
    let _ := (<- JR.call this "put_4" #[l_specialMessage, l_anyType, l_functionName, l_exception])
    pure JV.null


def m_putF_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    pure JV.null


def m_putFS_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_className : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    pure JV.null


def m_put_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    let mut l_exception : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.ne l_exception JV.null) then
        if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.call l_exception "getClass_0" #[]) "getName_0" #[]) "compareTo_1" #[(<- JR.call (<- JR.classOf "XmlRpcException") "getName_0" #[])]) (JV.int 0)) then
            return JV.null
        if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.call l_exception "getClass_0" #[]) "getName_0" #[]) "compareTo_1" #[(<- JR.call (<- JR.classOf "IOException") "getName_0" #[])]) (JV.int 0)) then
            return JV.null
        if JR.truth (<- JR.cor (<- JR.getField this "isFirstException") (do pure (<- JR.call (<- JR.getField this "timeDelayHelper") "isTimeTNT_0" #[]))) then
            let mut l_className : JV := (<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "EMPTY")
            JR.setField this "isFirstException" (JV.bool false)
            if JR.truth (<- JR.cand (<- JR.ne l_anyType JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getName_0" #[]) JV.null))) then
                l_className := (<- JR.new "String" #[(<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getName_0" #[])])
                pure ()
            let mut l_message : JV := (<- JR.call (<- JR.callStatic "LogFormatUtil" "getInstance_0" #[]) "get_4" #[l_className, l_functionName, l_specialMessage, l_exception])
            try
                let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "Eeeek")])
                if JR.truth (<- JR.eq (<- JR.getField this "abeClientInformation") JV.null) then
                    throw (<- JR.new "RuntimeException" #[])
                let mut l_hashtable : JV := (<- JR.call (<- JR.getField this "abeClientInformation") "toHashtable_0" #[])
                let _ := (<- JR.call (<- JR.getField this "stringBuffer") "delete_2" #[(JV.int 0), (<- JR.call (<- JR.getField this "stringBuffer") "length_0" #[])])
                let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[l_message])
                let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
                let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call (<- JR.callStatic "SpecialMessageUtil" "getInstance_0" #[]) "get_0" #[])])
                let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField this "MESSAGE"), (<- JR.call (<- JR.getField this "stringBuffer") "toString_0" #[])])
                let _ := (<- JR.call (<- JR.new "XmlRpcRemoteLogClient" #[(<- JR.getField this "abeClientInformation")]) "get_1" #[l_hashtable])
                pure ()
            catch jex0 =>
                if (<- JR.isInstanceOfAny jex0 #["Throwable"]) then
                    let mut l_e : JV := jex0
                    let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "Exception")])
                    let _ := (<- JR.call l_e "printStackTrace_0" #[])
                    pure ()
                else
                    throw jex0
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LogUtil",
    javaName := "org.allbinary.logic.communication.log.LogUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("MESSAGE", JV.null), ("isFirstException", (JV.bool false)), ("timeDelayHelper", JV.null), ("abeClientInformation", JV.null), ("stringBuffer", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("putL_1", #["Log"], false, m_putL_1), 
        ("putF_3", #["String", "Any", "String"], false, m_putF_3), 
        ("putFS_3", #["String", "String", "String"], false, m_putFS_3), 
        ("put_4", #["String", "Any", "String", "Any"], false, m_put_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogUtil


