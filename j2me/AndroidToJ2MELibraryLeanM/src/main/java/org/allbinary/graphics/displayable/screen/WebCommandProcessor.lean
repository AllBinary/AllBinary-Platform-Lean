-- Generated Code Do Not Modify
-- package org.allbinary.graphics.displayable.screen
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WebCommandProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "aboutCommandProcessor" (<- JR.callStatic "AboutCommandProcessor" "getInstance_0" #[])
    JR.setField this "WEB_VIEW_ACTIVITY" (JV.str "org.allbinary.android.activity.WebViewActivity")
    JR.setField this "list" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WebCommandProcessor" "instance" (<- JR.new "WebCommandProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "WebCommandProcessor" "instance")


def m_process_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_midletCommandListener : JV := (JR.arg jargs 0)
    let mut l_command : JV := (JR.arg jargs 1)
    let mut l_canvas : JV := (JR.arg jargs 2)
    try
        let mut l_context : JV := (<- JR.call (<- JR.getField this "aboutCommandProcessor") "getContext_0" #[])
        let mut l_intent : JV := (<- JR.new "Intent" #[l_context, (<- JR.call (<- JR.call (<- JR.callStatic "TsUtil" "getInstance_0" #[]) "getClassClassLoader_1" #[this]) "loadClass_1" #[(<- JR.getField this "WEB_VIEW_ACTIVITY")])])
        let _ := (<- JR.call l_intent "putExtra_2" #[(<- JR.getField (<- JR.getField this "aboutCommandProcessor") "URL"), (<- JR.call (<- JR.getField this "list") "removeAt_1" #[(JV.int 0)])])
        let _ := (<- JR.call l_intent "setFlags_1" #[(<- JR.getStatic "Intent" "FLAG_ACTIVITY_NEW_TASK")])
        let _ := (<- JR.call l_context "startActivity_1" #[l_intent])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["ClassNotFoundException"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "process"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WebCommandProcessor",
    javaName := "org.allbinary.graphics.displayable.screen.WebCommandProcessor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("aboutCommandProcessor", JV.null), ("WEB_VIEW_ACTIVITY", JV.null), ("list", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_3", #["CommandListener", "Command", "Canvas"], false, m_process_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WebCommandProcessor


