-- Generated Code Do Not Modify
-- package org.allbinary.android.view
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BaseViewWrapper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BaseViewWrapper" "NULL_VIEW_WRAPPER" (<- JR.new "BaseViewWrapper" #[])
    pure JV.null


def m_invalidate_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_postInvalidate_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BaseViewWrapper",
    javaName := "org.allbinary.android.view.BaseViewWrapper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_VIEW_WRAPPER", JV.null)],
    methods := #[
        ("invalidate_0", #[], false, m_invalidate_0), 
        ("postInvalidate_0", #[], false, m_postInvalidate_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BaseViewWrapper


