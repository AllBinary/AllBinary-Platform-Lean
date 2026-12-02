-- Generated Code Do Not Modify
-- package org.allbinary.media.image.analysis
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageColorRangeResults

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getColorRangeInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "colorRangeInterface")


def m_setColorRangeInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorRangeInterface : JV := (JR.arg jargs 0)
    JR.setField this "colorRangeInterface" l_colorRangeInterface
    pure JV.null


def m_getMatchingPixelsChecked_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.getField this "matchingPixelsChecked"))


def m_setMatchingPixelsChecked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_matchingPixelsChecked : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "matchingPixelsChecked" (JR.asJ l_matchingPixelsChecked)
    pure JV.null


def m_addMatchingPixelsChecked_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "matchingPixelsChecked" (JR.inc (<- JR.getField this "matchingPixelsChecked"))
    pure JV.null


def m_getTotalPixelsChecked_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.getField this "totalPixelsChecked"))


def m_addTotalPixelsChecked_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "totalPixelsChecked" (JR.inc (<- JR.getField this "totalPixelsChecked"))
    pure JV.null


def m_setTotalPixelsChecked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_totalPixelsChecked : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "totalPixelsChecked" (JR.asJ l_totalPixelsChecked)
    pure JV.null


def m_getPercent_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asF ((<- JR.div (JR.toF (<- JR.call this "getMatchingPixelsChecked_0" #[])) (JR.toF (<- JR.call this "getTotalPixelsChecked_0" #[])))))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setColorRangeInterface_1" #[(<- JR.new "ColorRange" #[])])
    pure this

initialize JR.registerClass {
    name := "ImageColorRangeResults",
    javaName := "org.allbinary.media.image.analysis.ImageColorRangeResults",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("colorRangeInterface", JV.null), ("matchingPixelsChecked", (JV.long 0)), ("totalPixelsChecked", (JV.long 0))],
    statics := #[],
    methods := #[
        ("getColorRangeInterface_0", #[], false, m_getColorRangeInterface_0), 
        ("setColorRangeInterface_1", #["ColorRangeInterface"], false, m_setColorRangeInterface_1), 
        ("getMatchingPixelsChecked_0", #[], false, m_getMatchingPixelsChecked_0), 
        ("setMatchingPixelsChecked_1", #["long"], false, m_setMatchingPixelsChecked_1), 
        ("addMatchingPixelsChecked_0", #[], false, m_addMatchingPixelsChecked_0), 
        ("getTotalPixelsChecked_0", #[], false, m_getTotalPixelsChecked_0), 
        ("addTotalPixelsChecked_0", #[], false, m_addTotalPixelsChecked_0), 
        ("setTotalPixelsChecked_1", #["long"], false, m_setTotalPixelsChecked_1), 
        ("getPercent_0", #[], false, m_getPercent_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageColorRangeResults


