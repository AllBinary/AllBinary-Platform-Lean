-- Generated Code Do Not Modify
-- package org.allbinary.graphics.canvas.transition.progress
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ProgressRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_midletActivity : JV := (JR.arg jargs 0)
    let mut l_progressCanvas : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ARunnable" this #[]
    let _ <- jfields this
    let mut l_midletActivity2 : JV := l_midletActivity
    JR.setField this "midletActivity" l_midletActivity2
    JR.setField this "progressCanvas" l_progressCanvas
    pure this

initialize JR.registerClass {
    name := "ProgressRunnable",
    javaName := "org.allbinary.graphics.canvas.transition.progress.ProgressRunnable",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("midletActivity", JV.null), ("progressCanvas", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_2", #["Activity", "ProgressCanvas"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ProgressRunnable


