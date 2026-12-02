-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllMotionRectangles

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createMotionRectangles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonInfo : JV := (JR.arg jargs 0)
    let mut l_vector : JV := (<- JR.call l_imageComparisonInfo "getNonMatchingPixelVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_pixelDelta : JV := (<- JR.call l_vector "get_1" #[l_index])
            let _ := (<- JR.call this "addPixelDeltaToAMotionRectangle_1" #[l_pixelDelta])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_addPixelDeltaToExistingMotionRectangle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixelDelta : JV := (JR.arg jargs 0)
    let mut l_vector : JV := (<- JR.callInherited this "AllMotionRectangles" "getVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_motionRectangle : JV := (<- JR.call l_vector "get_1" #[l_index])
            if JR.truth (<- JR.call this "shouldPixelDeltaPartOfMotionRectangle_2" #[l_motionRectangle, l_pixelDelta]) then
                let mut l_newWidth : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getX_0" #[]) (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "x")))
                let mut l_newHeight : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getY_0" #[]) (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "y")))
                if JR.truth (<- JR.lt l_newWidth (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "width")) then
                    l_newWidth := (JR.asI (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "width"))
                    pure ()
                if JR.truth (<- JR.lt l_newHeight (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "height")) then
                    l_newHeight := (JR.asI (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "height"))
                    pure ()
                let _ := (<- JR.call (<- JR.call l_motionRectangle "getRectangle_0" #[]) "setSize_2" #[l_newWidth, l_newHeight])
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_addPixelDeltaToAMotionRectangle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixelDelta : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call this "addPixelDeltaToExistingMotionRectangle_1" #[l_pixelDelta])) then
        let mut l_newRectangle : JV := (<- JR.new "Rectangle" #[(<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getX_0" #[]), (<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getY_0" #[]), (JV.int 1), (JV.int 1)])
        let mut l_motionRectangle : JV := (<- JR.new "MotionRectangle" #[l_newRectangle])
        let _ := (<- JR.call (<- JR.call l_motionRectangle "getPixelDeltaVector_0" #[]) "add_1" #[l_pixelDelta])
        let _ := (<- JR.call (<- JR.callInherited this "AllMotionRectangles" "getVector_0" #[]) "add_1" #[l_motionRectangle])
        pure ()
    pure JV.null


def m_shouldPixelDeltaPartOfMotionRectangle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangle : JV := (JR.arg jargs 0)
    let mut l_pixelDelta : JV := (JR.arg jargs 1)
    let mut l_isPixelLeftOfTheRectangle : JV := (JV.bool false)
    if JR.truth (<- JR.gt (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "y") (<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getY_0" #[])) then
        throw (<- JR.new "Exception" #[(JV.str "PixelAboveTheRectangle")])
    if JR.truth (<- JR.gt (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "x") (<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getX_0" #[])) then
        l_isPixelLeftOfTheRectangle := (JV.bool true)
        pure ()
    if JR.truth (JR.not l_isPixelLeftOfTheRectangle) then
        return (<- JR.call this "isPixelDeltaLikelyPartOfMotionRectangle_2" #[l_motionRectangle, l_pixelDelta])
    return (JV.bool false)


def m_isPixelDeltaLikelyPartOfMotionRectangle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangle : JV := (JR.arg jargs 0)
    let mut l_pixelDelta : JV := (JR.arg jargs 1)
    let mut l_maxX : JV := (JR.asI (<- JR.add (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "x") (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "width")))
    let mut l_maxY : JV := (JR.asI (<- JR.add (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "y") (<- JR.getField (<- JR.call l_motionRectangle "getRectangle_0" #[]) "height")))
    let mut l_horizontalDistance : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getX_0" #[]) l_maxX))
    let mut l_verticalDistance : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getY_0" #[]) l_maxY))
    if JR.truth (<- JR.cand (<- JR.lt l_horizontalDistance (<- JR.getInherited this "AllMotionRectangles" "MAX_PIXEL_DISTANCE_THRESHOLD")) (do pure (<- JR.lt l_verticalDistance (<- JR.getInherited this "AllMotionRectangles" "MAX_PIXEL_DISTANCE_THRESHOLD")))) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonResult : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "MotionRectangles" this #[(<- JR.getStatic "AllMotionRectangles" "NAME"), l_imageComparisonResult]
    let _ <- jfields this
    let _ := (<- JR.call this "createMotionRectangles_1" #[l_imageComparisonResult])
    pure this

initialize JR.registerClass {
    name := "AllMotionRectangles",
    javaName := "org.allbinary.media.image.comparison.motion.AllMotionRectangles",
    super := "MotionRectangles",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "allMotionRectangles_"))],
    methods := #[
        ("createMotionRectangles_1", #["ImageComparisonResult"], false, m_createMotionRectangles_1), 
        ("addPixelDeltaToExistingMotionRectangle_1", #["PixelDelta"], false, m_addPixelDeltaToExistingMotionRectangle_1), 
        ("addPixelDeltaToAMotionRectangle_1", #["PixelDelta"], false, m_addPixelDeltaToAMotionRectangle_1), 
        ("shouldPixelDeltaPartOfMotionRectangle_2", #["MotionRectangle", "PixelDelta"], false, m_shouldPixelDeltaPartOfMotionRectangle_2), 
        ("isPixelDeltaLikelyPartOfMotionRectangle_2", #["MotionRectangle", "PixelDelta"], false, m_isPixelDeltaLikelyPartOfMotionRectangle_2), 
        ("jinit_1", #["ImageComparisonResult"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllMotionRectangles


