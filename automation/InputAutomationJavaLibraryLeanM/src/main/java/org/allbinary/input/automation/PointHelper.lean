-- Generated Code Do Not Modify
-- package org.allbinary.input.automation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PointHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCenterPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (<- JR.add (JR.toD (<- JR.call l_rectangle "getX_0" #[])) (<- JR.div (JR.toD (<- JR.call l_rectangle "getWidth_0" #[])) (<- JR.getStatic "PointHelper" "two"))))
    let mut l_y : JV := (JR.asD (<- JR.add (JR.toD (<- JR.call l_rectangle "getY_0" #[])) (<- JR.div (JR.toD (<- JR.call l_rectangle "getHeight_0" #[])) (<- JR.getStatic "PointHelper" "two"))))
    return (<- JR.callStatic "PointFactory" "getInstance_2" #[(JR.toI l_x), (JR.toI l_y)])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PointHelper",
    javaName := "org.allbinary.input.automation.PointHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("two", (JR.asD (JV.int 2)))],
    methods := #[
        ("getCenterPoint_1", #["Rectangle"], true, m_getCenterPoint_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PointHelper


