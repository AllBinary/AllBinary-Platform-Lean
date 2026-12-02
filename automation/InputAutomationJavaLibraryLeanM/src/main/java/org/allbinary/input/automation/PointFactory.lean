-- Generated Code Do Not Modify
-- package org.allbinary.input.automation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PointFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PointFactory" "pointArray" (<- JR.newArray "L" 2 #[(JV.int 3000), (JV.int 3000)])
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_point : JV := (<- JR.aget (<- JR.aget (<- JR.getStatic "PointFactory" "pointArray") l_x) l_y)
    if JR.truth (<- JR.eq l_point JV.null) then
        JR.aset (<- JR.aget (<- JR.getStatic "PointFactory" "pointArray") l_x) l_y (<- JR.new "Point" #[l_x, l_y])
        l_point := (<- JR.aget (<- JR.aget (<- JR.getStatic "PointFactory" "pointArray") l_x) l_y)
        pure ()
    return l_point


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PointFactory",
    javaName := "org.allbinary.input.automation.PointFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("pointArray", JV.null)],
    methods := #[
        ("getInstance_2", #["int", "int"], true, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PointFactory


