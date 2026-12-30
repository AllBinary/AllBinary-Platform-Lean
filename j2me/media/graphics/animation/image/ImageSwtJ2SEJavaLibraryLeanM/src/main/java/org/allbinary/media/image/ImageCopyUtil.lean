-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageCopyUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "gameFeatureFactory" (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[])
    JR.setField this "features" (<- JR.callStatic "Features" "getInstance_0" #[])
    JR.setField this "openGLFeatureFactory" (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    JR.setField this "openGLUtil" (<- JR.callStatic "OpenGLUtil" "getInstance_0" #[])
    JR.setField this "openGLESImageExclusionUtil" (<- JR.callStatic "OpenGLESImageExclusionUtil" "getInstance_0" #[])
    JR.setField this "NO_COPY" (JV.str "SWT should not copy images after initial loading as the alpha is not honored")
    JR.setField this "UNABLE" (JV.str "Unable to scale image without dimensions")
    JR.setField this "INFORMATION" (JV.str "about_")
    JR.setField this "LEADERBOARD" (JV.str "leaderboard")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageCopyUtil" "instance" (<- JR.new "ImageCopyUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageCopyUtil" "instance")


def m_createImageForRotation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "openGLFeatureFactory") "OPENGL")]) then
        let mut l_image : JV := l_originalImage
        l_image := (<- JR.callStatic "SwtOpenGLESImageBridge" "addImage_2" #[(<- JR.getField this "openGLUtil"), l_image])
        return l_image
    else
        return (<- JR.call this "createImage_1" #[l_originalImage])
    pure JV.null


def m_createImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "gameFeatureFactory") "POST_IMAGE_LOADING_MODIFICATION")])) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "NO_COPY"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        return l_originalImage
    let mut l_originalImage2 : JV := l_originalImage
    if JR.truth (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "openGLFeatureFactory") "OPENGL")]) then
        if JR.truth (<- JR.ge (<- JR.call l_originalImage "getType_0" #[]) (<- JR.getStatic "OpenGLESImage" "TYPE")) then
            let mut l_openGLESImage : JV := (<- JR.callStatic "SwtOpenGLESImageBridge" "getOpenGLESImage_1" #[l_originalImage])
            l_originalImage2 := (<- JR.callStatic "SwtOpenGLESImageBridge" "getBitmapImage_1" #[l_openGLESImage])
            pure ()
        pure ()
    let mut l_image : JV := JV.null
    if JR.truth (<- JR.call l_originalImage2 "isMutable_0" #[]) then
        let mut l_originalMutableImage : JV := l_originalImage2
        l_image := (<- JR.new "SwtMutableImage" #[(<- JR.callStatic "SwtDeviceComponent" "createImage_1" #[(<- JR.call (<- JR.getField l_originalMutableImage "image") "getImageData_0" #[])])])
        pure ()
    else
        let mut l_originalImmutableImage : JV := l_originalImage2
        l_image := (<- JR.new "SwtMutableImage" #[(<- JR.callStatic "SwtDeviceComponent" "createImage_1" #[(<- JR.call (<- JR.getField l_originalImmutableImage "image") "getImageData_0" #[])])])
        pure ()
    l_image := (<- JR.callStatic "SwtOpenGLESImageBridge" "addImage_2" #[(<- JR.getField this "openGLUtil"), l_image])
    return l_image


def m_createImageWH_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_mutable : JV := (JR.arg jargs 3)
    let mut l_originalImage2 : JV := l_originalImage
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "gameFeatureFactory") "POST_IMAGE_LOADING_MODIFICATION")])) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "NO_COPY"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        return l_originalImage
    if JR.truth (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "openGLFeatureFactory") "OPENGL")]) then
        if JR.truth (<- JR.callStatic "SwtOpenGLESImageBridge" "isCustomScaling_2" #[(<- JR.getField this "openGLESImageExclusionUtil"), l_originalImage]) then
            return (<- JR.call this "createImage2_4" #[l_originalImage, l_width, l_height, l_mutable])
        if JR.truth (<- JR.ge (<- JR.call l_originalImage "getType_0" #[]) (<- JR.getStatic "OpenGLESImage" "TYPE")) then
            let mut l_openGLESImage : JV := (<- JR.callStatic "SwtOpenGLESImageBridge" "getOpenGLESImage_1" #[l_originalImage])
            l_originalImage2 := (<- JR.callStatic "SwtOpenGLESImageBridge" "getBitmapImage_1" #[l_openGLESImage])
            pure ()
        pure ()
    let mut l_image : JV := JV.null
    if JR.truth (<- JR.cand (<- JR.call l_originalImage2 "isMutable_0" #[]) (do pure l_mutable)) then
        let mut l_originalMutableImage : JV := l_originalImage2
        if JR.truth (<- JR.ne (<- JR.call l_originalMutableImage "getImage_0" #[]) JV.null) then
            let mut l_imageData2 : JV := (<- JR.call (<- JR.getField l_originalMutableImage "image") "getImageData_0" #[])
            let mut l_imageData : JV := (<- JR.call l_imageData2 "scaledTo_2" #[l_width, l_height])
            l_image := (<- JR.new "SwtMutableImage" #[(<- JR.callStatic "SwtDeviceComponent" "createImage_1" #[l_imageData])])
            pure ()
        else
            l_image := (<- JR.new "SwtMutableImage" #[(<- JR.call l_originalMutableImage "getName_0" #[]), (<- JR.new "PostLoadSwtMutableImageProcessor" #[l_originalMutableImage])])
            pure ()
        pure ()
    else
        let mut l_originalImmutableImage : JV := l_originalImage2
        if JR.truth (<- JR.ne (<- JR.call l_originalImmutableImage "getImage_0" #[]) JV.null) then
            let mut l_imageData2 : JV := (<- JR.call (<- JR.getField l_originalImmutableImage "image") "getImageData_0" #[])
            if JR.truth (<- JR.cand (<- JR.gt l_width (JV.int 0)) (do pure (<- JR.gt l_height (JV.int 0)))) then
                let mut l_imageData : JV := (<- JR.call l_imageData2 "scaledTo_2" #[l_width, l_height])
                l_image := (<- JR.new "SwtImmutableImage" #[(<- JR.call l_originalImage "getName_0" #[]), (<- JR.callStatic "SwtDeviceComponent" "createImage_1" #[l_imageData])])
                pure ()
            else
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "UNABLE"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
                l_image := (<- JR.new "SwtImmutableImage" #[(<- JR.call l_originalImmutableImage "getName_0" #[]), (<- JR.new "PostLoadSwtImmutableImageProcessor" #[l_originalImmutableImage])])
                pure ()
            pure ()
        else
            l_image := (<- JR.new "SwtImmutableImage" #[(<- JR.call l_originalImmutableImage "getName_0" #[]), (<- JR.new "PostLoadSwtImmutableImageProcessor" #[l_originalImmutableImage])])
            pure ()
        pure ()
    l_image := (<- JR.callStatic "SwtOpenGLESImageBridge" "addImage_2" #[(<- JR.getField this "openGLUtil"), l_image])
    return l_image


def m_createImage2_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_mutable : JV := (JR.arg jargs 3)
    let mut l_originalImage2 : JV := l_originalImage
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "gameFeatureFactory") "POST_IMAGE_LOADING_MODIFICATION")])) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "NO_COPY"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        return l_originalImage
    let mut l_image : JV := JV.null
    if JR.truth (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "openGLFeatureFactory") "OPENGL")]) then
        let mut l_displayInfoSingleton : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
        if JR.truth (<- JR.ge (<- JR.call l_originalImage "getType_0" #[]) (<- JR.getStatic "OpenGLESImage" "TYPE")) then
            let mut l_openGLESImage : JV := (<- JR.callStatic "SwtOpenGLESImageBridge" "getOpenGLESImage_1" #[l_originalImage])
            let mut l_openGLESImageProperties : JV := (<- JR.getField l_openGLESImage "openGLESImageProperties")
            let mut l_openGLWidth : JV := (JR.asI (<- JR.call (<- JR.getField l_openGLESImage "openGLBitmap") "getWidth_0" #[]))
            let mut l_openGLHeight : JV := (JR.asI (<- JR.call (<- JR.getField l_openGLESImage "openGLBitmap") "getHeight_0" #[]))
            JR.setField l_openGLESImageProperties "scaleX2" (JR.asF ((<- JR.div ((JR.toF l_width)) (JR.toF l_openGLWidth))))
            JR.setField l_openGLESImageProperties "scaleX" (JR.asF (<- JR.getField l_openGLESImageProperties "scaleX2"))
            JR.setField l_openGLESImageProperties "scaleY2" (JR.asF ((<- JR.div ((JR.toF l_height)) (JR.toF l_openGLHeight))))
            JR.setField l_openGLESImageProperties "scaleY" (JR.asF (<- JR.getField l_openGLESImageProperties "scaleY2"))
            JR.setField l_openGLESImageProperties "scaleX" (JR.asF (<- JR.mul (<- JR.getField l_openGLESImageProperties "scaleX") (JV.float 0.75)))
            JR.setField l_openGLESImageProperties "scaleY" (JR.asF (<- JR.mul (<- JR.getField l_openGLESImageProperties "scaleY") (JV.float 0.75)))
            if JR.truth (<- JR.ne (<- JR.rem (<- JR.call l_originalImage "getHeight_0" #[]) (JV.int 2)) (JV.int 0)) then
                JR.setField l_openGLESImageProperties "scaleX2" (JR.castLike (<- JR.getField l_openGLESImageProperties "scaleX2") (<- JR.add (<- JR.getField l_openGLESImageProperties "scaleX2") (<- JR.div (JV.float 1.0) (JR.toF l_openGLWidth))))
                JR.setField l_openGLESImageProperties "scaleY2" (JR.castLike (<- JR.getField l_openGLESImageProperties "scaleY2") (<- JR.add (<- JR.getField l_openGLESImageProperties "scaleY2") (<- JR.div (JV.float 1.0) (JR.toF l_openGLHeight))))
                pure ()
            l_image := (<- JR.callStatic "SwtOpenGLESImageBridge" "asImage_1" #[l_openGLESImage])
            pure ()
        else
            l_image := l_originalImage
            let mut l_openGLESImage : JV := (<- JR.callStatic "SwtOpenGLESImageBridge" "getOpenGLESImage_1" #[(<- JR.callStatic "SwtOpenGLESImageBridge" "addImage_2" #[(<- JR.getField this "openGLUtil"), l_image])])
            let mut l_openGLESImageProperties : JV := (<- JR.getField l_openGLESImage "openGLESImageProperties")
            JR.setField l_openGLESImageProperties "scaleX2" (JR.asF ((<- JR.div ((JR.toF l_width)) (JR.toF (<- JR.call l_openGLESImage "getWidth_0" #[])))))
            JR.setField l_openGLESImageProperties "scaleX" (JR.asF (<- JR.getField l_openGLESImageProperties "scaleX2"))
            JR.setField l_openGLESImageProperties "scaleY2" (JR.asF ((<- JR.div ((JR.toF l_height)) (JR.toF (<- JR.call l_openGLESImage "getHeight_0" #[])))))
            JR.setField l_openGLESImageProperties "scaleY" (JR.asF (<- JR.getField l_openGLESImageProperties "scaleY2"))
            if JR.truth (<- JR.call (<- JR.call l_image "getName_0" #[]) "startsWith_1" #[(<- JR.getField this "INFORMATION")]) then
                JR.setField l_openGLESImage "openGLESImageTranslate" (<- JR.new "OpenGLESDeviceImageTranslate" #[])
                let mut l_openGLESDeviceImageTranslate : JV := (<- JR.getField l_openGLESImage "openGLESImageTranslate")
                JR.setField l_openGLESDeviceImageTranslate "translateX" (JR.asF (<- JR.div (<- JR.div (JR.toF (<- JR.call l_displayInfoSingleton "getLastWidth_0" #[])) (JV.float 1.4)) (<- JR.getField l_openGLESImageProperties "scaleX")))
                JR.setField l_openGLESDeviceImageTranslate "translateY" (JR.asF (<- JR.div (JR.toF (<- JR.div (<- JR.call l_displayInfoSingleton "getLastHeight_0" #[]) (JV.int 4))) (<- JR.getField l_openGLESImageProperties "scaleY")))
                JR.setField l_openGLESImageProperties "scaleX" (JR.asF (<- JR.mul (<- JR.getField l_openGLESImageProperties "scaleX") (JV.float 0.25)))
                JR.setField l_openGLESImageProperties "scaleY" (JR.asF (<- JR.mul (<- JR.getField l_openGLESImageProperties "scaleY") (JV.float 0.25)))
                pure ()
            else
                JR.setField l_openGLESImageProperties "scaleX" (JR.asF (<- JR.mul (<- JR.getField l_openGLESImageProperties "scaleX") (JV.float 0.75)))
                JR.setField l_openGLESImageProperties "scaleY" (JR.asF (<- JR.mul (<- JR.getField l_openGLESImageProperties "scaleY") (JV.float 0.75)))
                if JR.truth (<- JR.call (<- JR.call l_image "getName_0" #[]) "startsWith_1" #[(<- JR.getField this "LEADERBOARD")]) then
                    JR.setField l_openGLESImage "openGLESImageTranslate" (<- JR.new "OpenGLESDeviceImageTranslate" #[])
                    let mut l_openGLESDeviceImageTranslate : JV := (<- JR.getField l_openGLESImage "openGLESImageTranslate")
                    JR.setField l_openGLESDeviceImageTranslate "translateX" (JR.asF (<- JR.div (JR.toF (<- JR.div (JR.neg (<- JR.call l_displayInfoSingleton "getLastWidth_0" #[])) (JV.int 40))) (<- JR.getField l_openGLESImageProperties "scaleX")))
                    pure ()
                if JR.truth (<- JR.call (<- JR.call l_image "getName_0" #[]) "startsWith_1" #[(<- JR.getField this "LEADERBOARD")]) then
                    pure ()
                else
                    JR.setField l_openGLESImageProperties "scaleX" (JR.asF (JV.float 1.0))
                    JR.setField l_openGLESImageProperties "scaleY" (JR.asF (JV.float 1.0))
                    pure ()
                pure ()
            l_image := (<- JR.callStatic "SwtOpenGLESImageBridge" "asImage_1" #[l_openGLESImage])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.call l_originalImage2 "isMutable_0" #[]) (do pure l_mutable)) then
            let mut l_originalMutableImage : JV := l_originalImage2
            if JR.truth (<- JR.ne (<- JR.call l_originalMutableImage "getImage_0" #[]) JV.null) then
                let mut l_imageData2 : JV := (<- JR.call (<- JR.getField l_originalMutableImage "image") "getImageData_0" #[])
                let mut l_imageData : JV := (<- JR.call l_imageData2 "scaledTo_2" #[l_width, l_height])
                l_image := (<- JR.new "SwtMutableImage" #[(<- JR.callStatic "SwtDeviceComponent" "createImage_1" #[l_imageData])])
                pure ()
            else
                l_image := (<- JR.new "SwtMutableImage" #[(<- JR.call l_originalMutableImage "getName_0" #[]), (<- JR.new "PostLoadSwtMutableImageProcessor" #[l_originalMutableImage])])
                pure ()
            pure ()
        else
            let mut l_originalImmutableImage : JV := l_originalImage2
            if JR.truth (<- JR.ne (<- JR.call l_originalImmutableImage "getImage_0" #[]) JV.null) then
                let mut l_imageData2 : JV := (<- JR.call (<- JR.getField l_originalImmutableImage "image") "getImageData_0" #[])
                let mut l_imageData : JV := (<- JR.call l_imageData2 "scaledTo_2" #[l_width, l_height])
                l_image := (<- JR.new "SwtImmutableImage" #[(<- JR.call l_originalImage "getName_0" #[]), (<- JR.callStatic "SwtDeviceComponent" "createImage_1" #[l_imageData])])
                pure ()
            else
                l_image := (<- JR.new "SwtImmutableImage" #[(<- JR.call l_originalImmutableImage "getName_0" #[]), (<- JR.new "PostLoadSwtImmutableImageProcessor" #[l_originalImmutableImage])])
                pure ()
            pure ()
        l_image := (<- JR.callStatic "SwtOpenGLESImageBridge" "addImage_2" #[(<- JR.getField this "openGLUtil"), l_image])
        pure ()
    return l_image


def m_createImageScale_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_canvasScale : JV := (JR.asF (JR.arg jargs 1))
    let mut l_resize : JV := (JR.arg jargs 2)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "gameFeatureFactory") "POST_IMAGE_LOADING_MODIFICATION")])) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "NO_COPY"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        return l_originalImage
    let mut l_newWidth : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toF (<- JR.call l_originalImage "getWidth_0" #[])) l_canvasScale))))
    let mut l_newHeight : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toF (<- JR.call l_originalImage "getHeight_0" #[])) l_canvasScale))))
    if JR.truth l_resize then
        if JR.truth (<- JR.lt l_newWidth l_newHeight) then
            l_newWidth := (JR.asI l_newHeight)
            pure ()
        if JR.truth (<- JR.lt l_newHeight l_newWidth) then
            l_newHeight := (JR.asI l_newWidth)
            pure ()
        pure ()
    let mut l_image : JV := (<- JR.call this "createImageWH_4" #[l_originalImage, l_newWidth, l_newHeight, (JV.bool true)])
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_originalImageData : JV := (<- JR.call ((<- JR.call l_originalImage "getImage_0" #[])) "getImageData_0" #[])
        let mut l_mutableImage2 : JV := l_image
        let mut l_halfWidthDelta : JV := (JR.asI (<- JR.div ((<- JR.sub l_newWidth (<- JR.call l_originalImage "getWidth_0" #[]))) (JV.int 2)))
        let mut l_halfHeightDelta : JV := (JR.asI (<- JR.div ((<- JR.sub l_newHeight (<- JR.call l_originalImage "getHeight_0" #[]))) (JV.int 2)))
        let mut l_originalPixelArray : JV := (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.call l_originalImage "getWidth_0" #[]) (<- JR.call l_originalImage "getHeight_0" #[]))])
        let mut l_newPixelArray : JV := (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.call l_image "getWidth_0" #[]) (<- JR.call l_image "getHeight_0" #[]))])
        let mut l_width : JV := (JR.asI (<- JR.call l_originalImage "getWidth_0" #[]))
        let mut l_height : JV := (JR.asI (<- JR.call l_originalImage "getHeight_0" #[]))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_height)) then break
                let _ := (<- JR.call l_originalImageData "getPixels_5" #[(JV.int 0), l_i, l_width, l_originalPixelArray, ((<- JR.mul l_i l_width))])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        if true then
            let mut l_index : JV := (JR.asI l_halfWidthDelta)
            repeat
                if !(JR.truth (<- JR.lt l_index l_width)) then break
                if true then
                    let mut l_index2 : JV := (JR.asI l_halfHeightDelta)
                    repeat
                        if !(JR.truth (<- JR.lt l_index2 l_height)) then break
                        JR.aset l_newPixelArray (<- JR.add l_index ((<- JR.mul l_index2 l_width))) (JR.asI (<- JR.aget l_originalPixelArray (<- JR.add ((<- JR.sub l_index l_halfWidthDelta)) ((<- JR.mul ((<- JR.sub l_index2 l_halfHeightDelta)) l_width)))))
                        l_index2 := (JR.inc l_index2)
                        pure ()
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.call ((<- JR.call l_mutableImage2 "getImage_0" #[])) "getImageData_0" #[]) "setPixels_5" #[(JV.int 0), (JV.int 0), (<- JR.call l_image "getWidth_0" #[]), l_newPixelArray, (JV.int 0)])
        return l_image
    else
        let mut l_originalImmutableImage : JV := l_image
        let mut l_originalImageData : JV := (<- JR.call ((<- JR.call l_originalImage "getImage_0" #[])) "getImageData_0" #[])
        let mut l_halfWidthDelta : JV := (JR.asI (<- JR.div ((<- JR.sub l_newWidth (<- JR.call l_originalImage "getWidth_0" #[]))) (JV.int 2)))
        let mut l_halfHeightDelta : JV := (JR.asI (<- JR.div ((<- JR.sub l_newHeight (<- JR.call l_originalImage "getHeight_0" #[]))) (JV.int 2)))
        let mut l_originalPixelArray : JV := (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.call l_originalImage "getWidth_0" #[]) (<- JR.call l_originalImage "getHeight_0" #[]))])
        let mut l_newPixelArray : JV := (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.call l_image "getWidth_0" #[]) (<- JR.call l_image "getHeight_0" #[]))])
        let mut l_width : JV := (JR.asI (<- JR.call l_originalImage "getWidth_0" #[]))
        let mut l_height : JV := (JR.asI (<- JR.call l_originalImage "getHeight_0" #[]))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_height)) then break
                let _ := (<- JR.call l_originalImageData "getPixels_5" #[(JV.int 0), l_i, l_width, l_originalPixelArray, ((<- JR.mul l_i l_width))])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        if true then
            let mut l_index : JV := (JR.asI l_halfWidthDelta)
            repeat
                if !(JR.truth (<- JR.lt l_index l_width)) then break
                if true then
                    let mut l_index2 : JV := (JR.asI l_halfHeightDelta)
                    repeat
                        if !(JR.truth (<- JR.lt l_index2 l_height)) then break
                        JR.aset l_newPixelArray (<- JR.add l_index ((<- JR.mul l_index2 l_width))) (JR.asI (<- JR.aget l_originalPixelArray (<- JR.add ((<- JR.sub l_index l_halfWidthDelta)) ((<- JR.mul ((<- JR.sub l_index2 l_halfHeightDelta)) l_width)))))
                        l_index2 := (JR.inc l_index2)
                        pure ()
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.call ((<- JR.call l_originalImmutableImage "getImage_0" #[])) "getImageData_0" #[]) "setPixels_5" #[(JV.int 0), (JV.int 0), (<- JR.call l_image "getWidth_0" #[]), l_newPixelArray, (JV.int 0)])
        return l_image
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageCopyUtil",
    javaName := "org.allbinary.media.image.ImageCopyUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("gameFeatureFactory", JV.null), ("features", JV.null), ("openGLFeatureFactory", JV.null), ("openGLUtil", JV.null), ("openGLESImageExclusionUtil", JV.null), ("NO_COPY", JV.null), ("UNABLE", JV.null), ("INFORMATION", JV.null), ("LEADERBOARD", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createImageForRotation_1", #["J_javax_microedition_lcdui_Image"], false, m_createImageForRotation_1), 
        ("createImage_1", #["J_javax_microedition_lcdui_Image"], false, m_createImage_1), 
        ("createImageWH_4", #["J_javax_microedition_lcdui_Image", "int", "int", "boolean"], false, m_createImageWH_4), 
        ("createImage2_4", #["J_javax_microedition_lcdui_Image", "int", "int", "boolean"], false, m_createImage2_4), 
        ("createImageScale_3", #["J_javax_microedition_lcdui_Image", "float", "boolean"], false, m_createImageScale_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageCopyUtil


