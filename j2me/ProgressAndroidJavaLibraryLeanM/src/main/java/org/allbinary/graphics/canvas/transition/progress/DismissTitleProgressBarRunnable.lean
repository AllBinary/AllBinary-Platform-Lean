-- Generated Code Do Not Modify
-- package org.allbinary.graphics.canvas.transition.progress
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DismissTitleProgressBarRunnable

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "ZOOM_OUT_AND_IN" (<- JR.arrayOf "I" #[(<- JR.getField (<- JR.callStatic "TransistionTypes" "getInstance_0" #[]) "ZOOM_OUT"), (<- JR.getField (<- JR.callStatic "TransistionTypes" "getInstance_0" #[]) "ZOOM_IN")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getInherited this "DismissTitleProgressBarRunnable" "midletActivity") "onDismissProgress_1" #[(<- JR.getField this "ZOOM_OUT_AND_IN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_midletActivity : JV := (JR.arg jargs 0)
    let mut l_progressCanvas : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ProgressRunnable" this #[l_midletActivity, l_progressCanvas]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DismissTitleProgressBarRunnable",
    javaName := "org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable",
    super := "ProgressRunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("ZOOM_OUT_AND_IN", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_2", #["Activity", "ProgressCanvas"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DismissTitleProgressBarRunnable


