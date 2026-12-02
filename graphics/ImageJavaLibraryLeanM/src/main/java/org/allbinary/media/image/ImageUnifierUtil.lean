-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageUnifierUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "imageUtil" (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageUnifierUtil" "instance" (<- JR.new "ImageUnifierUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageUnifierUtil" "instance")


def m_getDefaultConfiguration_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ge : JV := (<- JR.callStatic "GraphicsEnvironment" "getLocalGraphicsEnvironment_0" #[])
    let mut l_gd : JV := (<- JR.call l_ge "getDefaultScreenDevice_0" #[])
    return (<- JR.call l_gd "getDefaultConfiguration_0" #[])


def m_getImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_imageUnifierProperties : JV := (JR.arg jargs 1)
    let mut l_newBufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "create_2" #[(<- JR.call l_imageUnifierProperties "getWidth_0" #[]), (<- JR.call l_imageUnifierProperties "getHeight_0" #[])])
    let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Setting Image - ") (<- JR.getField l_commonLabels "WIDTH_LABEL")) (<- JR.call l_newBufferedImage "getWidth_0" #[])) (<- JR.getField l_commonLabels "HEIGHT_LABEL")) (<- JR.call l_newBufferedImage "getHeight_0" #[])), this, (JV.str "getImage")])
    let mut l_g : JV := (<- JR.call l_newBufferedImage "createGraphics_0" #[])
    let mut l_columnIndex : JV := (JR.asI (JV.int 0))
    let mut l_rowIndex : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageArray))) then break
            let jtemp3 : JV := l_columnIndex
            l_columnIndex := (JR.inc jtemp3)
            let mut l_x : JV := (JR.asI (<- JR.mul (<- JR.call (<- JR.call (<- JR.call l_imageUnifierProperties "getImageUnifierCell_0" #[]) "getWidth_0" #[]) "intValue_0" #[]) jtemp3))
            let mut l_y : JV := (JR.asI (<- JR.mul (<- JR.call (<- JR.call (<- JR.call l_imageUnifierProperties "getImageUnifierCell_0" #[]) "getHeight_0" #[]) "intValue_0" #[]) l_rowIndex))
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Adding Image: ") l_index) (JV.str " x: ")) l_x) (JV.str " y: ")) l_y), this, (JV.str "getImage")])
            let _ := (<- JR.call l_g "drawImage_6" #[(<- JR.aget l_bufferedImageArray l_index), l_x, l_y, (<- JR.call (<- JR.call (<- JR.call l_imageUnifierProperties "getImageUnifierCell_0" #[]) "getWidth_0" #[]) "intValue_0" #[]), (<- JR.call (<- JR.call (<- JR.call l_imageUnifierProperties "getImageUnifierCell_0" #[]) "getHeight_0" #[]) "intValue_0" #[]), JV.null])
            let mut l_totalColumnsMinusOne : JV := (JR.asI ((<- JR.sub (<- JR.call (<- JR.call l_imageUnifierProperties "getColumns_0" #[]) "intValue_0" #[]) (JV.int 1))))
            if JR.truth (<- JR.gt l_columnIndex l_totalColumnsMinusOne) then
                l_rowIndex := (JR.inc l_rowIndex)
                l_columnIndex := (JR.asI (JV.int 0))
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_g "dispose_0" #[])
    return l_newBufferedImage


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierUtil",
    javaName := "org.allbinary.media.image.ImageUnifierUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("imageUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDefaultConfiguration_0", #[], false, m_getDefaultConfiguration_0), 
        ("getImage_2", #["BufferedImageArr", "ImageUnifierProperties"], false, m_getImage_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageUnifierUtil


