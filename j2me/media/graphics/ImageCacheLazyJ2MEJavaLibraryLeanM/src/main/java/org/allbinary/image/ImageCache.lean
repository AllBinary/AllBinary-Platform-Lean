-- Generated Code Do Not Modify
-- package org.allbinary.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageCache

def jfields (this : JV) : JM JV := do
    JR.setField this "tsUtil" (<- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "concurrentImageLoadingProcessor" (<- JR.new "ConcurrentImageLoadingProcessor" #[this])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "resourceUtil" (<- JR.callStatic "ResourceUtil" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (<- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdResources" (<- JR.callStatic "GDResources" "getInstance_0" #[])
    JR.setField this "loadNowList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "loadSoonList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "loadList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "loadAfterList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "lock" (<- JR.new "SynchObject" #[])
    JR.setField this "firstTime" (JV.bool true)
    JR.setField this "totalLoaded" (JR.asI (JV.int 0))
    JR.setField this "progressEnded" (JV.bool false)
    JR.setField this "hasAnyLazyAnimationFactories" (JV.bool false)
    JR.setField this "processor" (<- JR.newWith "ImageCache_FirstProcessor" this #[] #[])
    JR.setField this "endProcessor" (<- JR.callStatic "Processor" "getInstance_0" #[])
    JR.setField this "LOAD_IMAGE_FOR_ANIMATION" (JV.str "Load Image Animation")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageCache" "NULL_IMAGE_CACHE" (<- JR.new "ImageCache" #[])
    pure JV.null


def m_firstProcess_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_isHTML : JV := (<- JR.callStatic "J2MEUtil" "isHTML_0" #[])
    if JR.truth l_isHTML then
        JR.setField this "processor" (<- JR.callStatic "Processor" "getInstance_0" #[])
        JR.setField this "endProcessor" (<- JR.newWith "ImageCache_HTMLEndProcessor" this #[] #[])
        pure ()
    else
        JR.setField this "processor" (<- JR.newWith "ImageCache_NotHTMLProcessor" this #[] #[])
        JR.setField this "endProcessor" (<- JR.newWith "ImageCache_NotHTMLEndProcessor" this #[] #[])
        try
            let _ := (<- JR.call this "runTask_0" #[])
            pure ()
        catch jex0 =>
            if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
                let mut l_e : JV := jex0
                let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "END_METHOD_NAME")])
                pure ()
            else
                throw jex0
        pure ()
    pure JV.null


def m_addListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_renderer : JV := (JR.arg jargs 0)
    pure JV.null


def m_waitForLoadNow_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "firstTime") then
        let mut l_abToGBUtil : JV := (<- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_abCanvas : JV := (<- JR.getField l_abToGBUtil "abCanvas")
        repeat
            if !(JR.truth (<- JR.cand (<- JR.cand (<- JR.call (<- JR.getField this "loadNowList") "isEmpty_0" #[]) (do pure ((<- JR.cor (JR.not (<- JR.call l_abCanvas "isInitialized_0" #[])) (do pure ((<- JR.cand (<- JR.call l_abCanvas "isInitialized_0" #[]) (do pure (<- JR.getField this "hasAnyLazyAnimationFactories"))))))))) (do pure (JR.not (<- JR.getField this "progressEnded"))))) then break
            let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 120)])
            pure ()
        JR.setField this "firstTime" (JV.bool false)
        pure ()
    pure JV.null


def m_loadImageForAnimation_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lazyImageRotationAnimation : JV := JV.null
    if true then
        if JR.truth (<- JR.call (<- JR.getField this "loadNowList") "isEmpty_0" #[]) then
            let _ := (<- JR.call (<- JR.getField this "endProcessor") "process_0" #[])
            if JR.truth (<- JR.call (<- JR.getField this "loadSoonList") "isEmpty_0" #[]) then
                if JR.truth (<- JR.call (<- JR.getField this "loadAfterList") "isEmpty_0" #[]) then
                    if JR.truth (<- JR.getField this "firstTime") then
                        pure ()
                    else
                        if JR.truth (<- JR.getField (<- JR.getField this "gameGlobalsFactory") "newCanvas") then
                            pure ()
                        else
                            let _ := (<- JR.call this "loadNextImage_0" #[])
                            pure ()
                    return JV.null
                else
                    l_lazyImageRotationAnimation := (<- JR.call (<- JR.getField this "loadAfterList") "get_1" #[(JV.int 0)])
                    if JR.truth (<- JR.call this "loadImageForLazyAnimation_1" #[l_lazyImageRotationAnimation]) then
                        let _ := (<- JR.call (<- JR.getField this "loadAfterList") "remove_1" #[l_lazyImageRotationAnimation])
                        pure ()
                    pure ()
                pure ()
            else
                l_lazyImageRotationAnimation := (<- JR.call (<- JR.getField this "loadSoonList") "get_1" #[(JV.int 0)])
                if JR.truth (<- JR.call this "loadImageForLazyAnimation_1" #[l_lazyImageRotationAnimation]) then
                    let _ := (<- JR.call (<- JR.getField this "loadSoonList") "remove_1" #[l_lazyImageRotationAnimation])
                    pure ()
                pure ()
            return JV.null
        l_lazyImageRotationAnimation := (<- JR.call (<- JR.getField this "loadNowList") "get_1" #[(JV.int 0)])
        pure ()
    if JR.truth (<- JR.call this "loadImageForLazyAnimation_1" #[l_lazyImageRotationAnimation]) then
        if true then
            let _ := (<- JR.call (<- JR.getField this "loadNowList") "remove_1" #[l_lazyImageRotationAnimation])
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField l_lazyImageRotationAnimation "layoutIndex") (JV.int 0)) then
            let mut l_list : JV := (<- JR.call this "getAssociated_1" #[l_lazyImageRotationAnimation])
            if true then
                let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
                if JR.truth (<- JR.gt l_size (JV.int 0)) then
                    let _ := (<- JR.call (<- JR.getField this "loadSoonList") "addAllList_1" #[l_list])
                    pure ()
                pure ()
            pure ()
        let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
        let mut l_isHTML : JV := (<- JR.callStatic "J2MEUtil" "isHTML_0" #[])
        if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "loadNowList") "isEmpty_0" #[]) (do pure ((<- JR.cor (JR.not l_isHTML) (do pure (<- JR.getField this "firstTime")))))) then
            let _ := (<- JR.call l_progressCanvas "endFromInitialLazyLoadingComplete_0" #[])
            pure ()
        else
            if JR.truth (<- JR.eq (<- JR.rem (<- JR.getField this "totalLoaded") (JV.int 10)) (JV.int 0)) then
                let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[(JV.int 1), (<- JR.getField this "LOAD_IMAGE_FOR_ANIMATION")])
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_loadImages_0 (this : JV) (jargs : Array JV) : JM JV := do
    repeat
        if !(JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField this "loadList") "isEmpty_0" #[])) (do pure (JR.not (<- JR.call (<- JR.getField this "loadNowList") "isEmpty_0" #[]))))) then break
        let _ := (<- JR.call this "loadImageForAnimations_0" #[])
        let _ := (<- JR.call this "loadNextImage_0" #[])
        pure ()
    pure JV.null


def m_loadImageForAnimations_0 (this : JV) (jargs : Array JV) : JM JV := do
    repeat
        if !(JR.truth (JR.not (<- JR.call (<- JR.getField this "loadNowList") "isEmpty_0" #[]))) then break
        let _ := (<- JR.call this "loadImageForAnimation_0" #[])
        pure ()
    pure JV.null


def m_loadRemainingAnimations_0 (this : JV) (jargs : Array JV) : JM JV := do
    repeat
        if !(JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField this "loadAfterList") "isEmpty_0" #[])) (do pure (JR.not (<- JR.call (<- JR.getField this "loadNowList") "isEmpty_0" #[]))))) then break
        repeat
            if !(JR.truth (JR.not (<- JR.call (<- JR.getField this "loadNowList") "isEmpty_0" #[]))) then break
            let _ := (<- JR.call this "loadImageForAnimation_0" #[])
            pure ()
        let mut l_lazyImageRotationAnimation : JV := JV.null
        if true then
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "loadAfterList") "isEmpty_0" #[])) then
                l_lazyImageRotationAnimation := (<- JR.call (<- JR.getField this "loadAfterList") "removeAt_1" #[(JV.int 0)])
                pure ()
            pure ()
        if JR.truth (<- JR.ne l_lazyImageRotationAnimation JV.null) then
            let _ := (<- JR.call this "loadImageForLazyAnimation_1" #[l_lazyImageRotationAnimation])
            pure ()
        pure ()
    pure JV.null


def m_loadImageForLazyAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lazyImageRotationAnimation : JV := (JR.arg jargs 0)
    let mut l_image : JV := (<- JR.call (<- JR.getField l_lazyImageRotationAnimation "animationInterfaceFactoryInterface") "getImage_0" #[])
    if JR.truth (<- JR.call this "loadImage_1" #[l_image]) then
        let _ := (<- JR.call l_lazyImageRotationAnimation "setRealAnimation_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def m_loadNextImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := JV.null
    if true then
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "loadList") "size_0" #[]) (JV.int 0)) then
            return JV.null
        l_image := (<- JR.call (<- JR.getField this "loadList") "removeAt_1" #[(JV.int 0)])
        pure ()
    let _ := (<- JR.call this "loadImage_1" #[l_image])
    pure JV.null


def m_loadImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_image "isReady_0" #[]) then
        return (JV.bool true)
    else
        if JR.truth (<- JR.ne (<- JR.call l_image "getImage_0" #[]) JV.null) then
            if JR.truth (<- JR.call l_image "setReady_0" #[]) then
                if JR.truth (<- JR.call l_image "isReady_0" #[]) then
                    JR.setField this "totalLoaded" (JR.inc (<- JR.getField this "totalLoaded"))
                    return (JV.bool true)
                pure ()
            pure ()
        else
            let mut l_key : JV := (<- JR.call l_image "getName_0" #[])
            let mut l_image2 : JV := (<- JR.call this "creatImage_1" #[l_key])
            if JR.truth (<- JR.call l_image2 "isReady_0" #[]) then
                let _ := (<- JR.call this "init_2" #[l_image, l_image2])
                return (JV.bool true)
            else
                let _ := (<- JR.call l_image "setImage_1" #[(<- JR.call l_image2 "getImage_0" #[])])
                pure ()
            pure ()
        pure ()
    return (JV.bool false)


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_image2 : JV := (JR.arg jargs 1)
    let _ := (<- JR.call l_image "init_1" #[(<- JR.call l_image2 "getImage_0" #[])])
    pure JV.null


def m_creatImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_inputStream : JV := (<- JR.call (<- JR.getField this "resourceUtil") "getResourceAsStream_1" #[l_key])
    let mut l_image : JV := (<- JR.call (<- JR.callStatic "ImageFactory" "getInstance_0" #[]) "createImageFromInputStream_1" #[l_inputStream])
    let _ := (<- JR.call l_image "setName_1" #[l_key])
    return l_image


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_caller : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_foundIndex : JV := (JR.asI (<- JR.callInherited this "ImageCache" "getIndexWH_2" #[l_width, l_height]))
    let mut l_image : JV := (<- JR.callInherited this "ImageCache" "getFromAvailable_3" #[l_foundIndex, l_width, l_height])
    if JR.truth (<- JR.eq l_image (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
        JR.setInherited this "ImageCache" "volume" (JR.castLike (<- JR.getInherited this "ImageCache" "volume") (<- JR.add (<- JR.getInherited this "ImageCache" "volume") (<- JR.mul l_width l_height)))
        if JR.truth (<- JR.gt (<- JR.getInherited this "ImageCache" "volume") (JV.int 32000)) then
            let _ := (<- JR.call (<- JR.getField this "tsUtil") "gc_0" #[])
            JR.setInherited this "ImageCache" "volume" (JV.int 0)
            pure ()
        l_image := (<- JR.callInherited this "ImageCache" "createImage_3" #[l_caller, l_width, l_height])
        if JR.truth (<- JR.gt (<- JR.getInherited this "ImageCache" "nextIndex") (<- JR.sub (<- JR.alen (<- JR.getInherited this "ImageCache" "widths")) (JV.int 1))) then
            if JR.truth (<- JR.eq l_foundIndex (JV.int (-1))) then
                l_foundIndex := (JR.asI (<- JR.getInherited this "ImageCache" "nextIndex"))
                JR.aset (<- JR.getInherited this "ImageCache" "widths") (<- JR.getInherited this "ImageCache" "nextIndex") l_width
                JR.aset (<- JR.getInherited this "ImageCache" "heights") (<- JR.getInherited this "ImageCache" "nextIndex") l_height
                JR.setInherited this "ImageCache" "nextIndex" (JR.inc (<- JR.getInherited this "ImageCache" "nextIndex"))
                pure ()
            let _ := (<- JR.call (<- JR.aget (<- JR.getInherited this "ImageCache" "listOfList") l_foundIndex) "add_1" #[l_image])
            pure ()
        pure ()
    return l_image


def m_getWithKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_image : JV := (<- JR.callInherited this "ImageCache" "getImage_1" #[l_key])
    if JR.truth (<- JR.eq l_image (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
        let mut l_inputStream : JV := JV.null
        try
            l_image := (<- JR.call this "createImageFromInputStream_2" #[l_key, l_inputStream])
            pure ()
        catch jex1 =>
            if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                let mut l_e : JV := jex1
                let _ := (<- JR.call (<- JR.getInherited this "ImageCache" "logUtil") "put_4" #[(JV.str "Exception: Trying Again After GC"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET"), l_e])
                let _ := (<- JR.call (<- JR.getInherited this "ImageCache" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "InputStream: ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_inputStream])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET")])
                let _ := (<- JR.call (<- JR.getField this "tsUtil") "gc_0" #[])
                let _ := (<- JR.call (<- JR.getField this "tsUtil") "gc_0" #[])
                let _ := (<- JR.call (<- JR.getInherited this "ImageCache" "logUtil") "putF_3" #[(<- JR.callStatic "Memory" "getInfo_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET")])
                let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 100)])
                l_image := (<- JR.call this "createImageFromInputStream_2" #[l_key, l_inputStream])
                pure ()
            else
                throw jex1
        let _ := (<- JR.call (<- JR.getInherited this "ImageCache" "hashtable") "put_2" #[l_key, l_image])
        pure ()
    return l_image


def m_getIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_gdResources : JV := (<- JR.callStatic "GDResources" "getInstance_0" #[])
    let mut l_resourceStringArray : JV := (<- JR.getField l_gdResources "resourceStringArray")
    let mut l_size : JV := (JR.asI (<- JR.alen l_resourceStringArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (<- JR.eq (<- JR.aget l_resourceStringArray l_index) l_key) then
                return (JR.asI l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getInherited this "ImageCache" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "unable to find key: ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_key])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
    throw (<- JR.new "RuntimeException" #[])


def m_createImageFromInputStream_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_inputStream : JV := (JR.arg jargs 1)
    let mut l_gdLazyResources : JV := (<- JR.callStatic "GDLazyResources" "getInstance_0" #[])
    let mut l_resourceStringArray : JV := (<- JR.getField l_gdLazyResources "requiredResourcesBeforeLoadingArray")
    let mut l_size : JV := (JR.asI (<- JR.alen l_resourceStringArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (<- JR.eq l_key (<- JR.aget l_resourceStringArray l_index)) then
                return (<- JR.call this "creatImage_1" #[l_key])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "runTask_0" #[])
    let mut l_index : JV := (JR.asI (<- JR.call this "getIndex_1" #[l_key]))
    let mut l_width : JV := (JR.asI (<- JR.aget (<- JR.getField l_gdLazyResources "imageResourceWidthArray") l_index))
    let mut l_height : JV := (JR.asI (<- JR.aget (<- JR.getField l_gdLazyResources "imageResourceHeightArray") l_index))
    let mut l_image : JV := (<- JR.call this "createImageLater_3" #[l_key, l_width, l_height])
    if true then
        let _ := (<- JR.call (<- JR.getField this "loadList") "add_1" #[l_image])
        pure ()
    return l_image


def m_createImageLater_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    return (<- JR.callStatic "J_javax_microedition_lcdui_Image" "createImageLater_3" #[l_key, l_width, l_height])


def m_getAssociated_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lazyImageRotationAnimation : JV := (JR.arg jargs 0)
    let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
    if true then
        let mut l_lazyImageRotationAnimation2 : JV := JV.null
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "loadAfterList") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_lazyImageRotationAnimation2 := (<- JR.call (<- JR.getField this "loadAfterList") "get_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.getField l_lazyImageRotationAnimation2 "instanceId") (<- JR.getField l_lazyImageRotationAnimation "instanceId")) then
                    let _ := (<- JR.call l_list "add_1" #[l_lazyImageRotationAnimation2])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_size2 : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size2)) then break
                let _ := (<- JR.call (<- JR.getField this "loadAfterList") "remove_1" #[(<- JR.call l_list "get_1" #[l_index])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_list


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lazyImageRotationAnimation : JV := (JR.arg jargs 0)
    if true then
        let _ := (<- JR.call (<- JR.getField this "loadAfterList") "add_1" #[l_lazyImageRotationAnimation])
        pure ()
    pure JV.null


def m_insertFirst_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lazyImageRotationAnimation : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "loadNowList") "contains_1" #[l_lazyImageRotationAnimation]) then
        pure ()
    else
        if true then
            let _ := (<- JR.call (<- JR.getField this "loadNowList") "add_1" #[l_lazyImageRotationAnimation])
            let _ := (<- JR.call (<- JR.getField this "loadAfterList") "remove_1" #[l_lazyImageRotationAnimation])
            pure ()
        pure ()
    let _ := (<- JR.call this "runTask_0" #[])
    pure JV.null


def m_progressEnded_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "progressEnded" (JV.bool true)
    pure JV.null


def m_runTask_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "processor") "process_0" #[])
    pure JV.null


def m_initProgress_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "firstTime") then
        JR.setField this "firstTime" (JV.bool false)
        pure ()
    pure JV.null


def m_isLazy_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ImageCacheBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageCache",
    javaName := "org.allbinary.image.ImageCache",
    super := "ImageCacheBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("tsUtil", JV.null), ("concurrentImageLoadingProcessor", JV.null), ("commonStrings", JV.null), ("commonSeps", JV.null), ("resourceUtil", JV.null), ("gameGlobalsFactory", JV.null), ("gdResources", JV.null), ("loadNowList", JV.null), ("loadSoonList", JV.null), ("loadList", JV.null), ("loadAfterList", JV.null), ("lock", JV.null), ("firstTime", (JV.bool false)), ("totalLoaded", (JV.int 0)), ("progressEnded", (JV.bool false)), ("hasAnyLazyAnimationFactories", (JV.bool false)), ("processor", JV.null), ("endProcessor", JV.null), ("LOAD_IMAGE_FOR_ANIMATION", JV.null)],
    statics := #[("NULL_IMAGE_CACHE", JV.null)],
    methods := #[
        ("firstProcess_0", #[], false, m_firstProcess_0), 
        ("addListener_1", #["Any"], false, m_addListener_1), 
        ("waitForLoadNow_0", #[], false, m_waitForLoadNow_0), 
        ("loadImageForAnimation_0", #[], false, m_loadImageForAnimation_0), 
        ("loadImages_0", #[], false, m_loadImages_0), 
        ("loadImageForAnimations_0", #[], false, m_loadImageForAnimations_0), 
        ("loadRemainingAnimations_0", #[], false, m_loadRemainingAnimations_0), 
        ("loadImageForLazyAnimation_1", #["LazyImageRotationAnimation"], false, m_loadImageForLazyAnimation_1), 
        ("loadNextImage_0", #[], false, m_loadNextImage_0), 
        ("loadImage_1", #["J_javax_microedition_lcdui_Image"], false, m_loadImage_1), 
        ("init_2", #["J_javax_microedition_lcdui_Image", "J_javax_microedition_lcdui_Image"], false, m_init_2), 
        ("creatImage_1", #["String"], false, m_creatImage_1), 
        ("get_3", #["String", "int", "int"], false, m_get_3), 
        ("getWithKey_1", #["Any"], false, m_getWithKey_1), 
        ("getIndex_1", #["Any"], false, m_getIndex_1), 
        ("createImageFromInputStream_2", #["Any", "InputStream"], false, m_createImageFromInputStream_2), 
        ("createImageLater_3", #["String", "int", "int"], false, m_createImageLater_3), 
        ("getAssociated_1", #["LazyImageRotationAnimation"], false, m_getAssociated_1), 
        ("add_1", #["LazyImageRotationAnimation"], false, m_add_1), 
        ("insertFirst_1", #["LazyImageRotationAnimation"], false, m_insertFirst_1), 
        ("progressEnded_0", #[], false, m_progressEnded_0), 
        ("runTask_0", #[], false, m_runTask_0), 
        ("initProgress_0", #[], false, m_initProgress_0), 
        ("isLazy_0", #[], false, m_isLazy_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageCache


namespace jclass_ImageCache_NotHTMLProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "concurrentImageLoadingProcessor") "runTask_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Processor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageCache_NotHTMLProcessor",
    javaName := "org.allbinary.image.ImageCache$NotHTMLProcessor",
    super := "Processor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageCache_NotHTMLProcessor


namespace jclass_ImageCache_NotHTMLEndProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
    let _ := (<- JR.call l_progressCanvas "endIfPaintedSinceStart_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Processor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageCache_NotHTMLEndProcessor",
    javaName := "org.allbinary.image.ImageCache$NotHTMLEndProcessor",
    super := "Processor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageCache_NotHTMLEndProcessor


namespace jclass_ImageCache_HTMLEndProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (<- JR.getField (<- JR.getField (<- JR.outer this 1) "gdResources") "currentLayoutRequiredTotal"))
    if JR.truth (<- JR.eq l_size (JV.int 0)) then
        let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
        let _ := (<- JR.call l_progressCanvas "endIfPaintedSinceStart_0" #[])
        pure ()
    else
        if JR.truth (<- JR.gt (<- JR.getField (<- JR.outer this 1) "totalLoaded") (<- JR.div l_size (JV.int 12))) then
            let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
            let _ := (<- JR.call l_progressCanvas "endIfPaintedSinceStart_0" #[])
            JR.setField (<- JR.outer this 1) "endProcessor" (<- JR.newWith "ImageCache_NotHTMLEndProcessor" this #[] #[])
            pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Processor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageCache_HTMLEndProcessor",
    javaName := "org.allbinary.image.ImageCache$HTMLEndProcessor",
    super := "Processor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageCache_HTMLEndProcessor


namespace jclass_ImageCache_FirstProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.outer this 1) "firstProcess_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Processor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageCache_FirstProcessor",
    javaName := "org.allbinary.image.ImageCache$FirstProcessor",
    super := "Processor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageCache_FirstProcessor


