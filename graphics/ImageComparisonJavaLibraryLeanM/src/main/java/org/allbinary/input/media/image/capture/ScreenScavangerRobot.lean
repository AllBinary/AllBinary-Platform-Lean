-- Generated Code Do Not Modify
-- package org.allbinary.input.media.image.capture
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ScreenScavangerRobot

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getScreenAsBufferedImages_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getScreenAsBufferedImages")])
    let mut l_dimScreenSize : JV := (<- JR.call (<- JR.callStatic "Toolkit" "getDefaultToolkit_0" #[]) "getScreenSize_0" #[])
    let mut l_rectScreenSize : JV := (<- JR.new "Rectangle" #[l_dimScreenSize])
    let mut l_robotHashtable : JV := (<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "get_0" #[])
    let mut l_bufferedImageArray : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
    let mut l_index : JV := (JR.asI (JV.int 0))
    let mut l_inputRobotInterface : JV := (<- JR.call l_robotHashtable "get_1" #[(JV.str "Java Robot")])
    JR.aset l_bufferedImageArray l_index (<- JR.call l_inputRobotInterface "createScreenCapture_1" #[l_rectScreenSize])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Finish"), this, (JV.str "getScreenAsBufferedImages")])
    return l_bufferedImageArray


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ScreenScavangerRobot",
    javaName := "org.allbinary.input.media.image.capture.ScreenScavangerRobot",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[],
    methods := #[
        ("getScreenAsBufferedImages_0", #[], false, m_getScreenAsBufferedImages_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ScreenScavangerRobot


