-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SpriteSplitterUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "ANIMATIONS_LABELS" (<- JR.arrayOf "L" #[(JV.str "Row Total:"), (JV.str "Column Total:"), (JV.str "Column Total:"), (JV.str "Row Total:"), (JV.str "Column Total:"), (JV.str "Row Total:")])
    JR.setField this "DIRECTIONAL_ANIMATIONS" (JV.str "Directional DLRU")
    JR.setField this "HORIZONTAL_ANIMATIONS" (JV.str "Horizontal Animations")
    JR.setField this "HORIZONTAL_SPRITE" (JV.str "Horizontal A=R=Y F=C=X")
    JR.setField this "ROW_NAME" (<- JR.arrayOf "L" #[(JV.str "idle"), (JV.str "walk"), (JV.str "attack"), (JV.str "defeat")])
    JR.setField this "_ROW" (JV.str "_row")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SpriteSplitterUtil" "instance" (<- JR.new "SpriteSplitterUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SpriteSplitterUtil" "instance")


def m_process_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    let mut l_totalFrames : JV := (JR.asI (JR.arg jargs 1))
    let mut l_totalAnimations : JV := (JR.asI (JR.arg jargs 2))
    let mut l_widthReduction : JV := (JR.asI (JR.arg jargs 3))
    let mut l_heightReduction : JV := (JR.asI (JR.arg jargs 4))
    let mut l_increaseWidth : JV := (JR.asI (JR.arg jargs 5))
    let mut l_increaseHeight : JV := (JR.asI (JR.arg jargs 6))
    let mut l_spriteType : JV := (JR.arg jargs 7)
    let mut l_visitor : JV := (JR.arg jargs 8)
    let mut l_bufferedImage : JV := JV.null
    let mut l_generatedBufferedImageArray : JV := JV.null
    let mut l_bufferedImageArray : JV := (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageArray))) then break
            l_bufferedImage := (<- JR.aget l_bufferedImageArray l_index)
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_spriteType, this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
            if JR.truth (<- JR.eq l_spriteType (<- JR.getField this "HORIZONTAL_SPRITE")) then
                let mut l_cellHeight : JV := (JR.asI (<- JR.div (<- JR.call l_bufferedImage "getHeight_0" #[]) l_totalAnimations))
                let mut l_cellWidth : JV := (JR.asI (<- JR.div (<- JR.call l_bufferedImage "getWidth_0" #[]) l_totalFrames))
                let mut l_columns : JV := (JR.asI l_totalFrames)
                let mut l_rows : JV := (JR.asI l_totalAnimations)
                l_generatedBufferedImageArray := (<- JR.newArray "L" 2 #[l_rows, l_columns])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Processing Individual Cells columns: ") l_columns) (JV.str " rows: ")) l_rows), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Processing Individual Cells cellHeight: ") l_cellHeight) (JV.str " cellWidth: ")) l_cellWidth), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
                let mut l_imageUtil : JV := (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
                let mut l_nameEnding : JV := JV.null
                let mut l_x : JV := (JR.asI (JV.int 0))
                let mut l_y : JV := (JR.asI (JV.int 0))
                if true then
                    let mut l_index2 : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index2 l_rows)) then break
                        l_y := (JR.asI (<- JR.mul l_cellHeight l_index2))
                        if true then
                            let mut l_index3 : JV := (JR.asI (JV.int 0))
                            repeat
                                if !(JR.truth (<- JR.lt l_index3 l_columns)) then break
                                l_x := (JR.asI (<- JR.mul l_cellWidth l_index3))
                                JR.aset (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3 (<- JR.call l_bufferedImage "getSubimage_4" #[(<- JR.add l_x l_widthReduction), (<- JR.add l_y l_heightReduction), (<- JR.sub l_cellWidth ((<- JR.mul l_widthReduction (JV.int 2)))), (<- JR.sub l_cellHeight ((<- JR.mul l_heightReduction (JV.int 2))))])
                                if JR.truth (<- JR.cor (<- JR.ne l_increaseWidth (JV.int 0)) (do pure (<- JR.ne l_increaseHeight (JV.int 0)))) then
                                    JR.aset (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3 (<- JR.call l_imageUtil "createBufferedImageAllowTranslate_5" #[(<- JR.aget (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3), (<- JR.add l_cellWidth l_increaseWidth), (<- JR.add l_cellHeight l_increaseHeight), (JV.bool false), (JV.bool true)])
                                    pure ()
                                l_nameEnding := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "appendint_1" #[l_index2]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")]) "appendint_1" #[l_index3]) "toString_0" #[])
                                let _ := (<- JR.call l_visitor "visit_3" #[(<- JR.aget (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3), l_nameEnding, l_index])
                                l_index3 := (JR.inc l_index3)
                                pure ()
                            pure ()
                        l_index2 := (JR.inc l_index2)
                        pure ()
                    pure ()
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Processing Rows from Cells"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
                let mut l_imageUnifierProperties : JV := (<- JR.new "ImageUnifierProperties" #[])
                let _ := (<- JR.call l_imageUnifierProperties "setRows_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[(JV.int 1)])])
                let _ := (<- JR.call l_imageUnifierProperties "setColumns_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[l_columns])])
                let mut l_imageUnifierCell : JV := (<- JR.new "ImageUnifierCell" #[(<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.sub l_cellWidth ((<- JR.mul (JV.int 2) l_widthReduction)))]), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.sub l_cellHeight ((<- JR.mul (JV.int 2) l_heightReduction)))])])
                let _ := (<- JR.call l_imageUnifierProperties "setImageUnifierCell_1" #[l_imageUnifierCell])
                if true then
                    let mut l_index2 : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index2 l_rows)) then break
                        l_y := (JR.asI (<- JR.mul l_cellHeight l_index2))
                        let mut l_tempBufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_columns])
                        if true then
                            let mut l_index3 : JV := (JR.asI (JV.int 0))
                            repeat
                                if !(JR.truth (<- JR.lt l_index3 l_columns)) then break
                                JR.aset l_tempBufferedImageArray l_index3 (<- JR.aget (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3)
                                l_nameEnding := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "appendint_1" #[l_index2]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")]) "appendint_1" #[(JV.int 1)]) "append_1" #[(<- JR.getField this "_ROW")]) "toString_0" #[])
                                l_index3 := (JR.inc l_index3)
                                pure ()
                            pure ()
                        let mut l_generatedBufferedImage : JV := (<- JR.call (<- JR.callStatic "ImageUnifierUtil" "getInstance_0" #[]) "getImage_2" #[l_tempBufferedImageArray, l_imageUnifierProperties])
                        let _ := (<- JR.call l_visitor "visit_3" #[l_generatedBufferedImage, l_nameEnding, l_index])
                        l_index2 := (JR.inc l_index2)
                        pure ()
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.eq l_spriteType (<- JR.getField this "HORIZONTAL_ANIMATIONS")) then
                    pure ()
                else
                    if JR.truth (<- JR.eq l_spriteType (<- JR.getField this "DIRECTIONAL_ANIMATIONS")) then
                        let mut l_totalFrames2 : JV := (JR.asI (JV.int 4))
                        let mut l_cellHeight : JV := (JR.asI (<- JR.div (<- JR.call l_bufferedImage "getHeight_0" #[]) l_totalFrames2))
                        let mut l_cellWidth : JV := (JR.asI (<- JR.div (<- JR.call l_bufferedImage "getWidth_0" #[]) l_totalAnimations))
                        let mut l_columns : JV := (JR.asI l_totalAnimations)
                        let mut l_rows : JV := (JR.asI l_totalFrames2)
                        l_generatedBufferedImageArray := (<- JR.newArray "L" 2 #[l_rows, l_columns])
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Processing Individual Cells for each Direction"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
                        let mut l_nameEnding : JV := JV.null
                        let mut l_x : JV := (JR.asI (JV.int 0))
                        let mut l_y : JV := (JR.asI (JV.int 0))
                        if true then
                            let mut l_index2 : JV := (JR.asI (JV.int 0))
                            repeat
                                if !(JR.truth (<- JR.lt l_index2 l_rows)) then break
                                l_y := (JR.asI (<- JR.mul l_cellHeight l_index2))
                                if true then
                                    let mut l_index3 : JV := (JR.asI (JV.int 0))
                                    repeat
                                        if !(JR.truth (<- JR.lt l_index3 l_columns)) then break
                                        l_x := (JR.asI (<- JR.mul l_cellWidth l_index3))
                                        JR.aset (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3 (<- JR.call l_bufferedImage "getSubimage_4" #[(<- JR.add l_x l_widthReduction), (<- JR.add l_y l_heightReduction), (<- JR.sub l_cellWidth ((<- JR.mul l_widthReduction (JV.int 2)))), (<- JR.sub l_cellHeight ((<- JR.mul l_heightReduction (JV.int 2))))])
                                        if JR.truth (<- JR.cor (<- JR.ne l_increaseWidth (JV.int 0)) (do pure (<- JR.ne l_increaseHeight (JV.int 0)))) then
                                            JR.aset (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3 (<- JR.call (<- JR.callStatic "ImageUtil" "getInstance_0" #[]) "createBufferedImageAllowTranslate_5" #[(<- JR.aget (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3), (<- JR.add l_cellWidth l_increaseWidth), (<- JR.add l_cellHeight l_increaseHeight), (JV.bool false), (JV.bool true)])
                                            pure ()
                                        l_nameEnding := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.aget (<- JR.getField (<- JR.getField this "commonStrings") "DIRECTION_NAME") l_index2)]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")]) "appendint_1" #[l_index3]) "toString_0" #[])
                                        let _ := (<- JR.call l_visitor "visit_3" #[(<- JR.aget (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3), l_nameEnding, l_index])
                                        l_index3 := (JR.inc l_index3)
                                        pure ()
                                    pure ()
                                l_index2 := (JR.inc l_index2)
                                pure ()
                            pure ()
                        let mut l_imageUnifierProperties : JV := (<- JR.new "ImageUnifierProperties" #[])
                        let _ := (<- JR.call l_imageUnifierProperties "setRows_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[(JV.int 1)])])
                        let _ := (<- JR.call l_imageUnifierProperties "setColumns_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[l_columns])])
                        let mut l_imageUnifierCell : JV := (<- JR.new "ImageUnifierCell" #[(<- JR.add (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.sub l_cellWidth ((<- JR.mul (JV.int 2) l_widthReduction)))]) l_increaseWidth), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.add (<- JR.sub l_cellHeight ((<- JR.mul (JV.int 2) l_heightReduction))) l_increaseHeight)])])
                        let _ := (<- JR.call l_imageUnifierProperties "setImageUnifierCell_1" #[l_imageUnifierCell])
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Processing Rows from Cells for each Direction"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
                        if true then
                            let mut l_index2 : JV := (JR.asI (JV.int 0))
                            repeat
                                if !(JR.truth (<- JR.lt l_index2 l_rows)) then break
                                l_y := (JR.asI (<- JR.mul l_cellHeight l_index2))
                                let mut l_tempBufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_columns])
                                if true then
                                    let mut l_index3 : JV := (JR.asI (JV.int 0))
                                    repeat
                                        if !(JR.truth (<- JR.lt l_index3 l_columns)) then break
                                        JR.aset l_tempBufferedImageArray l_index3 (<- JR.aget (<- JR.aget l_generatedBufferedImageArray l_index2) l_index3)
                                        l_nameEnding := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.aget (<- JR.getField (<- JR.getField this "commonStrings") "DIRECTION_NAME") l_index2)]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")]) "appendint_1" #[(JV.int 1)]) "append_1" #[(<- JR.getField this "_ROW")]) "toString_0" #[])
                                        l_index3 := (JR.inc l_index3)
                                        pure ()
                                    pure ()
                                let mut l_generatedBufferedImage : JV := (<- JR.call (<- JR.callStatic "ImageUnifierUtil" "getInstance_0" #[]) "getImage_2" #[l_tempBufferedImageArray, l_imageUnifierProperties])
                                let _ := (<- JR.call l_visitor "visit_3" #[l_generatedBufferedImage, l_nameEnding, l_index])
                                l_index2 := (JR.inc l_index2)
                                pure ()
                            pure ()
                        pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SpriteSplitterUtil",
    javaName := "org.allbinary.media.image.SpriteSplitterUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonSeps", JV.null), ("commonStrings", JV.null), ("ANIMATIONS_LABELS", JV.null), ("DIRECTIONAL_ANIMATIONS", JV.null), ("HORIZONTAL_ANIMATIONS", JV.null), ("HORIZONTAL_SPRITE", JV.null), ("ROW_NAME", JV.null), ("_ROW", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_9", #["ImageProcessorInput", "int", "int", "int", "int", "int", "int", "String", "ImageProcessedVisitor"], false, m_process_9), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SpriteSplitterUtil


