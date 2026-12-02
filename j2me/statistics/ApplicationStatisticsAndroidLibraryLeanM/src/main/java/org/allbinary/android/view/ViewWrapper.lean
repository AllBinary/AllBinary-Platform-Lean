-- Generated Code Do Not Modify
-- package org.allbinary.android.view
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ViewWrapper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_invalidate_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "view") "invalidate_0" #[])
    pure JV.null


def m_postInvalidate_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "view") "postInvalidate_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_view : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BaseViewWrapper" this #[]
    let _ <- jfields this
    JR.setField this "view" l_view
    pure this

initialize JR.registerClass {
    name := "ViewWrapper",
    javaName := "org.allbinary.android.view.ViewWrapper",
    super := "BaseViewWrapper",
    interfaces := #[],
    isInterface := false,
    fields := #[("view", JV.null)],
    statics := #[],
    methods := #[
        ("invalidate_0", #[], false, m_invalidate_0), 
        ("postInvalidate_0", #[], false, m_postInvalidate_0), 
        ("jinit_1", #["View"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ViewWrapper


