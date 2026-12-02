-- Generated Code Do Not Modify
-- package org.allbinary.graphics.canvas.transition.progress
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidBasicTitleProgressBar

def jfields (this : JV) : JM JV := do
    JR.setField this "showTitleProgressBarRunnable" (<- JR.callStatic "NullRunnable" "getInstance_0" #[])
    JR.setField this "dismissTitleProgressBarRunnable" (<- JR.callStatic "NullRunnable" "getInstance_0" #[])
    JR.setField this "titleProgressDialogPortionSetProgressRunnable" (<- JR.callStatic "NullRunnable" "getInstance_0" #[])
    JR.setField this "titleProgressDialogSetProgressRunnable" (<- JR.callStatic "NullRunnable" "getInstance_0" #[])
    JR.setField this "midletActivity" (<- JR.getStatic "AndroidUtil" "NULL_ACTIVITY")
    JR.setField this "portion" (JR.asI (JV.int 0))
    JR.setField this "IMAGE" (<- JR.newArray "L" 1 #[(JV.int 4)])
    JR.setField this "image" (<- JR.getStatic "NullImage" "NULL_IMAGE")
    JR.setField this "animation" (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.getStatic "AndroidBasicTitleProgressBar" "background") (JV.int 0)) then
            let _ := (<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "addResource_2" #[(<- JR.getStatic "AndroidBasicTitleProgressBar" "RESOURCE"), (<- JR.new "Integer" #[(<- JR.getStatic "AndroidBasicTitleProgressBar" "background")])])
            let _ := (<- JR.callStatic "GameFeatureImageCacheFactory" "init_0" #[])
            JR.setField this "image" (<- JR.call (<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]) "getWithKey_1" #[(<- JR.getStatic "AndroidBasicTitleProgressBar" "RESOURCE")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "INIT"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_initActivity_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.ne (<- JR.getField this "midletActivity") l_activity) then
            JR.setField this "midletActivity" l_activity
            JR.setField this "showTitleProgressBarRunnable" (<- JR.new "ShowTitleProgressBarRunnable" #[(<- JR.getField this "midletActivity"), this])
            JR.setField this "dismissTitleProgressBarRunnable" (<- JR.new "DismissTitleProgressBarRunnable" #[(<- JR.getField this "midletActivity"), this])
            JR.setField this "titleProgressDialogSetProgressRunnable" (<- JR.new "TitleProgressBarSetProgressRunnable" #[(<- JR.getField this "midletActivity"), this])
            JR.setField this "titleProgressDialogPortionSetProgressRunnable" (<- JR.new "TitleProgressBarPortionSetProgressRunnable" #[(<- JR.getField this "midletActivity"), this])
            let _ := (<- JR.call this "loadProgressImages_0" #[])
            pure ()
        let _ := (<- JR.call this "updateCurrent_0" #[])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "INIT"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_updateCurrent_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (JR.not (<- JR.callInherited this "AndroidBasicTitleProgressBar" "isBackground_0" #[])) then
            JR.setField this "animation" (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
            pure ()
        else
            if JR.truth (<- JR.ne (<- JR.getStatic "AndroidBasicTitleProgressBar" "background") (JV.int 0)) then
                let mut l_displayInfo : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
                let mut l_currentImage : JV := JV.null
                if JR.truth (<- JR.call l_displayInfo "isPortrait_0" #[]) then
                    l_currentImage := (<- JR.call this "getImage_1" #[(JV.int 0)])
                    pure ()
                else
                    l_currentImage := (<- JR.call this "getImage_1" #[(JV.int 2)])
                    pure ()
                if JR.truth (<- JR.eq l_currentImage JV.null) then
                    JR.setField this "animation" (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
                    pure ()
                else
                    JR.setField this "animation" (<- JR.new "ImageAnimation" #[l_currentImage, (<- JR.callStatic "AnimationBehavior" "getInstance_0" #[])])
                    pure ()
                pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "UPDATE"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_onDisplayChangeEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_displayChangeEvent : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call this "loadProgressImages_0" #[])
        let _ := (<- JR.call this "updateCurrent_0" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION_LABEL") (<- JR.call (<- JR.callStatic "ExceptionUtil" "getInstance_0" #[]) "getStackTrace_1" #[l_e])), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "canvasStrings") "ON_DISPLAY_CHANGE_EVENT")])
            JR.setField this "animation" (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
            pure ()
        else
            throw jex3
    pure JV.null


def m_loadProgressImages_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_displayInfo : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
        let mut l_lastWidth : JV := (JR.asI (<- JR.call l_displayInfo "getLastWidth_0" #[]))
        let mut l_lastHeight : JV := (JR.asI (<- JR.call l_displayInfo "getLastHeight_0" #[]))
        if JR.truth (<- JR.call l_displayInfo "isPortraitWH_2" #[l_lastWidth, l_lastHeight]) then
            let _ := (<- JR.call this "setImages_3" #[(JV.int 0), l_lastWidth, l_lastHeight])
            pure ()
        else
            let _ := (<- JR.call this "setImages_3" #[(JV.int 2), l_lastWidth, l_lastHeight])
            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["IllegalArgumentException"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "putF_3" #[(<- JR.concat (JV.str "IllegalArgumentException ") (<- JR.call (<- JR.callStatic "ExceptionUtil" "getInstance_0" #[]) "getStackTrace_1" #[l_e])), this, (JV.str "loadProgressImages")])
            JR.setField this "animation" (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
            pure ()
        else if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION_LABEL") (<- JR.call (<- JR.callStatic "ExceptionUtil" "getInstance_0" #[]) "getStackTrace_1" #[l_e])), this, (JV.str "loadProgressImages")])
            JR.setField this "animation" (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
            pure ()
        else
            throw jex4
    pure JV.null


def m_isInitialized_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "midletActivity") (<- JR.getStatic "AndroidUtil" "NULL_ACTIVITY")) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "START_METHOD_NAME")])
        let _ := (<- JR.callSuper "ProgressCanvas" this "start_0" #[])
        let _ := (<- JR.call (<- JR.getField this "midletActivity") "runOnUiThread_1" #[(<- JR.getField this "showTitleProgressBarRunnable")])
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "START_METHOD_NAME"), l_e])
            pure ()
        else
            throw jex5
    pure JV.null


def m_end_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "END_METHOD_NAME")])
        let _ := (<- JR.call (<- JR.getField this "midletActivity") "runOnUiThread_1" #[(<- JR.getField this "dismissTitleProgressBarRunnable")])
        let _ := (<- JR.callSuper "ProgressCanvas" this "end_0" #[])
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "END_METHOD_NAME"), l_e])
            pure ()
        else
            throw jex6
    pure JV.null


def m_addEarlyPortion_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_text : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    try
        JR.setField this "portion" (JR.asI l_value)
        let _ := (<- JR.callSuper "ProgressCanvas" this "addEarlyPortion_3" #[l_value, l_text, l_index])
        if JR.truth (<- JR.ne (<- JR.getField this "midletActivity") (<- JR.getStatic "AndroidUtil" "NULL_ACTIVITY")) then
            let _ := (<- JR.call (<- JR.getField this "midletActivity") "runOnUiThread_1" #[(<- JR.getField this "titleProgressDialogPortionSetProgressRunnable")])
            pure ()
        pure ()
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getInherited this "AndroidBasicTitleProgressBar" "ADD_PORTION"), l_e])
            pure ()
        else
            throw jex7
    pure JV.null


def m_addPortion_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_text : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    try
        JR.setField this "portion" (JR.asI l_value)
        let _ := (<- JR.callSuper "ProgressCanvas" this "addPortion_3" #[l_value, l_text, l_index])
        let _ := (<- JR.call (<- JR.getField this "midletActivity") "runOnUiThread_1" #[(<- JR.getField this "titleProgressDialogPortionSetProgressRunnable")])
        pure ()
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getInherited this "AndroidBasicTitleProgressBar" "ADD_PORTION"), l_e])
            pure ()
        else
            throw jex8
    pure JV.null


def m_addNormalPortion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_text : JV := (JR.arg jargs 1)
    try
        JR.setField this "portion" (JR.asI l_value)
        let _ := (<- JR.callSuper "ProgressCanvas" this "addNormalPortion_2" #[l_value, l_text])
        let _ := (<- JR.call (<- JR.getField this "midletActivity") "runOnUiThread_1" #[(<- JR.getField this "titleProgressDialogPortionSetProgressRunnable")])
        pure ()
    catch jex9 =>
        if (<- JR.isInstanceOfAny jex9 #["Exception"]) then
            let mut l_e : JV := jex9
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getInherited this "AndroidBasicTitleProgressBar" "ADD_PORTION"), l_e])
            pure ()
        else
            throw jex9
    pure JV.null


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    try
        let _ := (<- JR.callSuper "ProgressCanvas" this "setValue_1" #[l_value])
        let _ := (<- JR.call (<- JR.getField this "midletActivity") "runOnUiThread_1" #[(<- JR.getField this "titleProgressDialogSetProgressRunnable")])
        pure ()
    catch jex10 =>
        if (<- JR.isInstanceOfAny jex10 #["Exception"]) then
            let mut l_e : JV := jex10
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (JV.str "setValue"), l_e])
            pure ()
        else
            throw jex10
    pure JV.null


def m_waitUntilDisplayed_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_setImages_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_lastWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_lastHeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_image : JV := (<- JR.getField this "image")
    if JR.truth (<- JR.ne l_image (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
        if JR.truth (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "MainFeatureFactory" "getInstance_0" #[]) "FULL_SCREEN")]) then
            if JR.truth (<- JR.eq (<- JR.aget (<- JR.getField this "IMAGE") l_index) (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
                JR.aset (<- JR.getField this "IMAGE") l_index (<- JR.call (<- JR.callStatic "ImageScaleUtil" "getInstance_0" #[]) "createImage2_7" #[(<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]), l_image, (JR.toF l_lastWidth), (JR.toF (<- JR.call l_image "getWidth_0" #[])), (<- JR.sub (JR.toF l_lastHeight) (JV.float 20.0)), (JR.toF (<- JR.call l_image "getHeight_0" #[])), (JV.bool false)])
                pure ()
            pure ()
        else
            let mut l_nextIndex : JV := (JR.asI (<- JR.add l_index (JV.int 1)))
            if JR.truth (<- JR.eq (<- JR.aget (<- JR.getField this "IMAGE") l_nextIndex) (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
                JR.aset (<- JR.getField this "IMAGE") l_nextIndex (<- JR.call (<- JR.callStatic "ImageScaleUtil" "getInstance_0" #[]) "createImage2_7" #[(<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]), l_image, (JR.toF l_lastWidth), (JR.toF (<- JR.call l_image "getWidth_0" #[])), (<- JR.sub (JR.toF l_lastHeight) (JV.float 28.0)), (JR.toF (<- JR.call l_image "getHeight_0" #[])), (JV.bool false)])
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_initOpenGL_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "INIT")])
    JR.setField this "image" (<- JR.call (<- JR.callStatic "GameFeatureImageCacheFactory" "getInstance_0" #[]) "getWithKey_1" #[(<- JR.getStatic "AndroidBasicTitleProgressBar" "RESOURCE")])
    let mut l_preResourceImageUtil : JV := (<- JR.callStatic "PreResourceImageUtil" "getInstance_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "IMAGE")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (<- JR.ne (<- JR.aget (<- JR.getField this "IMAGE") l_index) (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
                JR.aset (<- JR.getField this "IMAGE") l_index (<- JR.call l_preResourceImageUtil "encapsulate_1" #[(<- JR.aget (<- JR.getField this "IMAGE") l_index)])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "updateCurrent_0" #[])
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "UPDATE")])
    let _ := (<- JR.call this "initOpenGL_1" #[l_graphics])
    JR.setField this "image" (<- JR.call (<- JR.callStatic "GameFeatureImageCacheFactory" "getInstance_0" #[]) "getWithKey_1" #[(<- JR.getStatic "AndroidBasicTitleProgressBar" "RESOURCE")])
    let mut l_preResourceImageUtil : JV := (<- JR.callStatic "PreResourceImageUtil" "getInstance_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "IMAGE")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (<- JR.ne (<- JR.aget (<- JR.getField this "IMAGE") l_index) (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
                let _ := (<- JR.call l_preResourceImageUtil "update_2" #[l_graphics, (<- JR.aget (<- JR.getField this "IMAGE") l_index)])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_image : JV := (<- JR.getStatic "NullImage" "NULL_IMAGE")
    if JR.truth (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "MainFeatureFactory" "getInstance_0" #[]) "FULL_SCREEN")]) then
        l_image := (<- JR.aget (<- JR.getField this "IMAGE") l_index)
        pure ()
    else
        l_image := (<- JR.aget (<- JR.getField this "IMAGE") (<- JR.add l_index (JV.int 1)))
        pure ()
    return l_image


def m_paint2_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "animation") "paintXY_3" #[l_graphics, (JV.int 0), (JV.int 20)])
        let _ := (<- JR.callSuper "ProgressCanvas" this "paint2_1" #[l_graphics])
        pure ()
    catch jex11 =>
        if (<- JR.isInstanceOfAny jex11 #["Exception"]) then
            let mut l_e : JV := jex11
            let _ := (<- JR.call (<- JR.getInherited this "AndroidBasicTitleProgressBar" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidBasicTitleProgressBar" "canvasStrings") "PAINT"), l_e])
            pure ()
        else
            throw jex11
    pure JV.null


def m_setBackgroundResource_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_background : JV := (JR.asI (JR.arg jargs 0))
    JR.setStatic "AndroidBasicTitleProgressBar" "background" (JR.asI l_background)
    pure JV.null


def m_setBackground_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_background : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "ProgressCanvas" this "setBackground_1" #[l_background])
    let _ := (<- JR.call this "updateCurrent_0" #[])
    pure JV.null


def m_setPortion_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_portion : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "portion" (JR.asI l_portion)
    pure JV.null


def m_getPortion_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "portion"))


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 1)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "ProgressCanvas" this #[l_title, l_backgroundBasicColor, l_foregroundBasicColor]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "DisplayChangeEventHandler" "getInstance_0" #[]) "addListenerInterface_1" #[this])
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "IMAGE")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            JR.aset (<- JR.getField this "IMAGE") l_index (<- JR.getStatic "NullImage" "NULL_IMAGE")
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "AndroidBasicTitleProgressBar",
    javaName := "org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar",
    super := "ProgressCanvas",
    interfaces := #["DisplayChangeEventListener"],
    isInterface := false,
    fields := #[("showTitleProgressBarRunnable", JV.null), ("dismissTitleProgressBarRunnable", JV.null), ("titleProgressDialogPortionSetProgressRunnable", JV.null), ("titleProgressDialogSetProgressRunnable", JV.null), ("midletActivity", JV.null), ("portion", (JV.int 0)), ("IMAGE", JV.null), ("image", JV.null), ("animation", JV.null)],
    statics := #[("RESOURCE", (JV.str "ProgressImage")), ("background", (JV.int 0))],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("initActivity_1", #["Activity"], false, m_initActivity_1), 
        ("updateCurrent_0", #[], false, m_updateCurrent_0), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onDisplayChangeEvent_1", #["DisplayChangeEvent"], false, m_onDisplayChangeEvent_1), 
        ("loadProgressImages_0", #[], false, m_loadProgressImages_0), 
        ("isInitialized_0", #[], false, m_isInitialized_0), 
        ("start_0", #[], false, m_start_0), 
        ("end_0", #[], false, m_end_0), 
        ("addEarlyPortion_3", #["int", "String", "int"], false, m_addEarlyPortion_3), 
        ("addPortion_3", #["int", "String", "int"], false, m_addPortion_3), 
        ("addNormalPortion_2", #["int", "String"], false, m_addNormalPortion_2), 
        ("setValue_1", #["int"], false, m_setValue_1), 
        ("waitUntilDisplayed_0", #[], false, m_waitUntilDisplayed_0), 
        ("setImages_3", #["int", "int", "int"], false, m_setImages_3), 
        ("initOpenGL_1", #["Graphics"], false, m_initOpenGL_1), 
        ("update_1", #["Graphics"], false, m_update_1), 
        ("getImage_1", #["int"], false, m_getImage_1), 
        ("paint2_1", #["Graphics"], false, m_paint2_1), 
        ("setBackgroundResource_1", #["int"], true, m_setBackgroundResource_1), 
        ("setBackground_1", #["boolean"], false, m_setBackground_1), 
        ("setPortion_1", #["int"], false, m_setPortion_1), 
        ("getPortion_0", #[], false, m_getPortion_0), 
        ("jinit_3", #["String", "BasicColor", "BasicColor"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidBasicTitleProgressBar


