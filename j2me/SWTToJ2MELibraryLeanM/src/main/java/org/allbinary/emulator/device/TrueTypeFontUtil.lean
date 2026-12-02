-- Generated Code Do Not Modify
-- package org.allbinary.emulator.device
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TrueTypeFontUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "preResourceImageUtil" (<- JR.callStatic "PreResourceImageUtil" "getInstance_0" #[])
    JR.setField this "fontImage" (<- JR.getStatic "OpenGLESImage" "NULL_OPENGL_IMAGE")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TrueTypeFontUtil" "instance" (<- JR.new "TrueTypeFontUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TrueTypeFontUtil" "instance")


def m_getFontBitmapGL_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_filename : JV := (JR.arg jargs 1)
    let mut l_cellSize : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColor : JV := (JR.arg jargs 3)
    try
        if JR.truth (<- JR.eq (<- JR.getField this "fontImage") (<- JR.getStatic "OpenGLESImage" "NULL_OPENGL_IMAGE")) then
            let mut l_canvasStrings : JV := (<- JR.callStatic "CanvasStrings" "getInstance_0" #[])
            let mut l_openGLCapabilities : JV := (<- JR.callStatic "OpenGLCapabilities" "getInstance_0" #[])
            if JR.truth (<- JR.cand (<- JR.call l_openGLCapabilities "isTextureSizeValid_1" #[(JV.int 1024)]) (do pure (<- JR.eq (<- JR.getInherited this "TrueTypeFontUtil" "scale") (JV.int 2)))) then
                let mut l_FONT_ATLAS_1024 : JV := (JV.str "/font_1024.png")
                let mut l_image : JV := (<- JR.callStatic "Image" "createImageFromInputStream_1" #[(<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getResourceAsStream_1" #[l_FONT_ATLAS_1024])])
                let _ := (<- JR.call l_image "setName_1" #[(<- JR.getField l_canvasStrings "FONT_ATLAS")])
                JR.setField this "fontImage" (<- JR.call (<- JR.getField this "preResourceImageUtil") "encapsulate_1" #[l_image])
                pure ()
            else
                if JR.truth (<- JR.call l_openGLCapabilities "isTextureSizeValid_1" #[(JV.int 512)]) then
                    let mut l_FONT_ATLAS_512 : JV := (JV.str "/font_512.png")
                    let mut l_image : JV := (<- JR.callStatic "Image" "createImageFromInputStream_1" #[(<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getResourceAsStream_1" #[l_FONT_ATLAS_512])])
                    let _ := (<- JR.call l_image "setName_1" #[(<- JR.getField l_canvasStrings "FONT_ATLAS")])
                    JR.setField this "fontImage" (<- JR.call (<- JR.getField this "preResourceImageUtil") "encapsulate_1" #[l_image])
                    pure ()
                else
                    let mut l_FONT_ATLAS_512 : JV := (JV.str "/font_512.png")
                    let mut l_image : JV := (<- JR.callStatic "Image" "createImageFromInputStream_1" #[(<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getResourceAsStream_1" #[l_FONT_ATLAS_512])])
                    let _ := (<- JR.call l_image "setName_1" #[(<- JR.getField l_canvasStrings "FONT_ATLAS")])
                    JR.setField this "fontImage" (<- JR.call (<- JR.getField this "preResourceImageUtil") "encapsulate_1" #[l_image])
                    pure ()
            return (<- JR.getField this "fontImage")
        else
            return (<- JR.getField this "fontImage")
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "EXCEPTION"), l_e])
            throw (<- JR.new "RuntimeException" #[])
        else
            throw jex0
    pure JV.null


def m_saveFontAtlasAsFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (<- JR.call this "getFontBitmap_3" #[JV.null, (<- JR.getInherited this "TrueTypeFontUtil" "cellSize"), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "WHITE")])
    let mut l_imageLoader : JV := (<- JR.new "ImageLoader" #[])
    let mut l_width : JV := (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_image "getHeight_0" #[]))
    let mut l_pixels : JV := (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
    let _ := (<- JR.call l_image "getRGB_7" #[l_pixels, (JV.int 0), l_width, (JV.int 0), (JV.int 0), l_width, l_height])
    let mut l_imageData : JV := (<- JR.new "ImageData" #[l_width, l_height, (JV.int 32), (<- JR.new "PaletteData" #[(JV.int (JR.wrapI 0xFF0000)), (JV.int (JR.wrapI 0xFF00)), (JV.int (JR.wrapI 0xFF))])])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_pixels))) then break
            JR.aset l_pixels l_index (JR.castLike (<- JR.aget l_pixels l_index) (<- JR.band (<- JR.aget l_pixels l_index) (JV.int (JR.wrapI 0xFFFFFF))))
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_row : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_row l_height)) then break
            let _ := (<- JR.call l_imageData "setPixels_5" #[(JV.int 0), l_row, l_width, l_pixels, (<- JR.mul l_row l_width)])
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    JR.setField l_imageData "transparentPixel" (JR.asI (<- JR.call l_imageData "getPixel_2" #[(JV.int 0), (JV.int 0)]))
    JR.setField l_imageLoader "data" (<- JR.arrayOf "L" #[l_imageData])
    let _ := (<- JR.call l_imageLoader "save_2" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "PERIOD") (<- JR.getField (<- JR.callStatic "CanvasStrings" "getInstance_0" #[]) "FONT_ATLAS")), (<- JR.getStatic "SWT" "IMAGE_PNG")])
    pure JV.null


def m_getFontBitmap_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filename : JV := (JR.arg jargs 0)
    let mut l_cellSize : JV := (JR.asI (JR.arg jargs 1))
    let mut l_basicColor : JV := (JR.arg jargs 2)
    let mut l_cellsPerRow2 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 2)))
    let mut l_cellsPerRow3 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 3)))
    let mut l_cellsPerRow4 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 4)))
    let mut l_cellsPerRow5 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 5)))
    let mut l_cellsPerRow6 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 6)))
    let mut l_cellsPerRow7 : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW") (JV.int 7)))
    let mut l_image : JV := (<- JR.callStatic "Image" "createImage_2" #[(<- JR.getInherited this "TrueTypeFontUtil" "textureSize"), (<- JR.getInherited this "TrueTypeFontUtil" "textureSize")])
    let mut l_graphics : JV := (<- JR.call l_image "getGraphics_0" #[])
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.call l_basicColor "intValue_0" #[])])
    let mut l_biggestHeight : JV := (JR.asI (JV.int 0))
    let mut l_bounds : JV := (<- JR.new "Rectangle" #[(<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(JV.int 0), (JV.int 0)]), l_cellSize, l_cellSize])
    let mut l_x : JV := (JR.asI (JV.int 0))
    let mut l_y : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.getInherited this "TrueTypeFontUtil" "size"))) then break
            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0) (<- JR.call (<- JR.getInherited this "TrueTypeFontUtil" "pattern") "charAt_1" #[l_index])
            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (<- JR.call l_bounds "getMaxX_0" #[])
            if JR.truth (<- JR.gt (<- JR.sub (<- JR.call l_bounds "getMaxY_0" #[]) (<- JR.call (<- JR.call l_bounds "getPoint_0" #[]) "getX_0" #[])) l_biggestHeight) then
                l_biggestHeight := (JR.asI (<- JR.sub (<- JR.call l_bounds "getMaxY_0" #[]) (<- JR.call (<- JR.call l_bounds "getPoint_0" #[]) "getX_0" #[])))
                pure ()
            l_x := (JR.asI (<- JR.mul ((<- JR.rem l_index (<- JR.getInherited this "TrueTypeFontUtil" "CELLS_PER_ROW"))) l_cellSize))
            l_x := (JR.castLike l_x (<- JR.add l_x ((<- JR.shr l_cellSize (JV.int 1)))))
            l_x := (JR.castLike l_x (<- JR.sub l_x ((<- JR.shr (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (JV.int 1)))))
            l_y := (JR.asI (JR.neg ((<- JR.shr l_cellSize (JV.int 1)))))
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
            let _ := (<- JR.call l_graphics "drawChar_4" #[(<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)), l_x, l_y, (JV.int 0)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_image


def m_getFontWidths_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filename : JV := (JR.arg jargs 0)
    let mut l_fontSize : JV := (JR.asI (JR.arg jargs 1))
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.getInherited this "TrueTypeFontUtil" "size"))) then break
            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0) (<- JR.call (<- JR.getInherited this "TrueTypeFontUtil" "pattern") "charAt_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 32)) then
                JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index ((<- JR.div l_fontSize (JV.int 4)))
                pure ()
            else
                let mut l_shortPatternIndex : JV := (JR.asI (<- JR.call (<- JR.getInherited this "TrueTypeFontUtil" "shortPattern") "indexOf_1" #[(<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0))]))
                let mut l_w : JV := (JR.asI (<- JR.add (JR.toI ((<- JR.div (<- JR.aget (<- JR.getField this "widthFloatArray") l_shortPatternIndex) (JV.float 75.0)))) (JV.int 19)))
                JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index l_w
                if JR.truth (<- JR.cor (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 46)) (do pure (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 49)))) then
                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (JR.castLike (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (<- JR.add (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (JV.int 4)))
                    pure ()
                if JR.truth (<- JR.cand (<- JR.ge (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 97)) (do pure (<- JR.lt (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 107)))) then
                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (JR.castLike (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (<- JR.sub (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (JV.int 2)))
                    pure ()
                if JR.truth (<- JR.cand (<- JR.ge (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 107)) (do pure (<- JR.lt (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 118)))) then
                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (JR.castLike (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (<- JR.sub (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (JV.int 4)))
                    pure ()
                if JR.truth (<- JR.cand (<- JR.ge (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 118)) (do pure (<- JR.lt (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 122)))) then
                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (JR.castLike (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (<- JR.sub (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (JV.int 8)))
                    pure ()
                if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 68)) then
                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (JR.castLike (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (<- JR.sub (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (JV.int 4)))
                    pure ()
                if JR.truth (<- JR.cand (<- JR.ge (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 65)) (do pure (<- JR.le (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "characterArray") (JV.int 0)) (JV.char 90)))) then
                    JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (JR.castLike (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (<- JR.sub (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (JV.int 2)))
                    pure ()
                pure ()
            JR.aset (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index (JR.toI ((<- JR.mul (<- JR.aget (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth") l_index) (<- JR.getField this "widthScale"))))
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.getInherited this "TrueTypeFontUtil" "_characterWidth")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TrueTypeFontUtilBase" this #[(JV.int 2)]
    let _ <- jfields this
    if JR.truth (<- JR.callStatic "AvianUtil" "isAvian_0" #[]) then
        JR.setField this "widthFloatArray" (<- JR.arrayOf "F" #[(JV.float 1504.0), (JV.float 967.0), (JV.float 527.0), (JV.float 961.0), (JV.float 957.0), (JV.float 1087.0), (JV.float 920.0), (JV.float 954.0), (JV.float 973.0), (JV.float 961.0), (JV.float 955.0), (JV.float 1296.0), (JV.float 1013.0), (JV.float 1106.0), (JV.float 1167.0), (JV.float 815.0), (JV.float 815.0), (JV.float 1216.0), (JV.float 1110.0), (JV.float 170.0), (JV.float 520.0), (JV.float 1056.0), (JV.float 815.0), (JV.float 1448.0), (JV.float 1142.0), (JV.float 1345.0), (JV.float 927.0), (JV.float 1345.0), (JV.float 1030.0), (JV.float 920.0), (JV.float 1096.0), (JV.float 1119.0), (JV.float 1219.0), (JV.float 1841.0), (JV.float 1166.0), (JV.float 1147.0), (JV.float 1005.0), (JV.float 879.0), (JV.float 965.0), (JV.float 792.0), (JV.float 964.0), (JV.float 927.0), (JV.float 753.0), (JV.float 1034.0), (JV.float 916.0), (JV.float 196.0), (JV.float 469.0), (JV.float 877.0), (JV.float 166.0), (JV.float 1563.0), (JV.float 916.0), (JV.float 1007.0), (JV.float 965.0), (JV.float 964.0), (JV.float 631.0), (JV.float 777.0), (JV.float 649.0), (JV.float 917.0), (JV.float 1026.0), (JV.float 1548.0), (JV.float 993.0), (JV.float 1028.0), (JV.float 795.0), (JV.float 241.0), (JV.float 798.0), (JV.float 241.0), (JV.float 905.0), (JV.float 1477.0), (JV.float 393.0), (JV.float 961.0), (JV.float 961.0), (JV.float 961.0), (JV.float 961.0), (JV.float 555.0), (JV.float 1029.0), (JV.float 1010.0), (JV.float 1378.0), (JV.float 952.0), (JV.float 952.0), (JV.float 952.0), (JV.float 952.0), (JV.float 463.0), (JV.float 463.0), (JV.float 926.0), (JV.float 961.0), (JV.float 491.0), (JV.float 930.0), (JV.float 457.0), (JV.float 457.0), (JV.float 644.0), (JV.float 643.0), (JV.float 326.0), (JV.float 186.0), (JV.float 1219.0), (JV.float 241.0), (JV.float 1599.0), (JV.float 961.0), (JV.float 302.0), (JV.float 711.0), (JV.float 961.0), (JV.float 961.0), (JV.float 710.0), (JV.float 141.0), (JV.float 1504.0), (JV.float 1504.0), (JV.float 1504.0), (JV.float 1504.0), (JV.float 1504.0), (JV.float 1504.0), (JV.float 1504.0), (JV.float 1504.0)])
        pure ()
    else
        JR.setField this "widthFloatArray" (<- JR.arrayOf "F" #[(JV.float 1504.0), (JV.float 967.0), (JV.float 527.0), (JV.float 961.0), (JV.float 957.0), (JV.float 1087.0), (JV.float 920.0), (JV.float 954.0), (JV.float 973.0), (JV.float 961.0), (JV.float 955.0), (JV.float 1296.0), (JV.float 1013.0), (JV.float 1106.0), (JV.float 1167.0), (JV.float 815.0), (JV.float 815.0), (JV.float 1216.0), (JV.float 1110.0), (JV.float 170.0), (JV.float 520.0), (JV.float 1056.0), (JV.float 815.0), (JV.float 1448.0), (JV.float 1142.0), (JV.float 1345.0), (JV.float 927.0), (JV.float 1345.0), (JV.float 1030.0), (JV.float 920.0), (JV.float 1096.0), (JV.float 1119.0), (JV.float 1219.0), (JV.float 1841.0), (JV.float 1166.0), (JV.float 1147.0), (JV.float 1005.0), (JV.float 879.0), (JV.float 965.0), (JV.float 792.0), (JV.float 964.0), (JV.float 927.0), (JV.float 753.0), (JV.float 1034.0), (JV.float 916.0), (JV.float 196.0), (JV.float 469.0), (JV.float 877.0), (JV.float 166.0), (JV.float 1563.0), (JV.float 916.0), (JV.float 1007.0), (JV.float 965.0), (JV.float 964.0), (JV.float 631.0), (JV.float 777.0), (JV.float 649.0), (JV.float 917.0), (JV.float 1026.0), (JV.float 1548.0), (JV.float 993.0), (JV.float 1028.0), (JV.float 795.0), (JV.float 241.0), (JV.float 798.0), (JV.float 241.0), (JV.float 905.0), (JV.float 1477.0), (JV.float 393.0), (JV.float 961.0), (JV.float 555.0), (JV.float 1029.0), (JV.float 1010.0), (JV.float 1378.0), (JV.float 952.0), (JV.float 463.0), (JV.float 463.0), (JV.float 926.0), (JV.float 961.0), (JV.float 491.0), (JV.float 930.0), (JV.float 457.0), (JV.float 457.0), (JV.float 644.0), (JV.float 643.0), (JV.float 326.0), (JV.float 186.0), (JV.float 1219.0), (JV.float 241.0), (JV.float 1599.0), (JV.float 961.0), (JV.float 302.0), (JV.float 711.0), (JV.float 961.0), (JV.float 961.0), (JV.float 710.0), (JV.float 141.0), (JV.float 1504.0), (JV.float 1504.0)])
        pure ()
    JR.setField this "widthScale" (JR.asF (<- JR.cond ((<- JR.eq (<- JR.getInherited this "TrueTypeFontUtil" "scale") (JV.int 2))) (do pure (JV.float 1.2)) (do pure (JV.float 1.0))))
    pure this

initialize JR.registerClass {
    name := "TrueTypeFontUtil",
    javaName := "org.allbinary.emulator.device.TrueTypeFontUtil",
    super := "TrueTypeFontUtilBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("preResourceImageUtil", JV.null), ("widthFloatArray", JV.null), ("fontImage", JV.null), ("widthScale", (JV.float 0.0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getFontBitmapGL_4", #["GL10", "String", "int", "BasicColor"], false, m_getFontBitmapGL_4), 
        ("saveFontAtlasAsFile_0", #[], false, m_saveFontAtlasAsFile_0), 
        ("getFontBitmap_3", #["String", "int", "BasicColor"], false, m_getFontBitmap_3), 
        ("getFontWidths_2", #["String", "int"], false, m_getFontWidths_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TrueTypeFontUtil


