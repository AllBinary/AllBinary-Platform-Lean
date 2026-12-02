-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageCompleteUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "ISREADY" (JV.str "isReady")
    JR.setField this "COMPLETE" (JV.str "Image loading complete for: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageCompleteUtil" "instance" (<- JR.new "ImageCompleteUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageCompleteUtil" "instance")


def m_waitForImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    pure JV.null


def m_isReady_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_timeDelayHelper : JV := (JR.arg jargs 2)
    let mut l_playnImage : JV := l_image
    let mut l_playnCoreImage : JV := (<- JR.call l_playnImage "getImage_0" #[])
    if JR.truth (<- JR.cor (JR.not (<- JR.call l_playnCoreImage "isReady_0" #[])) (do pure (<- JR.le (<- JR.add (<- JR.call l_playnCoreImage "width_0" #[]) (<- JR.call l_playnCoreImage "height_0" #[])) (JV.int 0)))) then
        let _ := (<- JR.call this "handleTimeout_1" #[l_name])
        return (JV.bool false)
    if JR.truth (JR.not (<- JR.call l_image "isReady_0" #[])) then
        let _ := (<- JR.call l_image "init_1" #[(<- JR.call l_image "getImage_0" #[])])
        if JR.truth (JR.not (<- JR.call l_image "isReady_0" #[])) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Waiting for Not Ready Image: ") (<- JR.call l_image "getName_0" #[])), this, (<- JR.getField this "ISREADY")])
            pure ()
        pure ()
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.getField this "COMPLETE") (<- JR.call l_image "getName_0" #[])), this, (<- JR.getField l_commonStrings "SUCCESS")])
    return (JV.bool true)


def m_handleTimeout_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    pure JV.null


def m_waitForAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageCompleteUtil",
    javaName := "org.allbinary.media.image.ImageCompleteUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ISREADY", JV.null), ("COMPLETE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("waitForImage_2", #["Image", "String"], false, m_waitForImage_2), 
        ("isReady_3", #["Image", "String", "TimeDelayHelper"], false, m_isReady_3), 
        ("handleTimeout_1", #["String"], false, m_handleTimeout_1), 
        ("waitForAll_0", #[], false, m_waitForAll_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageCompleteUtil


