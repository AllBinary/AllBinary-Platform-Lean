-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.constraints
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NoImageComparatorConstraints

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isColorAllowed_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asI (JR.arg jargs 0))
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_color : JV := (JR.arg jargs 2)
    return (JV.bool true)


def m_isImageValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ImageComparatorConstraints" this #[(JV.int 1)]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "NoImageComparatorConstraints" "setMaxNonMatchingPixelDeltas_1" #[(<- JR.getStatic "Integer" "MAX_VALUE")])
    pure this

initialize JR.registerClass {
    name := "NoImageComparatorConstraints",
    javaName := "org.allbinary.input.automation.module.generic.constraints.NoImageComparatorConstraints",
    super := "ImageComparatorConstraints",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("isColorAllowed_3", #["int", "GPoint", "Color"], false, m_isColorAllowed_3), 
        ("isImageValid_1", #["BufferedImage"], false, m_isImageValid_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NoImageComparatorConstraints


