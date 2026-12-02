-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.contraints.display.browser
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DisplayInBrowserContraintsData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DisplayInBrowserContraintsData",
    javaName := "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "DISPLAYBROWSERCONSTRAINTS_NAME")), ("FRAMEABLE", (JV.str "DISPLAYBROWSERCONSTRAINTS_FRAMEABLE")), ("MOUNTABLE", (JV.str "DISPLAYBROWSERCONSTRAINTS_MOUNTABLE")), ("QUICKFRAMEABLE", (JV.str "DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE")), ("MOUNTABLELINK", (JV.str "DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DisplayInBrowserContraintsData


