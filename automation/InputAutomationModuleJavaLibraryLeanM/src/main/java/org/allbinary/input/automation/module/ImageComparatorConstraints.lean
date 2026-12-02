-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageComparatorConstraints

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getAvoidVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "avoidVector")


def m_isColorAllowed_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asI (JR.arg jargs 0))
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_color : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def m_isCollisionWithAvoidRectangles_1_Rectangle (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let mut l_isCollsionWithAvoidRectangles : JV := (JV.bool false)
    let mut l_avoidVector : JV := (<- JR.call this "getAvoidVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_avoidVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_avoidRectangle : JV := (<- JR.call l_avoidVector "get_1" #[l_index])
            if JR.truth (<- JR.callStatic "RectangleCollisionUtil" "isCollision_2" #[l_avoidRectangle, l_rectangle]) then
                l_isCollsionWithAvoidRectangles := (JV.bool true)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_isCollsionWithAvoidRectangles


def m_isCollisionWithAvoidRectangles_1_GPoint (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let mut l_isCollsionWithAvoidRectangles : JV := (JV.bool false)
    let mut l_avoidVector : JV := (<- JR.call this "getAvoidVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_avoidVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_avoidRectangle : JV := (<- JR.call l_avoidVector "get_1" #[l_index])
            if JR.truth (<- JR.callStatic "RectangleCollisionUtil" "isCollision_2" #[l_avoidRectangle, l_point]) then
                l_isCollsionWithAvoidRectangles := (JV.bool true)
                break
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_isCollsionWithAvoidRectangles


def m_setAvoidVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_avoidVector : JV := (JR.arg jargs 0)
    JR.setField this "avoidVector" l_avoidVector
    pure JV.null


def m_getMaxNonMatchingPixelDeltas_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "maxNonMatchingPixelDeltas"))


def m_setMaxNonMatchingPixelDeltas_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxNonMatchingPixelDeltas : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "maxNonMatchingPixelDeltas" (JR.asI l_maxNonMatchingPixelDeltas)
    pure JV.null


def m_isFrameAllowed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asI (JR.arg jargs 0))
    let mut l_remainder : JV := (JR.asI ((<- JR.rem ((<- JR.add l_frame (JV.int 1))) (<- JR.getField this "doImageComparisonEveryNthFrame"))))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str " Frame: ") l_frame) (JV.str " remainder: ")) l_remainder) (JV.str " this.doImageComparisonEveryNthFrame: ")) (<- JR.getField this "doImageComparisonEveryNthFrame")), this, (JV.str "isCollisionWithAvoidRectangles")])
    if JR.truth (<- JR.eq l_remainder (JV.int 0)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isImageValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_avoidVector : JV := (<- JR.call this "getAvoidVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_avoidVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_avoidRectangle : JV := (<- JR.call l_avoidVector "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Avoid Rectangle: ") l_avoidRectangle), this, (JV.str "log")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_doImageComparisonEveryNthFrame : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "doImageComparisonEveryNthFrame" (JR.asI l_doImageComparisonEveryNthFrame)
    let _ := (<- JR.call this "setAvoidVector_1" #[(<- JR.new "BasicArrayListD" #[])])
    pure this

initialize JR.registerClass {
    name := "ImageComparatorConstraints",
    javaName := "org.allbinary.input.automation.module.ImageComparatorConstraints",
    super := "Object",
    interfaces := #["ImageComparatorConstraintsInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("avoidVector", JV.null), ("maxNonMatchingPixelDeltas", (JV.int 0)), ("doImageComparisonEveryNthFrame", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getAvoidVector_0", #[], false, m_getAvoidVector_0), 
        ("isColorAllowed_3", #["int", "GPoint", "Color"], false, m_isColorAllowed_3), 
        ("isCollisionWithAvoidRectangles_1", #["Rectangle"], false, m_isCollisionWithAvoidRectangles_1_Rectangle), 
        ("isCollisionWithAvoidRectangles_1", #["GPoint"], false, m_isCollisionWithAvoidRectangles_1_GPoint), 
        ("setAvoidVector_1", #["BasicArrayList"], false, m_setAvoidVector_1), 
        ("getMaxNonMatchingPixelDeltas_0", #[], false, m_getMaxNonMatchingPixelDeltas_0), 
        ("setMaxNonMatchingPixelDeltas_1", #["int"], false, m_setMaxNonMatchingPixelDeltas_1), 
        ("isFrameAllowed_1", #["int"], false, m_isFrameAllowed_1), 
        ("isImageValid_1", #["BufferedImage"], false, m_isImageValid_1), 
        ("log_0", #[], false, m_log_0), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageComparatorConstraints


