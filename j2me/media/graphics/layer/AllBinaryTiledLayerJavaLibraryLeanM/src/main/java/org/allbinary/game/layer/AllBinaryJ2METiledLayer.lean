-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryJ2METiledLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "font2" (<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_PLAIN"), (JV.int 4)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "tiledLayerP") "paint_1" #[l_graphics])
    pure JV.null


def m_paintDebug_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.getField this "font2")])
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.getField this "debugColor")])
    let mut l_x : JV := (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getX_0" #[]))
    let mut l_y : JV := (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getY_0" #[]))
    let mut l_firstColumn : JV := (JR.asI (JV.int 0))
    let mut l_firstRow : JV := (JR.asI (JV.int 0))
    let mut l_totalColumns : JV := (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getColumns_0" #[]))
    let mut l_totalRows : JV := (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getRows_0" #[]))
    let mut l_x0 : JV := (JR.asI l_x)
    let mut l_tile : JV := (JR.asI (JV.int 0))
    let mut l_tileHeight : JV := (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getCellHeight_0" #[]))
    let mut l_tileWidth : JV := (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getCellWidth_0" #[]))
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_stringMaker : JV := (<- JR.new "StringMaker" #[])
    if true then
        let mut l_rowIndex : JV := (JR.asI l_firstRow)
        repeat
            if !(JR.truth (<- JR.lt l_rowIndex l_totalRows)) then break
            l_x := (JR.asI l_x0)
            if true then
                let mut l_columnIndex : JV := (JR.asI l_firstColumn)
                let mut jfor1 := true
                repeat
                    if !jfor1 then
                        l_columnIndex := (JR.inc l_columnIndex)
                        l_x := (JR.castLike l_x (<- JR.add l_x l_tileWidth))
                        pure ()
                    jfor1 := false
                    if !(JR.truth (<- JR.lt l_columnIndex l_totalColumns)) then break
                    l_tile := (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getCell_2" #[l_columnIndex, l_rowIndex]))
                    if JR.truth (<- JR.lt l_tile (JV.int 0)) then
                        l_tile := (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getAnimatedTile_1" #[l_tile]))
                        pure ()
                    if JR.truth (<- JR.eq l_tile (JV.int 0)) then
                        continue
                    l_tile := (JR.dec l_tile)
                    let _ := (<- JR.call l_stringMaker "delete_2" #[(JV.int 0), (<- JR.call l_stringMaker "length_0" #[])])
                    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringMaker "appendint_1" #[l_columnIndex]) "append_1" #[(<- JR.getField l_commonSeps "COMMA")]) "appendint_1" #[l_rowIndex]) "append_1" #[(<- JR.getField l_commonSeps "COLON")]) "appendint_1" #[l_tile]) "toString_0" #[]), (<- JR.add l_x (JV.int 5)), (<- JR.add l_y (JV.int 10)), (JV.int 0)])
                    pure ()
                pure ()
            l_rowIndex := (JR.inc l_rowIndex)
            l_y := (JR.castLike l_y (<- JR.add l_y l_tileHeight))
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "setFont_1" #[l_font])
    pure JV.null


def m_moveDXY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "tiledLayerP") "move_2" #[l_dx, l_dy])
    let _ := (<- JR.callSuper "AllBinaryTiledLayer" this "moveDXY_2" #[(JR.neg l_dx), (JR.neg l_dy)])
    pure JV.null


def m_setPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_z : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "tiledLayerP") "setPosition_2" #[l_x, l_y])
    let _ := (<- JR.callSuper "AllBinaryTiledLayer" this "setPosition_3" #[(JR.neg l_x), (JR.neg l_y), l_z])
    pure JV.null


def m_getTiledLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "tiledLayerP")


def m_getCellWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getCellWidth_0" #[]))


def m_getCellHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getCellHeight_0" #[]))


def m_getCell_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_col : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getCell_2" #[l_col, l_row]))


def m_getColumns_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getColumns_0" #[]))


def m_getRows_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getRows_0" #[]))


def m_setCell_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_col : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "tiledLayerP") "setCell_3" #[l_col, l_row, l_index])
    pure JV.null


def m_getAnimatedTile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationTileIndex : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayerP") "getAnimatedTile_1" #[l_animationTileIndex]))


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dataId : JV := (JR.arg jargs 0)
    let mut l_tiledLayer : JV := (JR.arg jargs 1)
    let mut l_mapTwoDArray : JV := (JR.arg jargs 2)
    let mut l_debugColor : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "AllBinaryTiledLayer" this #[l_dataId, (<- JR.call l_tiledLayer "getWidth_0" #[]), (<- JR.call l_tiledLayer "getHeight_0" #[]), (<- JR.call l_tiledLayer "getCellWidth_0" #[]), (<- JR.call l_tiledLayer "getCellHeight_0" #[])]
    let _ <- jfields this
    JR.setField this "tiledLayerP" l_tiledLayer
    JR.setField this "debugColor" (JR.asI l_debugColor)
    let _ := (<- JR.callInherited this "AllBinaryJ2METiledLayer" "setCells_1" #[l_mapTwoDArray])
    pure this

initialize JR.registerClass {
    name := "AllBinaryJ2METiledLayer",
    javaName := "org.allbinary.game.layer.AllBinaryJ2METiledLayer",
    super := "AllBinaryTiledLayer",
    interfaces := #[],
    isInterface := false,
    fields := #[("tiledLayerP", JV.null), ("debugColor", (JV.int 0)), ("font2", JV.null)],
    statics := #[],
    methods := #[
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("paintDebug_1", #["Graphics"], false, m_paintDebug_1), 
        ("moveDXY_2", #["int", "int"], false, m_moveDXY_2), 
        ("setPosition_3", #["int", "int", "int"], false, m_setPosition_3), 
        ("getTiledLayer_0", #[], false, m_getTiledLayer_0), 
        ("getCellWidth_0", #[], false, m_getCellWidth_0), 
        ("getCellHeight_0", #[], false, m_getCellHeight_0), 
        ("getCell_2", #["int", "int"], false, m_getCell_2), 
        ("getColumns_0", #[], false, m_getColumns_0), 
        ("getRows_0", #[], false, m_getRows_0), 
        ("setCell_3", #["int", "int", "int"], false, m_setCell_3), 
        ("getAnimatedTile_1", #["int"], false, m_getAnimatedTile_1), 
        ("jinit_4", #["Integer", "TiledLayer", "intArrArr", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryJ2METiledLayer


