-- Generated Code Do Not Modify
-- package org.allbinary.graphics.canvas.transition.progress
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidTitleProgressBar

def jfields (this : JV) : JM JV := do
    JR.setField this "showTitleProgressBarRunnable" (<- JR.newWith "AndroidTitleProgressBar_ShowTitleProgressBarRunnable" this #[] #[this])
    JR.setField this "dismissTitleProgressBarRunnable" (<- JR.newWith "AndroidTitleProgressBar_DismissTitleProgressBarRunnable" this #[] #[this])
    JR.setField this "progressDialogPortionSetProgressRunnable" (<- JR.newWith "AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable" this #[] #[this])
    JR.setField this "progressDialogSetProgressRunnable" (<- JR.newWith "AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable" this #[] #[this])
    JR.setField this "progressActivity" (<- JR.getStatic "NullProgressActivity" "NULL_PROGRESS_ACTIVITY")
    JR.setField this "portion" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    JR.setField this "progressActivity" l_activity
    pure JV.null


def m_isInitialized_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "progressActivity") (<- JR.getStatic "NullProgressActivity" "NULL_PROGRESS_ACTIVITY")) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getInherited this "AndroidTitleProgressBar" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "START_METHOD_NAME")])
        let _ := (<- JR.callSuper "ProgressCanvas" this "start_0" #[])
        let _ := (<- JR.call (<- JR.getField this "progressActivity") "runOnUiThread_1" #[(<- JR.getField this "showTitleProgressBarRunnable")])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getInherited this "AndroidTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "START_METHOD_NAME"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def m_end_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getInherited this "AndroidTitleProgressBar" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "END_METHOD_NAME")])
        let _ := (<- JR.call (<- JR.getField this "progressActivity") "runOnUiThread_1" #[(<- JR.getField this "dismissTitleProgressBarRunnable")])
        let _ := (<- JR.callSuper "ProgressCanvas" this "end_0" #[])
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let _ := (<- JR.call (<- JR.getInherited this "AndroidTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "END_METHOD_NAME"), l_e])
            pure ()
        else
            throw jex5
    pure JV.null


def m_addPortion_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_text : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    try
        let _ := (<- JR.callSuper "ProgressCanvas" this "addPortion_3" #[l_value, l_text, l_index])
        JR.setField this "portion" (JR.asI l_value)
        let _ := (<- JR.call (<- JR.getField this "progressActivity") "runOnUiThread_1" #[(<- JR.getField this "progressDialogPortionSetProgressRunnable")])
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (<- JR.call (<- JR.getInherited this "AndroidTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getInherited this "AndroidTitleProgressBar" "ADD_PORTION"), l_e])
            pure ()
        else
            throw jex6
    pure JV.null


def m_addNormalPortion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_text : JV := (JR.arg jargs 1)
    try
        let _ := (<- JR.callSuper "ProgressCanvas" this "addNormalPortion_2" #[l_value, l_text])
        JR.setField this "portion" (JR.asI l_value)
        let _ := (<- JR.call (<- JR.getField this "progressActivity") "runOnUiThread_1" #[(<- JR.getField this "progressDialogPortionSetProgressRunnable")])
        pure ()
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let _ := (<- JR.call (<- JR.getInherited this "AndroidTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getInherited this "AndroidTitleProgressBar" "ADD_PORTION"), l_e])
            pure ()
        else
            throw jex7
    pure JV.null


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    try
        let _ := (<- JR.callSuper "ProgressCanvas" this "setValue_1" #[l_value])
        let _ := (<- JR.call (<- JR.getField this "progressActivity") "runOnUiThread_1" #[(<- JR.getField this "progressDialogSetProgressRunnable")])
        pure ()
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            let _ := (<- JR.call (<- JR.getInherited this "AndroidTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidTitleProgressBar" "commonStrings") "EXCEPTION"), this, (JV.str "setValue"), l_e])
            pure ()
        else
            throw jex8
    pure JV.null


def m_waitUntilDisplayed_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 1)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "ProgressCanvas" this #[l_title, l_backgroundBasicColor, l_foregroundBasicColor]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidTitleProgressBar",
    javaName := "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar",
    super := "ProgressCanvas",
    interfaces := #[],
    isInterface := false,
    fields := #[("showTitleProgressBarRunnable", JV.null), ("dismissTitleProgressBarRunnable", JV.null), ("progressDialogPortionSetProgressRunnable", JV.null), ("progressDialogSetProgressRunnable", JV.null), ("progressActivity", JV.null), ("portion", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_1", #["ProgressActivityInterface"], false, m_init_1), 
        ("isInitialized_0", #[], false, m_isInitialized_0), 
        ("start_0", #[], false, m_start_0), 
        ("end_0", #[], false, m_end_0), 
        ("addPortion_3", #["int", "String", "int"], false, m_addPortion_3), 
        ("addNormalPortion_2", #["int", "String"], false, m_addNormalPortion_2), 
        ("setValue_1", #["int"], false, m_setValue_1), 
        ("waitUntilDisplayed_0", #[], false, m_waitUntilDisplayed_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_3", #["String", "BasicColor", "BasicColor"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidTitleProgressBar


namespace jclass_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_value : JV := (JR.asI (JR.toI (<- JR.call (<- JR.getField this "androidTitleProgressBar") "getValue_0" #[])))
        let _ := (<- JR.call (<- JR.getField (<- JR.getField this "androidTitleProgressBar") "progressActivity") "onTitleProgressBarSetProgress_1" #[l_value])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidTitleProgressBar : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "androidTitleProgressBar" l_androidTitleProgressBar
    pure this

initialize JR.registerClass {
    name := "AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable",
    javaName := "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarSetProgressRunnable",
    super := "Object",
    interfaces := #["Runnable"],
    isInterface := false,
    fields := #[("jouter", JV.null), ("androidTitleProgressBar", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["AndroidTitleProgressBar"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable


namespace jclass_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_value : JV := (JR.asI (JR.toI ((<- JR.add (<- JR.call (<- JR.getField this "androidTitleProgressBar") "getValue_0" #[]) (<- JR.div (<- JR.call (<- JR.getField this "androidTitleProgressBar") "getMaxValue_0" #[]) (<- JR.getField (<- JR.getField this "androidTitleProgressBar") "portion"))))))
        let _ := (<- JR.call (<- JR.getField (<- JR.getField this "androidTitleProgressBar") "progressActivity") "onTitleProgressBarSetProgress_1" #[l_value])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidTitleProgressBar : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "androidTitleProgressBar" l_androidTitleProgressBar
    pure this

initialize JR.registerClass {
    name := "AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable",
    javaName := "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarPortionSetProgressRunnable",
    super := "Object",
    interfaces := #["Runnable"],
    isInterface := false,
    fields := #[("jouter", JV.null), ("androidTitleProgressBar", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["AndroidTitleProgressBar"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable


namespace jclass_AndroidTitleProgressBar_ShowTitleProgressBarRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_maxValue : JV := (JR.asI (JR.toI (<- JR.call (<- JR.getField this "androidTitleProgressBar") "getMaxValue_0" #[])))
        let _ := (<- JR.call (<- JR.getField (<- JR.getField this "androidTitleProgressBar") "progressActivity") "onShowTitleProgressBar_2" #[l_maxValue, (JV.bool false)])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidTitleProgressBar : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "androidTitleProgressBar" l_androidTitleProgressBar
    pure this

initialize JR.registerClass {
    name := "AndroidTitleProgressBar_ShowTitleProgressBarRunnable",
    javaName := "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$ShowTitleProgressBarRunnable",
    super := "Object",
    interfaces := #["Runnable"],
    isInterface := false,
    fields := #[("jouter", JV.null), ("androidTitleProgressBar", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["AndroidTitleProgressBar"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidTitleProgressBar_ShowTitleProgressBarRunnable


namespace jclass_AndroidTitleProgressBar_DismissTitleProgressBarRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let _ := (<- JR.call (<- JR.getField (<- JR.getField this "androidTitleProgressBar") "progressActivity") "onDismissTitleProgressBar_0" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidTitleProgressBar : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "androidTitleProgressBar" l_androidTitleProgressBar
    pure this

initialize JR.registerClass {
    name := "AndroidTitleProgressBar_DismissTitleProgressBarRunnable",
    javaName := "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$DismissTitleProgressBarRunnable",
    super := "Object",
    interfaces := #["Runnable"],
    isInterface := false,
    fields := #[("jouter", JV.null), ("androidTitleProgressBar", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["AndroidTitleProgressBar"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidTitleProgressBar_DismissTitleProgressBarRunnable


