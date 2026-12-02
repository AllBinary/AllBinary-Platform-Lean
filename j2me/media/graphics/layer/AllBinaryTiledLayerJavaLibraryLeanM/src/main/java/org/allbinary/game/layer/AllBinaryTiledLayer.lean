-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryTiledLayer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setCells_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mapTwoDArray : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Start: r: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.alen l_mapTwoDArray)])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " c: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.alen (<- JR.aget l_mapTwoDArray (JV.int 0)))])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " rows: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getRows_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " columns: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getColumns_0" #[])])
    let _ := (<- JR.call (<- JR.getInherited this "AllBinaryTiledLayer" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "setCells")])
    let mut l_rows : JV := (JR.asI (<- JR.call this "getRows_0" #[]))
    let mut l_columns : JV := (JR.asI (<- JR.call this "getColumns_0" #[]))
    if true then
        let mut l_col : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_col l_columns)) then break
            if true then
                let mut l_row : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_row l_rows)) then break
                    let _ := (<- JR.call this "setCell_3" #[l_col, l_row, (<- JR.aget (<- JR.aget l_mapTwoDArray l_row) l_col)])
                    l_row := (JR.inc l_row)
                    pure ()
                pure ()
            l_col := (JR.inc l_col)
            pure ()
        pure ()
    pure JV.null


def m_updateCells_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mapTwoDArray : JV := (JR.arg jargs 0)
    let mut l_fromTileId : JV := (JR.asI (JR.arg jargs 1))
    let mut l_toTileId : JV := (JR.asI (JR.arg jargs 2))
    let mut l_rows : JV := (JR.asI (<- JR.call this "getRows_0" #[]))
    let mut l_columns : JV := (JR.asI (<- JR.call this "getColumns_0" #[]))
    if true then
        let mut l_col : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_col l_columns)) then break
            if true then
                let mut l_row : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_row l_rows)) then break
                    if JR.truth (<- JR.eq l_fromTileId (<- JR.aget (<- JR.aget l_mapTwoDArray l_row) l_col)) then
                        JR.aset (<- JR.aget l_mapTwoDArray l_row) l_col l_toTileId
                        let _ := (<- JR.call this "setCell_3" #[l_col, l_row, (<- JR.aget (<- JR.aget l_mapTwoDArray l_row) l_col)])
                        pure ()
                    l_row := (JR.inc l_row)
                    pure ()
                pure ()
            l_col := (JR.inc l_col)
            pure ()
        pure ()
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callInherited this "AllBinaryTiledLayer" "getClass_0" #[]) "getName_0" #[])


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    pure JV.null


def m_paintThreed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    pure JV.null


def m_getX2_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.add (<- JR.getInherited this "AllBinaryTiledLayer" "x") (<- JR.callInherited this "AllBinaryTiledLayer" "getWidth_0" #[])))


def m_getY2_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.add (<- JR.getInherited this "AllBinaryTiledLayer" "y") (<- JR.callInherited this "AllBinaryTiledLayer" "getHeight_0" #[])))


def m_getZ2_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JR.toI ((<- JR.add (<- JR.getInherited this "AllBinaryTiledLayer" "z") (<- JR.callInherited this "AllBinaryTiledLayer" "getDepth_0" #[])))))


def m_getCellWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "cellWidth"))


def m_getCellHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "cellHeight"))


def m_getCell_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_col : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (JV.int (-1)))


def m_getColumns_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int (-1)))


def m_getRows_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int (-1)))


def m_setCell_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_col : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_tileIndex : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_getHalfWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "halfWidth"))


def m_getHalfHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "halfHeight"))


def m_getDataId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "dataId")


def m_getHalfCellWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "halfCellWidth"))


def m_getHalfCellHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "halfCellHeight"))


