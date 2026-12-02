-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.constraints
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NoMotionRectangleConstraints

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let mut l_bufferedImage : JV := (JR.arg jargs 1)
    let mut l_rectangle : JV := (JR.arg jargs 2)
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MotionRectangleConstraints" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "NoMotionRectangleConstraints" "setMinDimension_1" #[(<- JR.new "Dimension" #[(JV.int 0), (JV.int 0)])])
    let _ := (<- JR.callInherited this "NoMotionRectangleConstraints" "setMinArea_1" #[(JV.int 0)])
    let _ := (<- JR.callInherited this "NoMotionRectangleConstraints" "setMaxDimension_1" #[(<- JR.new "Dimension" #[(<- JR.getStatic "Integer" "MAX_VALUE"), (<- JR.getStatic "Integer" "MAX_VALUE")])])
    let _ := (<- JR.callInherited this "NoMotionRectangleConstraints" "setMaxMotionRectangles_1" #[(<- JR.getStatic "Integer" "MAX_VALUE")])
    pure this

initialize JR.registerClass {
    name := "NoMotionRectangleConstraints",
    javaName := "org.allbinary.input.automation.module.generic.constraints.NoMotionRectangleConstraints",
    super := "MotionRectangleConstraints",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("isValid_3", #["Long", "BufferedImage", "Rectangle"], false, m_isValid_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NoMotionRectangleConstraints


