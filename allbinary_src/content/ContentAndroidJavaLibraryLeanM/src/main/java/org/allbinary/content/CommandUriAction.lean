-- Generated Code Do Not Modify
-- package org.allbinary.content
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CommandUriAction

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "hashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CommandUriAction" "instance" (<- JR.new "CommandUriAction" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "CommandUriAction" "instance")


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    let mut l_url : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "hashtable") "put_2" #[l_command, l_url])
    pure JV.null


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    try
        let mut l_intent : JV := (<- JR.call this "getIntent_1" #[l_command])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getContext_0" #[]) "startActivity_1" #[l_intent])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_getIntent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    let mut l_url : JV := (<- JR.call (<- JR.getField this "hashtable") "get_1" #[l_command])
    let mut l_uri : JV := (<- JR.callStatic "Uri" "parse_1" #[l_url])
    let mut l_intent : JV := (<- JR.new "Intent" #[(<- JR.getStatic "Intent" "ACTION_VIEW"), l_uri])
    return l_intent


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CommandUriAction",
    javaName := "org.allbinary.content.CommandUriAction",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("hashtable", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("add_2", #["Command", "String"], false, m_add_2), 
        ("process_1", #["Command"], false, m_process_1), 
        ("getIntent_1", #["Command"], false, m_getIntent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CommandUriAction