def m_isOnTileLayer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call this "getColumns_0" #[]) l_column) (do pure (<- JR.gt (<- JR.call this "getRows_0" #[]) l_row))) (do pure (<- JR.ge l_row (JV.int 0)))) (do pure (<- JR.ge l_column (JV.int 0)))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_getAnimatedTile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationTileIndex : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_animationTileIndex)


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dataId : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_cellWidth : JV := (JR.asI (JR.arg jargs 3))
    let mut l_cellHeight : JV := (JR.asI (JR.arg jargs 4))
    let _ <- JR.superInit "Layer" this #[(JV.int 0), (JV.int 0)]
    let _ <- jfields this
    JR.setField this "dataId" l_dataId
    let _ := (<- JR.callInherited this "AllBinaryTiledLayer" "setLayerWidth_1" #[l_width])
    let _ := (<- JR.callInherited this "AllBinaryTiledLayer" "setLayerHeight_1" #[l_height])
    let _ := (<- JR.callSuper "Layer" this "setPosition_3" #[(JV.int 0), (JV.int 0), (JV.int 0)])
    JR.setField this "cellWidth" (JR.asI l_cellWidth)
    JR.setField this "cellHeight" (JR.asI l_cellHeight)
    JR.setField this "halfWidth" (JR.asI ((<- JR.shr (<- JR.callInherited this "AllBinaryTiledLayer" "getWidth_0" #[]) (JV.int 1))))
    JR.setField this "halfHeight" (JR.asI ((<- JR.shr (<- JR.callInherited this "AllBinaryTiledLayer" "getHeight_0" #[]) (JV.int 1))))
    JR.setField this "halfCellWidth" (JR.asI ((<- JR.shr l_cellWidth (JV.int 1))))
    JR.setField this "halfCellHeight" (JR.asI ((<- JR.shr l_cellHeight (JV.int 1))))
    pure this

initialize JR.registerClass {
    name := "AllBinaryTiledLayer",
    javaName := "org.allbinary.game.layer.AllBinaryTiledLayer",
    super := "Layer",
    interfaces := #["NamedInterface", "PaintableInterface"],
    isInterface := false,
    fields := #[("cellWidth", (JV.int 0)), ("cellHeight", (JV.int 0)), ("halfWidth", (JV.int 0)), ("halfHeight", (JV.int 0)), ("halfCellWidth", (JV.int 0)), ("halfCellHeight", (JV.int 0)), ("dataId", JV.null)],
    statics := #[],
    methods := #[
        ("setCells_1", #["intArrArr"], false, m_setCells_1), 
        ("updateCells_3", #["intArrArr", "int", "int"], false, m_updateCells_3), 
        ("getName_0", #[], false, m_getName_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("paintThreed_1", #["Graphics"], false, m_paintThreed_1), 
        ("getX2_0", #[], false, m_getX2_0), 
        ("getY2_0", #[], false, m_getY2_0), 
        ("getZ2_0", #[], false, m_getZ2_0), 
        ("getCellWidth_0", #[], false, m_getCellWidth_0), 
        ("getCellHeight_0", #[], false, m_getCellHeight_0), 
        ("getCell_2", #["int", "int"], false, m_getCell_2), 
        ("getColumns_0", #[], false, m_getColumns_0), 
        ("getRows_0", #[], false, m_getRows_0), 
        ("setCell_3", #["int", "int", "int"], false, m_setCell_3), 
        ("getHalfWidth_0", #[], false, m_getHalfWidth_0), 
        ("getHalfHeight_0", #[], false, m_getHalfHeight_0), 
        ("getDataId_0", #[], false, m_getDataId_0), 
        ("getHalfCellWidth_0", #[], false, m_getHalfCellWidth_0), 
        ("getHalfCellHeight_0", #[], false, m_getHalfCellHeight_0), 
        ("isOnTileLayer_2", #["int", "int"], false, m_isOnTileLayer_2), 
        ("getAnimatedTile_1", #["int"], false, m_getAnimatedTile_1), 
        ("jinit_5", #["Integer", "int", "int", "int", "int"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryTiledLayer


