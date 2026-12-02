-- Generated Code Do Not Modify
-- package org.allbinary.animation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SideScrollerAnimation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_jump_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_walk_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_crouch_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SideScrollerAnimation",
    javaName := "org.allbinary.animation.SideScrollerAnimation",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jump_0", #[], false, m_jump_0), 
        ("walk_0", #[], false, m_walk_0), 
        ("run_0", #[], false, m_run_0), 
        ("crouch_0", #[], false, m_crouch_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SideScrollerAnimation


