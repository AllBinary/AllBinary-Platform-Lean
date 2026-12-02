-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CanvasExpandUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CanvasExpandUtil" "instance" (<- JR.new "CanvasExpandUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "CanvasExpandUtil" "instance")


def m_process_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    let mut l_increaseX : JV := (JR.asI (JR.arg jargs 1))
    let mut l_increaseY : JV := (JR.asI (JR.arg jargs 2))
    let mut l_visitor : JV := (JR.arg jargs 3)
    let mut l_imageUtil : JV := (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    let mut l_bufferedImageArray : JV := (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])
    let mut l_subBufferedImageArray : JV := (<- JR.newArray "L" 1 #[(<- JR.alen l_bufferedImageArray)])
    let mut l_size : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    let mut l_bufferedImage : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_bufferedImage := (<- JR.aget l_bufferedImageArray l_index)
            JR.aset l_subBufferedImageArray l_index (<- JR.call l_imageUtil "createBufferedImage_4" #[l_bufferedImage, (<- JR.add (<- JR.call l_bufferedImage "getWidth_0" #[]) l_increaseX), (<- JR.add (<- JR.call l_bufferedImage "getHeight_0" #[]) l_increaseY), (JV.bool false)])
            let _ := (<- JR.call l_visitor "visit_3" #[(<- JR.aget l_subBufferedImageArray l_index), (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING"), l_index])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CanvasExpandUtil",
    javaName := "org.allbinary.media.image.CanvasExpandUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("stringUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_4", #["ImageProcessorInput", "int", "int", "ImageProcessedVisitor"], false, m_process_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CanvasExpandUtil


