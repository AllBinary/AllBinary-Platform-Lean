-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ConsolidateMotionRectangles

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_consolidateMotionRectangles_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.callInherited this "ConsolidateMotionRectangles" "getVector_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Start - Size Before: ") (<- JR.call l_vector "size_0" #[])), this, (JV.str "consolidateMotionRectangleConstraints")])
    let mut l_removeVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_motionRectangle : JV := (<- JR.call l_vector "get_1" #[l_index])
            if true then
                let mut l_i : JV := (JR.asI (<- JR.add l_index (JV.int 1)))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.call l_vector "size_0" #[]))) then break
                    let mut l_motionRectangle2 : JV := (<- JR.call l_vector "get_1" #[l_i])
                    let mut l_rectangle : JV := (<- JR.call l_motionRectangle "getRectangle_0" #[])
                    let mut l_rectangle2 : JV := (<- JR.call l_motionRectangle2 "getRectangle_0" #[])
                    let mut l_x2 : JV := (JR.asI (<- JR.add (<- JR.getField l_rectangle "x") (<- JR.getField l_rectangle "width")))
                    let mut l_y2 : JV := (JR.asI (<- JR.add (<- JR.getField l_rectangle "y") (<- JR.getField l_rectangle "height")))
                    let mut l_rightX : JV := (JR.asI (<- JR.add (<- JR.getField l_rectangle2 "x") (<- JR.getField l_rectangle2 "width")))
                    let mut l_bottomY : JV := (JR.asI (<- JR.add (<- JR.getField l_rectangle2 "y") (<- JR.getField l_rectangle2 "height")))
                    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.le (<- JR.getField l_rectangle "x") (<- JR.getField l_rectangle2 "x")) (do pure (<- JR.le (<- JR.getField l_rectangle "y") (<- JR.getField l_rectangle2 "y")))) (do pure (<- JR.ge l_x2 l_rightX))) (do pure (<- JR.ge l_y2 l_bottomY))) then
                        let _ := (<- JR.call l_removeVector "add_1" #[l_motionRectangle2])
                        pure ()
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "remove_1" #[l_removeVector])
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_removeVector : JV := (JR.arg jargs 0)
    let mut l_vector : JV := (<- JR.callInherited this "ConsolidateMotionRectangles" "getVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_removeVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_vector "remove_1" #[(<- JR.call l_removeVector "get_1" #[l_index])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangles : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "MotionRectangles" this #[(<- JR.getStatic "ConsolidateMotionRectangles" "NAME"), (<- JR.call l_motionRectangles "getImageComparisonResult_0" #[])]
    let _ <- jfields this
    let mut l_vector : JV := (<- JR.call l_motionRectangles "getVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_motionRectangle : JV := (<- JR.call l_vector "get_1" #[l_index])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_motionRectangle "clone_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "consolidateMotionRectangles_0" #[])
    pure this

initialize JR.registerClass {
    name := "ConsolidateMotionRectangles",
    javaName := "org.allbinary.media.image.comparison.motion.ConsolidateMotionRectangles",
    super := "MotionRectangles",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("NAME", (JV.str "consolidatedMotionRectangles_"))],
    methods := #[
        ("consolidateMotionRectangles_0", #[], false, m_consolidateMotionRectangles_0), 
        ("remove_1", #["BasicArrayList"], false, m_remove_1), 
        ("jinit_1", #["MotionRectangles"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ConsolidateMotionRectangles


