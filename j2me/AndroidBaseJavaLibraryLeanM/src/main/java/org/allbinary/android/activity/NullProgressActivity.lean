-- Generated Code Do Not Modify
-- package org.allbinary.android.activity
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullProgressActivity

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullProgressActivity" "NULL_PROGRESS_ACTIVITY" (<- JR.new "NullProgressActivity" #[])
    pure JV.null


def m_runOnUiThread_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_action : JV := (JR.arg jargs 0)
    pure JV.null


def m_onDismissTitleProgressBar_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_onShowTitleProgressBar_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_indeterminate : JV := (JR.arg jargs 1)
    pure JV.null


def m_onTitleProgressBarSetProgress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullProgressActivity",
    javaName := "org.allbinary.android.activity.NullProgressActivity",
    super := "Object",
    interfaces := #["ProgressActivityInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_PROGRESS_ACTIVITY", JV.null)],
    methods := #[
        ("runOnUiThread_1", #["Runnable"], false, m_runOnUiThread_1), 
        ("onDismissTitleProgressBar_0", #[], false, m_onDismissTitleProgressBar_0), 
        ("onShowTitleProgressBar_2", #["int", "boolean"], false, m_onShowTitleProgressBar_2), 
        ("onTitleProgressBarSetProgress_1", #["int"], false, m_onTitleProgressBarSetProgress_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullProgressActivity


