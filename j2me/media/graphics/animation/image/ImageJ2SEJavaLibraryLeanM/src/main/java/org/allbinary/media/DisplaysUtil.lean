-- Generated Code Do Not Modify
-- package org.allbinary.media
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DisplaysUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "DisplaysUtil" "instance" (<- JR.new "DisplaysUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "DisplaysUtil" "instance")


def m_getPrimaryScreenSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dimension : JV := (<- JR.call (<- JR.callStatic "Toolkit" "getDefaultToolkit_0" #[]) "getScreenSize_0" #[])
    return (<- JR.new "Rectangle" #[(<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO"), (<- JR.getField l_dimension "width"), (<- JR.getField l_dimension "height")])


def m_getScreenSizesAsRectangleArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphicsEnvironment : JV := (<- JR.callStatic "GraphicsEnvironment" "getLocalGraphicsEnvironment_0" #[])
    let mut l_graphicsDeviceArray : JV := (<- JR.call l_graphicsEnvironment "getScreenDevices_0" #[])
    let mut l_graphicsDevice : JV := JV.null
    let mut l_displayMode : JV := JV.null
    let mut l_rectangle : JV := JV.null
    let mut l_size : JV := (JR.asI (<- JR.alen l_graphicsDeviceArray))
    let mut l_rectangleArray : JV := (<- JR.newArray "L" 1 #[l_size])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_graphicsDevice := (<- JR.aget l_graphicsDeviceArray l_index)
            l_displayMode := (<- JR.call l_graphicsDevice "getDisplayMode_0" #[])
            l_rectangle := (<- JR.new "Rectangle" #[(<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO"), (<- JR.call l_displayMode "getWidth_0" #[]), (<- JR.call l_displayMode "getHeight_0" #[])])
            JR.aset l_rectangleArray l_index l_rectangle
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_rectangleArray


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DisplaysUtil",
    javaName := "org.allbinary.media.DisplaysUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getPrimaryScreenSize_0", #[], false, m_getPrimaryScreenSize_0), 
        ("getScreenSizesAsRectangleArray_0", #[], false, m_getScreenSizesAsRectangleArray_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DisplaysUtil


