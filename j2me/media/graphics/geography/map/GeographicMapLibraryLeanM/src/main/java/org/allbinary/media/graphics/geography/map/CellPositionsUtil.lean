-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CellPositionsUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "reusableSingleThreadedSurroundingList" (<- JR.new "BasicArrayListS" #[(JV.int 8)])
    JR.setField this "surroundArray" (<- JR.arrayOf "L" #[(<- JR.arrayOf "I" #[(JV.int (-1)), (JV.int (-1))]), (<- JR.arrayOf "I" #[(JV.int 0), (JV.int (-1))]), (<- JR.arrayOf "I" #[(JV.int 1), (JV.int (-1))]), (<- JR.arrayOf "I" #[(JV.int (-1)), (JV.int 1)]), (<- JR.arrayOf "I" #[(JV.int 0), (JV.int 1)]), (<- JR.arrayOf "I" #[(JV.int 1), (JV.int 1)]), (<- JR.arrayOf "I" #[(JV.int 1), (JV.int 0)]), (<- JR.arrayOf "I" #[(JV.int (-1)), (JV.int 0)])])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CellPositionsUtil" "instance" (<- JR.new "CellPositionsUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "CellPositionsUtil" "instance")


def m_getAll_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_topRightGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_columns : JV := (JR.asI (JR.arg jargs 2))
    let mut l_rows : JV := (JR.asI (JR.arg jargs 3))
    let mut l_reusableList : JV := (JR.arg jargs 4)
    let _ := (<- JR.call l_reusableList "clear_0" #[])
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
    let mut l_lastColumn : JV := (JR.asI (<- JR.add (<- JR.call l_topRightGeographicMapCellPosition "getColumn_0" #[]) l_columns))
    let mut l_lastRow : JV := (JR.asI (<- JR.add (<- JR.call l_topRightGeographicMapCellPosition "getRow_0" #[]) l_rows))
    if JR.truth (<- JR.cor ((<- JR.cand (<- JR.gt l_columns (JV.int 1)) (do pure (<- JR.gt l_lastColumn (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "getColumns_0" #[]))))) (do pure ((<- JR.cand (<- JR.gt l_rows (JV.int 1)) (do pure (<- JR.gt l_lastRow (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "getRows_0" #[]))))))) then
        return l_reusableList
    if true then
        let mut l_rowIndex : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_rowIndex l_rows)) then break
            if true then
                let mut l_columnIndex : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_columnIndex l_columns)) then break
                    let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.add (<- JR.call l_topRightGeographicMapCellPosition "getColumn_0" #[]) l_columnIndex), (<- JR.add (<- JR.call l_topRightGeographicMapCellPosition "getRow_0" #[]) l_rowIndex)])
                    let _ := (<- JR.call l_reusableList "add_1" #[l_geographicMapCellPosition])
                    l_columnIndex := (JR.inc l_columnIndex)
                    pure ()
                pure ()
            l_rowIndex := (JR.inc l_rowIndex)
            pure ()
        pure ()
    return l_reusableList


def m_getAllSurrounding_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_occupyList : JV := (JR.arg jargs 1)
    let mut l_reusableList : JV := (JR.arg jargs 2)
    let _ := (<- JR.call l_reusableList "clear_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_occupyList "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_layerGeographicMapCellPosition : JV := (<- JR.call l_occupyList "get_1" #[l_index])
            let mut l_surroundingGeographicMapCellPositionList : JV := (<- JR.call this "getAllSurroundingAt_3" #[l_geographicMapInterface, l_layerGeographicMapCellPosition, (<- JR.getField this "reusableSingleThreadedSurroundingList")])
            if true then
                let mut l_index2 : JV := (JR.asI (<- JR.sub (<- JR.call l_surroundingGeographicMapCellPositionList "size_0" #[]) (JV.int 1)))
                repeat
                    if !(JR.truth (<- JR.ge l_index2 (JV.int 0))) then break
                    let mut l_geographicMapCellPosition : JV := (<- JR.call l_surroundingGeographicMapCellPositionList "get_1" #[l_index2])
                    if JR.truth (<- JR.cand (JR.not (<- JR.call l_reusableList "contains_1" #[l_geographicMapCellPosition])) (do pure (JR.not (<- JR.call l_occupyList "contains_1" #[l_geographicMapCellPosition])))) then
                        let _ := (<- JR.call l_reusableList "add_1" #[l_geographicMapCellPosition])
                        pure ()
                    l_index2 := (JR.dec l_index2)
                    pure ()
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    return l_reusableList


def m_getAllSurroundingAt_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_layerGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_reusableSurroundingList : JV := (JR.arg jargs 2)
    let _ := (<- JR.call l_reusableSurroundingList "clear_0" #[])
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
    let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_row : JV := (JR.asI (JV.int 0))
    let mut l_column : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (JV.int 8))) then break
            l_column := (JR.asI (<- JR.add (<- JR.call l_layerGeographicMapCellPosition "getColumn_0" #[]) (<- JR.aget (<- JR.aget (<- JR.getField this "surroundArray") l_index) (JV.int 0))))
            l_row := (JR.asI (<- JR.add (<- JR.call l_layerGeographicMapCellPosition "getRow_0" #[]) (<- JR.aget (<- JR.aget (<- JR.getField this "surroundArray") l_index) (JV.int 1))))
            if JR.truth (<- JR.call l_tiledLayer "isOnTileLayer_2" #[l_column, l_row]) then
                let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[l_column, l_row])
                let _ := (<- JR.call l_reusableSurroundingList "add_1" #[l_geographicMapCellPosition])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_reusableSurroundingList


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CellPositionsUtil",
    javaName := "org.allbinary.media.graphics.geography.map.CellPositionsUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("reusableSingleThreadedSurroundingList", JV.null), ("surroundArray", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getAll_5", #["BasicGeographicMap", "GeographicMapCellPosition", "int", "int", "BasicArrayList"], false, m_getAll_5), 
        ("getAllSurrounding_3", #["BasicGeographicMap", "BasicArrayList", "BasicArrayList"], false, m_getAllSurrounding_3), 
        ("getAllSurroundingAt_3", #["BasicGeographicMap", "GeographicMapCellPosition", "BasicArrayList"], false, m_getAllSurroundingAt_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CellPositionsUtil


