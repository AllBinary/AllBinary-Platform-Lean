-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PointsUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PointsUtil" "instance" (<- JR.new "PointsUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PointsUtil" "instance")


def m_doTransforms_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.arg jargs 1)
    let mut l_fulcrumPoint : JV := (JR.arg jargs 2)
    return (<- JR.call (<- JR.callStatic "VectorRotationGenerator" "getInstance_0" #[]) "getListAtAngle_4" #[(<- JR.call l_fulcrumPoint "getX_0" #[]), (<- JR.call l_fulcrumPoint "getY_0" #[]), l_pointVector, (<- JR.call (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "getAt_1" #[(<- JR.call l_angle "intValue_0" #[])])])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PointsUtil",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.PointsUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("doTransforms_3", #["BasicArrayList", "Double", "GPoint"], false, m_doTransforms_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PointsUtil


