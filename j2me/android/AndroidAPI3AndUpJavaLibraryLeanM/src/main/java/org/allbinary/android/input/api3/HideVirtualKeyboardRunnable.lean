-- Generated Code Do Not Modify
-- package org.allbinary.android.input.api3
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HideVirtualKeyboardRunnable

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_inputMethodManager : JV := (<- JR.call (<- JR.getField this "activity") "getSystemService_1" #[(<- JR.getStatic "Context" "INPUT_METHOD_SERVICE")])
        let mut l_viewCompositeInterface : JV := (<- JR.getField this "activity")
        if JR.truth (<- JR.eq l_viewCompositeInterface JV.null) then
            let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(JV.str "Activity Null"), this])
            pure ()
        let mut l_view : JV := (<- JR.call l_viewCompositeInterface "getView_0" #[])
        if JR.truth (<- JR.eq (<- JR.call l_view "getWindowToken_0" #[]) JV.null) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window"), this, (<- JR.getField l_commonStrings "RUN")])
            return JV.null
        let mut l_token : JV := (<- JR.call l_view "getWindowToken_0" #[])
        let _ := (<- JR.call l_inputMethodManager "hideSoftInputFromWindow_2" #[l_token, (JV.int 0)])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "activity" l_activity
    pure this

initialize JR.registerClass {
    name := "HideVirtualKeyboardRunnable",
    javaName := "org.allbinary.android.input.api3.HideVirtualKeyboardRunnable",
    super := "Object",
    interfaces := #["Runnable"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("activity", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["Activity"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HideVirtualKeyboardRunnable


