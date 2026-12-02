-- Generated Code Do Not Modify
-- package org.allbinary.emulator.device
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TrueTypeFontUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "preResourceImageUtil" (<- JR.callStatic "PreResourceImageUtil" "getInstance_0" #[])
    JR.setField this "realFontSize" (JR.asI (JV.int 18))
    JR.setField this "fontImage" (<- JR.getStatic "OpenGLESImage" "NULL_OPENGL_IMAGE")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TrueTypeFontUtil" "instance" (<- JR.new "TrueTypeFontUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TrueTypeFontUtil" "instance")


def m_saveFontAtlasAsFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let mut l_file : JV := (<- JR.call (<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getContext_0" #[]) "getFilesDir_0" #[])
        let mut l_path : JV := (<- JR.concat (<- JR.call l_file "getAbsolutePath_0" #[]) (<- JR.getField (<- JR.callStatic "CanvasStrings" "getInstance_0" #[]) "FONT_ATLAS"))
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_path, this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        let mut l_fos : JV := (<- JR.new "FileOutputStream" #[l_path])
        let mut l_bitmap : JV := (<- JR.call ((<- JR.call (<- JR.getField (<- JR.getField this "fontImage") "openGLBitmap") "getImage_0" #[])) "getBitmap_0" #[])
        let _ := (<- JR.call l_bitmap "compress_3" #[(<- JR.getField (<- JR.getStatic "Bitmap" "CompressFormat") "PNG"), (JV.int 100), l_fos])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "EXCEPTION"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_getFontBitmapGL_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_filename : JV := (JR.arg jargs 1)
    let mut l_cellSize : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColor : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.eq (<- JR.getField this "fontImage") (<- JR.getStatic "OpenGLESImage" "NULL_OPENGL_IMAGE")) then
        let mut l_cellsPerRow2 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 2)))
        let mut l_cellsPerRow3 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 3)))
        let mut l_cellsPerRow4 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 4)))
        let mut l_cellsPerRow5 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 5)))
        let mut l_cellsPerRow6 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 6)))
        let mut l_cellsPerRow7 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 7)))
        let mut l_typeface : JV := (<- JR.getStatic "Typeface" "DEFAULT")
        let mut l_textureSize : JV := (JR.asI (<- JR.callInherited this "TrueTypeFontUtil" "getAsTextureSize_1" #[(<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") l_cellSize)]))
        let mut l_bitmap : JV := (<- JR.callStatic "Bitmap" "createBitmap_3" #[l_textureSize, l_textureSize, (<- JR.getField (<- JR.getStatic "Bitmap" "Config") "ARGB_8888")])
        let mut l_canvas : JV := (<- JR.new "Canvas" #[l_bitmap])
        let mut l_paint : JV := (<- JR.new "Paint" #[])
        let _ := (<- JR.call l_paint "setTypeface_1" #[l_typeface])
        let _ := (<- JR.call l_paint "setTextSize_1" #[(JR.toF (<- JR.getField this "realFontSize"))])
        let _ := (<- JR.call l_paint "setAlpha_1" #[(JR.toI (<- JR.getField l_basicColor "alpha"))])
        let _ := (<- JR.call l_paint "setColor_1" #[(<- JR.call l_basicColor "intValue_0" #[])])
        let mut l_biggestHeight : JV := (JR.asI (JV.int 0))
        let mut l_bounds : JV := (<- JR.new "Rect" #[])
        let mut l_x : JV := (JR.asI (JV.int 0))
        let mut l_y : JV := (JR.asI (JV.int 0))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.getInherited this "TrueTypeFontUtil" "size"))) then break
                JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0) (<- JR.call (<- JR.getInherited this "TrueTypeFontUtil" "pattern") "charAt_1" #[l_index])
                let _ := (<- JR.call l_paint "getTextBounds_4" #[(<- JR.getInherited this "TrueTypeFontUtil" "characterArray"), (JV.int 0), (JV.int 1), l_bounds])
                JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.getField l_bounds "right")
                if JR.truth (<- JR.gt (<- JR.sub (<- JR.getField l_bounds "bottom") (<- JR.getField l_bounds "top")) l_biggestHeight) then
                    l_biggestHeight := (JR.asI (<- JR.sub (<- JR.getField l_bounds "bottom") (<- JR.getField l_bounds "top")))
                    pure ()
                l_x := (JR.asI (<- JR.mul ((<- JR.rem l_index (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW"))) l_cellSize))
                l_x := (JR.castLike l_x (<- JR.add l_x ((<- JR.shr l_cellSize (JV.int 1)))))
                l_x := (JR.castLike l_x (<- JR.sub l_x ((<- JR.shr (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (JV.int 1)))))
                l_y := (JR.asI (JV.int 0))
                if JR.truth (<- JR.ge l_index (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW")) then
                    l_y := (JR.castLike l_y (<- JR.add l_y l_cellSize))
                    pure ()
                if JR.truth (<- JR.ge l_index l_cellsPerRow2) then
                    l_y := (JR.castLike l_y (<- JR.add l_y l_cellSize))
                    pure ()
                if JR.truth (<- JR.ge l_index l_cellsPerRow3) then
                    l_y := (JR.castLike l_y (<- JR.add l_y l_cellSize))
                    pure ()
                if JR.truth (<- JR.ge l_index l_cellsPerRow4) then
                    l_y := (JR.castLike l_y (<- JR.add l_y l_cellSize))
                    pure ()
                if JR.truth (<- JR.ge l_index l_cellsPerRow5) then
                    l_y := (JR.castLike l_y (<- JR.add l_y l_cellSize))
                    pure ()
                if JR.truth (<- JR.ge l_index l_cellsPerRow6) then
                    l_y := (JR.castLike l_y (<- JR.add l_y l_cellSize))
                    pure ()
                if JR.truth (<- JR.ge l_index l_cellsPerRow7) then
                    l_y := (JR.castLike l_y (<- JR.add l_y l_cellSize))
                    pure ()
                l_y := (JR.castLike l_y (<- JR.add l_y l_cellSize))
                l_y := (JR.castLike l_y (<- JR.sub l_y ((<- JR.shr l_cellSize (JV.int 2)))))
                let _ := (<- JR.call l_canvas "drawText_6" #[(<- JR.getInherited this "TrueTypeFontUtil" "characterArray"), (JV.int 0), (JV.int 1), (<- JR.sub (JR.toF l_x) (JV.float 3.0)), (<- JR.sub (JR.toF l_y) (JV.float 6.0)), l_paint])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call l_canvas "save_0" #[])
        let mut l_image : JV := (<- JR.callStatic "AndroidImmutableImage" "create_1" #[l_bitmap])
        JR.setField this "fontImage" (<- JR.call (<- JR.getField this "preResourceImageUtil") "encapsulate_1" #[l_image])
        return (<- JR.getField this "fontImage")
    else
        return (<- JR.getField this "fontImage")
    pure JV.null


def m_getFontWidths_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filename : JV := (JR.arg jargs 0)
    let mut l_fontSize : JV := (JR.asI (JR.arg jargs 1))
    let mut l_typeface : JV := (<- JR.getStatic "Typeface" "DEFAULT")
    let mut l_paint : JV := (<- JR.new "Paint" #[])
    let _ := (<- JR.call l_paint "setTypeface_1" #[l_typeface])
    let _ := (<- JR.call l_paint "setTextSize_1" #[(JR.toF l_fontSize)])
    let _ := (<- JR.call l_paint "setARGB_4" #[(JV.int 255), (JV.int 255), (JV.int 255), (JV.int 255)])
    let mut l_bounds : JV := (<- JR.new "Rect" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.getInherited this "TrueTypeFontUtil" "size"))) then break
            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0) (<- JR.call (<- JR.getInherited this "TrueTypeFontUtil" "pattern") "charAt_1" #[l_index])
            let _ := (<- JR.call l_paint "getTextBounds_4" #[(<- JR.getInherited this "TrueTypeFontUtil" "characterArray"), (JV.int 0), (JV.int 1), l_bounds])
            if JR.truth (<- JR.lt l_index (<- JR.getInherited this "TrueTypeFontUtil" "lastCapIndex")) then
                if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 49)) then
                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.add (<- JR.getField l_bounds "right") (JV.int 3))
                    pure ()
                else
                    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 74)) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 86)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 50)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 57)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 73)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 78)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 85)))) then
                        JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.add (<- JR.getField l_bounds "right") (JV.int 1))
                        pure ()
                    else
                        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 52)) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 67)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 69)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 79)))) then
                            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.sub (<- JR.getField l_bounds "right") (JV.int 2))
                            pure ()
                        else
                            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 66)) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 68)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 71)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 72)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 84)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 87)))) then
                                JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.sub (<- JR.getField l_bounds "right") (JV.int 3))
                                pure ()
                            else
                                if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 65)) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 81)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 82)))) then
                                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.sub (<- JR.getField l_bounds "right") (JV.int 5))
                                    pure ()
                                else
                                    if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 77)) then
                                        JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.sub (<- JR.getField l_bounds "right") (JV.int 6))
                                        pure ()
                                    else
                                        if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 109)) then
                                            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.sub (<- JR.getField l_bounds "right") (JV.int 8))
                                            pure ()
                                        else
                                            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.getField l_bounds "right")
                                            pure ()
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 32)) then
                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.add (<- JR.getField l_bounds "right") (JV.int 10))
                    pure ()
                else
                    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 108)) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 105)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 106)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 46)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 33)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 124)))) then
                        JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.add (<- JR.getField l_bounds "right") (JV.int 6))
                        pure ()
                    else
                        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 102)) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 116)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 117)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 118)))) then
                            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.add (<- JR.getField l_bounds "right") (JV.int 1))
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 114)) then
                                JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.add (<- JR.getField l_bounds "right") (JV.int 2))
                                pure ()
                            else
                                if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 97)) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 98)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 103)))) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 117)))) then
                                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.sub (<- JR.getField l_bounds "right") (JV.int 1))
                                    pure ()
                                else
                                    if JR.truth (<- JR.cor (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 111)) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 101)))) then
                                        JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.sub (<- JR.getField l_bounds "right") (JV.int 2))
                                        pure ()
                                    else
                                        if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 109)) then
                                            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.sub (<- JR.getField l_bounds "right") (JV.int 7))
                                            pure ()
                                        else
                                            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.getField l_bounds "right")
                                            pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") (JV.int 0) (<- JR.sub ((<- JR.shr l_fontSize (JV.int 1))) (JV.int 2))
    return (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TrueTypeFontUtilBase" this #[(JV.int 1)]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TrueTypeFontUtil",
    javaName := "org.allbinary.emulator.device.TrueTypeFontUtil",
    super := "TrueTypeFontUtilBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("preResourceImageUtil", JV.null), ("realFontSize", (JV.int 0)), ("fontImage", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("saveFontAtlasAsFile_0", #[], false, m_saveFontAtlasAsFile_0), 
        ("getFontBitmapGL_4", #["GL10", "String", "int", "BasicColor"], false, m_getFontBitmapGL_4), 
        ("getFontWidths_2", #["String", "int"], false, m_getFontWidths_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TrueTypeFontUtil


