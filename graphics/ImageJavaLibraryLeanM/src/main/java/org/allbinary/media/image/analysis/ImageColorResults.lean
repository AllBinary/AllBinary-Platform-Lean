-- Generated Code Do Not Modify
-- package org.allbinary.media.image.analysis
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageColorResults

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getColorRange_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "colorRange")


def m_setColorRange_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorRange : JV := (JR.arg jargs 0)
    JR.setField this "colorRange" l_colorRange
    pure JV.null


def m_getColorAverage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "colorAverage")


def m_setColorAverage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorAverage : JV := (JR.arg jargs 0)
    JR.setField this "colorAverage" l_colorAverage
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setColorRange_1" #[(<- JR.new "ColorRange" #[])])
    let _ := (<- JR.call (<- JR.call this "getColorRange_0" #[]) "setMaxRed_1" #[(JV.int (-1))])
    let _ := (<- JR.call (<- JR.call this "getColorRange_0" #[]) "setMaxGreen_1" #[(JV.int (-1))])
    let _ := (<- JR.call (<- JR.call this "getColorRange_0" #[]) "setMaxBlue_1" #[(JV.int (-1))])
    let _ := (<- JR.call (<- JR.call this "getColorRange_0" #[]) "setMinRed_1" #[(JV.int 256)])
    let _ := (<- JR.call (<- JR.call this "getColorRange_0" #[]) "setMinGreen_1" #[(JV.int 256)])
    let _ := (<- JR.call (<- JR.call this "getColorRange_0" #[]) "setMinBlue_1" #[(JV.int 256)])
    let _ := (<- JR.call this "setColorAverage_1" #[(<- JR.new "ColorAverage" #[])])
    pure this

initialize JR.registerClass {
    name := "ImageColorResults",
    javaName := "org.allbinary.media.image.analysis.ImageColorResults",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("colorRange", JV.null), ("colorAverage", JV.null)],
    statics := #[],
    methods := #[
        ("getColorRange_0", #[], false, m_getColorRange_0), 
        ("setColorRange_1", #["ColorRange"], false, m_setColorRange_1), 
        ("getColorAverage_0", #[], false, m_getColorAverage_0), 
        ("setColorAverage_1", #["ColorAverage"], false, m_setColorAverage_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageColorResults


