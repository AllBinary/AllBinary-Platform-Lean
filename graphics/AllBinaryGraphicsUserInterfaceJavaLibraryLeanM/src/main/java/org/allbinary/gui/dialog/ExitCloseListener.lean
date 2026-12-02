-- Generated Code Do Not Modify
-- package org.allbinary.gui.dialog
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ExitCloseListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onClose_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "System" "exit_1" #[(JV.int (-1))])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ExitCloseListener",
    javaName := "org.allbinary.gui.dialog.ExitCloseListener",
    super := "Object",
    interfaces := #["CloseJDialogListenerInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("onClose_0", #[], false, m_onClose_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ExitCloseListener


