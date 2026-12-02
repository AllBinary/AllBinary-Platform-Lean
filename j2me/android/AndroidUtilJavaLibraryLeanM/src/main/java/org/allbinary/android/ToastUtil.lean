-- Generated Code Do Not Modify
-- package org.allbinary.android
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ToastUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ToastUtil" "instance" (<- JR.new "ToastUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ToastUtil" "instance")


def m_makeToast_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_view : JV := (JR.arg jargs 0)
    let mut l_context : JV := (JR.arg jargs 1)
    let mut l_message : JV := (JR.arg jargs 2)
    let mut l_time : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call l_view "post_1" #[(<- JR.new "ToastUtil_MakeToast" #[l_context, l_message, l_time])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToastUtil",
    javaName := "org.allbinary.android.ToastUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("makeToast_4", #["View", "Context", "String", "int"], false, m_makeToast_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToastUtil


namespace jclass_ToastUtil_MakeToast

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let _ := (<- JR.call (<- JR.callStatic "Toast" "makeText_3" #[(<- JR.getField this "context"), (<- JR.getField this "string"), (<- JR.getField this "time")]) "show_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let mut l_string : JV := (JR.arg jargs 1)
    let mut l_time : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "context" l_context
    JR.setField this "string" l_string
    JR.setField this "time" (JR.asI l_time)
    pure this

initialize JR.registerClass {
    name := "ToastUtil_MakeToast",
    javaName := "org.allbinary.android.ToastUtil$MakeToast",
    super := "Object",
    interfaces := #["Runnable"],
    isInterface := false,
    fields := #[("context", JV.null), ("string", JV.null), ("time", (JV.int 0))],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_3", #["Context", "String", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToastUtil_MakeToast


