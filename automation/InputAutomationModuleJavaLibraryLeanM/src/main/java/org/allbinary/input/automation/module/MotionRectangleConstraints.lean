-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MotionRectangleConstraints

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMinDimension_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "minDimension")


def m_getMaxDimension_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "maxDimension")


def m_isTooSmall_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.lt (<- JR.getField l_rectangle "width") (<- JR.getField (<- JR.call this "getMinDimension_0" #[]) "width")) (do pure (<- JR.lt (<- JR.getField l_rectangle "height") (<- JR.getField (<- JR.call this "getMinDimension_0" #[]) "height")))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isAreaTooSmall_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.lt (<- JR.mul (<- JR.getField l_rectangle "width") (<- JR.getField l_rectangle "height")) (<- JR.call this "getMinArea_0" #[])) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isTooBig_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.gt (<- JR.getField l_rectangle "width") (<- JR.getField (<- JR.call this "getMaxDimension_0" #[]) "width")) (do pure (<- JR.gt (<- JR.getField l_rectangle "height") (<- JR.getField (<- JR.call this "getMaxDimension_0" #[]) "height")))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isValid_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let mut l_bufferedImage : JV := (JR.arg jargs 1)
    let mut l_rectangle : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def m_setMinDimension_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minDimension : JV := (JR.arg jargs 0)
    JR.setField this "minDimension" l_minDimension
    pure JV.null


def m_setMaxDimension_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxDimension : JV := (JR.arg jargs 0)
    JR.setField this "maxDimension" l_maxDimension
    pure JV.null


def m_getMaxMotionRectangles_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "maxMotionRectangles"))


def m_setMaxMotionRectangles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxMotionRectangles : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "maxMotionRectangles" (JR.asI l_maxMotionRectangles)
    pure JV.null


def m_getMinArea_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "minArea"))


def m_setMinArea_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minArea : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "minArea" (JR.asI l_minArea)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MotionRectangleConstraints",
    javaName := "org.allbinary.input.automation.module.MotionRectangleConstraints",
    super := "Object",
    interfaces := #["MotionRectangleConstraintsInterface"],
    isInterface := false,
    fields := #[("minDimension", JV.null), ("maxDimension", JV.null), ("maxMotionRectangles", (JV.int 0)), ("minArea", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getMinDimension_0", #[], false, m_getMinDimension_0), 
        ("getMaxDimension_0", #[], false, m_getMaxDimension_0), 
        ("isTooSmall_1", #["Rectangle"], false, m_isTooSmall_1), 
        ("isAreaTooSmall_1", #["Rectangle"], false, m_isAreaTooSmall_1), 
        ("isTooBig_1", #["Rectangle"], false, m_isTooBig_1), 
        ("isValid_3", #["Long", "BufferedImage", "Rectangle"], false, m_isValid_3), 
        ("setMinDimension_1", #["Dimension"], false, m_setMinDimension_1), 
        ("setMaxDimension_1", #["Dimension"], false, m_setMaxDimension_1), 
        ("getMaxMotionRectangles_0", #[], false, m_getMaxMotionRectangles_0), 
        ("setMaxMotionRectangles_1", #["int"], false, m_setMaxMotionRectangles_1), 
        ("getMinArea_0", #[], false, m_getMinArea_0), 
        ("setMinArea_1", #["int"], false, m_setMinArea_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MotionRectangleConstraints


