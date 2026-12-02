-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ConstrainedMotionRectangles

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_applyMotionRectangleConstraints_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangles : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Start - Size Before: ") (<- JR.call (<- JR.call l_motionRectangles "getVector_0" #[]) "size_0" #[])), this, (JV.str "applyMotionRectangleConstraints")])
    let mut l_bufferedImageArray : JV := (<- JR.call (<- JR.call l_motionRectangles "getImageComparisonResult_0" #[]) "getBufferedImages_0" #[])
    let mut l_bufferedImage : JV := (<- JR.aget l_bufferedImageArray (JV.int 1))
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_vector2 : JV := (<- JR.call l_motionRectangles "getVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector2 "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_index := (JR.inc l_index)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_motionRectangle : JV := (<- JR.call l_vector2 "get_1" #[l_index])
            let mut l_rectangle : JV := (<- JR.call l_motionRectangle "getRectangle_0" #[])
            let mut l_isTooSmall : JV := (<- JR.call (<- JR.call this "getMotionRectangleConstraintsInterface_0" #[]) "isTooSmall_1" #[l_rectangle])
            if JR.truth l_isTooSmall then
                continue
            let mut l_isAreaTooSmall : JV := (<- JR.call (<- JR.call this "getMotionRectangleConstraintsInterface_0" #[]) "isAreaTooSmall_1" #[l_rectangle])
            if JR.truth l_isAreaTooSmall then
                continue
            let mut l_isTooBig : JV := (<- JR.call (<- JR.call this "getMotionRectangleConstraintsInterface_0" #[]) "isTooBig_1" #[l_rectangle])
            if JR.truth l_isTooBig then
                continue
            let mut l_isValid : JV := (<- JR.call (<- JR.call this "getMotionRectangleConstraintsInterface_0" #[]) "isValid_3" #[(<- JR.call (<- JR.callInherited this "ConstrainedMotionRectangles" "getImageComparisonResult_0" #[]) "getFrameTwo_0" #[]), l_bufferedImage, (<- JR.call l_motionRectangle "getRectangle_0" #[])])
            if JR.truth (JR.not l_isValid) then
                continue
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (JR.not l_isTooSmall) (do pure (JR.not l_isAreaTooSmall))) (do pure (JR.not l_isTooBig))) (do pure l_isValid)) then
                let _ := (<- JR.call l_vector "add_1" #[l_motionRectangle])
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.callInherited this "ConstrainedMotionRectangles" "setVector_1" #[l_vector])
    pure JV.null


def m_getMotionRectangleConstraintsInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "motionRectangleConstraintsInterface")


def m_setMotionRectangleConstraintsInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangleConstraintsInterface : JV := (JR.arg jargs 0)
    JR.setField this "motionRectangleConstraintsInterface" l_motionRectangleConstraintsInterface
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangleConstraintsInterface : JV := (JR.arg jargs 0)
    let mut l_motionRectangles : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "MotionRectangles" this #[(<- JR.getStatic "ConstrainedMotionRectangles" "NAME"), (<- JR.call l_motionRectangles "getImageComparisonResult_0" #[])]
    let _ <- jfields this
    let _ := (<- JR.call this "setMotionRectangleConstraintsInterface_1" #[l_motionRectangleConstraintsInterface])
    pure this

initialize JR.registerClass {
    name := "ConstrainedMotionRectangles",
    javaName := "org.allbinary.media.image.comparison.motion.ConstrainedMotionRectangles",
    super := "MotionRectangles",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("motionRectangleConstraintsInterface", JV.null)],
    statics := #[("NAME", (JV.str "constrainedMotionRectangles_"))],
    methods := #[
        ("applyMotionRectangleConstraints_1", #["MotionRectangles"], false, m_applyMotionRectangleConstraints_1), 
        ("getMotionRectangleConstraintsInterface_0", #[], false, m_getMotionRectangleConstraintsInterface_0), 
        ("setMotionRectangleConstraintsInterface_1", #["MotionRectangleConstraintsInterface"], false, m_setMotionRectangleConstraintsInterface_1), 
        ("jinit_2", #["MotionRectangleConstraintsInterface", "MotionRectangles"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ConstrainedMotionRectangles


