-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageCompleteUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "timeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 18000)])
    JR.setField this "allTimeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 120000)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageCompleteUtil" "instance" (<- JR.new "ImageCompleteUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageCompleteUtil" "instance")


def m_waitForImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "timeDelayHelper") "setStartTime_0" #[])
    let _ := (<- JR.call this "waitForATime_3" #[l_image, l_name, (<- JR.getField this "timeDelayHelper")])
    pure JV.null


def m_isReady_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_timeDelayHelper : JV := (JR.arg jargs 2)
    let mut l_playnImage : JV := l_image
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.call l_playnImage "getImage_0" #[]) "isReady_0" #[])) (do pure (<- JR.eq (<- JR.add (<- JR.call (<- JR.call l_playnImage "getImage_0" #[]) "width_0" #[]) (<- JR.call (<- JR.call l_playnImage "getImage_0" #[]) "height_0" #[])) (JV.int 0)))) then
        if JR.truth (<- JR.call l_timeDelayHelper "isTime_0" #[]) then
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") l_name)])
        return (JV.bool false)
    return (JV.bool true)


def m_waitForATime_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_timeDelayHelper : JV := (JR.arg jargs 2)
    let mut l_playnImage : JV := l_image
    repeat
        if !(JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.call l_playnImage "getImage_0" #[]) "isReady_0" #[])) (do pure (<- JR.eq (<- JR.add (<- JR.call (<- JR.call l_playnImage "getImage_0" #[]) "width_0" #[]) (<- JR.call (<- JR.call l_playnImage "getImage_0" #[]) "height_0" #[])) (JV.int 0))))) then break
        if JR.truth (<- JR.call l_timeDelayHelper "isTime_0" #[]) then
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") l_name)])
        pure ()
    pure JV.null


def m_waitForAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "allTimeDelayHelper") "setStartTime_0" #[])
    let mut l_hashtable : JV := (<- JR.call (<- JR.callStatic "GameFeatureImageCacheFactory" "getInstance_0" #[]) "getHashtable_0" #[])
    let mut l_objectArray : JV := (<- JR.call (<- JR.callStatic "HashtableUtil" "getInstance_0" #[]) "getKeysAsArray_1" #[l_hashtable])
    let mut l_size : JV := (JR.asI (<- JR.alen l_objectArray))
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Total: ") l_size), this, (JV.str "waitForAll")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call this "waitForATime_3" #[(<- JR.call l_hashtable "get_1" #[(<- JR.aget l_objectArray l_index)]), (<- JR.aget l_objectArray l_index), (<- JR.getField this "allTimeDelayHelper")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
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
    fields := #[("timeDelayHelper", JV.null), ("allTimeDelayHelper", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("waitForImage_2", #["Image", "String"], false, m_waitForImage_2), 
        ("isReady_3", #["Image", "String", "TimeDelayHelper"], false, m_isReady_3), 
        ("waitForATime_3", #["Image", "String", "TimeDelayHelper"], false, m_waitForATime_3), 
        ("waitForAll_0", #[], false, m_waitForAll_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageCompleteUtil


