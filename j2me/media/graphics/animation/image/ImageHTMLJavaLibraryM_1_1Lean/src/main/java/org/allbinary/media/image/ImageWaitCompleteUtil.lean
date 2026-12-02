-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageWaitCompleteUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "timeDelayHelper_ImageWaitCompleteUtil" (<- JR.new "TimeDelayHelper" #[(JV.int 18000)])
    JR.setField this "allTimeDelayHelper_ImageWaitCompleteUtil" (<- JR.new "TimeDelayHelper" #[(JV.int 120000)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_waitForImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "timeDelayHelper_ImageWaitCompleteUtil") "setStartTimeTNT_0" #[])
    let _ := (<- JR.call this "waitForATime_3" #[l_image, l_name, (<- JR.getField this "timeDelayHelper_ImageWaitCompleteUtil")])
    pure JV.null


def m_handleTimeout_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "timeDelayHelper_ImageWaitCompleteUtil") "isTimeTNT_0" #[]) then
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") l_name)])
    pure JV.null


def m_waitForATime_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_timeDelayHelper : JV := (JR.arg jargs 2)
    let mut l_playnImage : JV := l_image
    let mut l_playnCoreImage : JV := (<- JR.call l_playnImage "getImage_0" #[])
    repeat
        if !(JR.truth (<- JR.cor (JR.not (<- JR.call l_playnCoreImage "isReady_0" #[])) (do pure (<- JR.le (<- JR.add (<- JR.call l_playnCoreImage "width_0" #[]) (<- JR.call l_playnCoreImage "height_0" #[])) (JV.int 0))))) then break
        if JR.truth (<- JR.call l_timeDelayHelper "isTimeTNT_0" #[]) then
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") l_name)])
        pure ()
    if JR.truth (JR.not (<- JR.call l_image "isReady_0" #[])) then
        let _ := (<- JR.call l_image "init_1" #[(<- JR.call l_image "getImage_0" #[])])
        pure ()
    pure JV.null


def m_waitForAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "allTimeDelayHelper_ImageWaitCompleteUtil") "setStartTimeTNT_0" #[])
    let mut l_hashtable : JV := (<- JR.call (<- JR.callStatic "GameFeatureImageCacheFactory" "getInstance_0" #[]) "getHashtableP_0" #[])
    let mut l_objectArray : JV := (<- JR.call (<- JR.callStatic "HashtableUtil" "getInstance_0" #[]) "getKeysAsArray_1" #[l_hashtable])
    let mut l_size : JV := (JR.asI (<- JR.alen l_objectArray))
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Image Total: ") l_size), this, (JV.str "waitForAll")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call this "waitForATime_3" #[(<- JR.call l_hashtable "get_1" #[(<- JR.aget l_objectArray l_index)]), (<- JR.aget l_objectArray l_index), (<- JR.getField this "allTimeDelayHelper_ImageWaitCompleteUtil")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ImageCompleteUtil" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageWaitCompleteUtil",
    javaName := "org.allbinary.media.image.ImageWaitCompleteUtil",
    super := "ImageCompleteUtil",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("timeDelayHelper_ImageWaitCompleteUtil", JV.null), ("allTimeDelayHelper_ImageWaitCompleteUtil", JV.null)],
    statics := #[],
    methods := #[
        ("waitForImage_2", #["Image", "String"], false, m_waitForImage_2), 
        ("handleTimeout_1", #["String"], false, m_handleTimeout_1), 
        ("waitForATime_3", #["Image", "String", "TimeDelayHelper"], false, m_waitForATime_3), 
        ("waitForAll_0", #[], false, m_waitForAll_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageWaitCompleteUtil


