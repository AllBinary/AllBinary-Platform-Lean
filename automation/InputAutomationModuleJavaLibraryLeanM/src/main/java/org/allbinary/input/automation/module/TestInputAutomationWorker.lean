-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TestInputAutomationWorker

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "captureWorker" (<- JR.new "ScreenCaptureImagesWorker" #[])
    JR.setField this "changedPixelsImageComparisonResultsWorker" (<- JR.new "SaveImageComparisonWorker" #[])
    JR.setField this "saveMotionRectanglesAsImagesWorker" (<- JR.new "SaveMotionRectanglesResultsWorker" #[])
    JR.setField this "moveMouseToFirstMotionRectanglesResultsWorker" (<- JR.new "TestInputForMotionRectanglesResultsWorker" #[])
    let _ := (<- JR.call (<- JR.getField this "motionRectanglesWorker") "addListenerInterface_1" #[(<- JR.getField this "saveMotionRectanglesAsImagesWorker")])
    let _ := (<- JR.call (<- JR.getField this "motionRectanglesWorker") "addListenerInterface_1" #[(<- JR.getField this "moveMouseToFirstMotionRectanglesResultsWorker")])
    let _ := (<- JR.call (<- JR.getField this "imageComparisonWorker") "addListenerInterface_1" #[(<- JR.getField this "changedPixelsImageComparisonResultsWorker")])
    let _ := (<- JR.call (<- JR.getField this "imageComparisonWorker") "addListenerInterface_1" #[(<- JR.getField this "motionRectanglesWorker")])
    let _ := (<- JR.call (<- JR.getField this "captureWorker") "addListenerInterface_1" #[(<- JR.getField this "imageComparisonWorker")])
    pure this

initialize JR.registerClass {
    name := "TestInputAutomationWorker",
    javaName := "org.allbinary.input.automation.module.TestInputAutomationWorker",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("captureWorker", JV.null), ("imageComparisonWorker", JV.null), ("motionRectanglesWorker", JV.null), ("changedPixelsImageComparisonResultsWorker", JV.null), ("saveMotionRectanglesAsImagesWorker", JV.null), ("moveMouseToFirstMotionRectanglesResultsWorker", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TestInputAutomationWorker


