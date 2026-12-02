-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BufferedImageUtil2

def jfields (this : JV) : JM JV := do
    JR.setField this "imageUtil" (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BufferedImageUtil2" "instance" (<- JR.new "BufferedImageUtil2" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BufferedImageUtil2" "instance")


def m_createSpriteImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_columns : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    let mut l_max : JV := (JR.asI l_columns)
    let mut l_rows : JV := (JR.asI (JV.int 0))
    if JR.truth (<- JR.lt (<- JR.alen l_bufferedImageArray) l_columns) then
        l_columns := (JR.asI (<- JR.alen l_bufferedImageArray))
        pure ()
    l_rows := (JR.asI ((<- JR.div (<- JR.alen l_bufferedImageArray) l_columns)))
    if JR.truth (<- JR.ne (<- JR.rem (<- JR.alen l_bufferedImageArray) l_columns) (JV.int 0)) then
        l_rows := (JR.inc l_rows)
        pure ()
    let mut l_bufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "create_2" #[(<- JR.mul (<- JR.call (<- JR.aget l_bufferedImageArray (JV.int 0)) "getWidth_1" #[JV.null]) l_columns), (<- JR.mul (<- JR.call (<- JR.aget l_bufferedImageArray (JV.int 0)) "getHeight_1" #[JV.null]) l_rows)])
    let mut l_g : JV := (<- JR.call l_bufferedImage "createGraphics_0" #[])
    let mut l_columnIndex : JV := (JR.asI (JV.int 0))
    let mut l_rowIndex : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageArray))) then break
            if JR.truth (<- JR.cand (<- JR.ne (<- JR.div l_index l_max) (JV.int 0)) (do pure (<- JR.eq (<- JR.rem l_index l_max) (JV.int 0)))) then
                l_rowIndex := (JR.inc l_rowIndex)
                l_columnIndex := (JR.asI (JV.int 0))
                pure ()
            let _ := (<- JR.call l_g "drawImage_6" #[(<- JR.aget l_bufferedImageArray l_index), (<- JR.mul (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getWidth_1" #[JV.null]) l_columnIndex), (<- JR.mul (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getHeight_1" #[JV.null]) l_rowIndex), (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getWidth_1" #[JV.null]), (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getHeight_1" #[JV.null]), JV.null])
            l_columnIndex := (JR.inc l_columnIndex)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_g "dispose_0" #[])
    return l_bufferedImage


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BufferedImageUtil2",
    javaName := "org.allbinary.media.image.BufferedImageUtil2",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createSpriteImage_1", #["BufferedImageArr"], false, m_createSpriteImage_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BufferedImageUtil2


