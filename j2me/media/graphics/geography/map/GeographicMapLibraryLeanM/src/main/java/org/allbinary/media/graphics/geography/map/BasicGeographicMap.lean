-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicGeographicMap

def jfields (this : JV) : JM JV := do
    JR.setField this "mathUtil" (<- JR.callStatic "MathUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BasicGeographicMap" "NULL_BASIC_GEOGRAPHIC_MAP_ARRAY" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null


def m_getCellPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_direction : JV := (JR.asI (JR.arg jargs 0))
    let mut l_oldGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let jsw0 : JV := l_direction
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.int 0)] then
            jfall0 := true
            return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[(<- JR.sub (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]) (JV.int 1)), (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[])])
        if jfall0 || JR.caseOf jsw0 #[(JV.int 1)] then
            jfall0 := true
            return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[(<- JR.add (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]) (JV.int 1)), (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[])])
        if jfall0 || JR.caseOf jsw0 #[(JV.int 2)] then
            jfall0 := true
            return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[(<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]), (<- JR.sub (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]) (JV.int 1))])
        if jfall0 || JR.caseOf jsw0 #[(JV.int 3)] then
            jfall0 := true
            return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[(<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]), (<- JR.add (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]) (JV.int 1))])
        if jfall0 || !(JR.caseOf jsw0 #[(JV.int 0), (JV.int 1), (JV.int 2), (JV.int 3)]) then
            jfall0 := true
            throw (<- JR.new "Exception" #[(JV.str "Only Four Directions")])
        break
    pure JV.null


def m_getCellPositionNoThrow_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_direction : JV := (JR.asI (JR.arg jargs 0))
    let mut l_oldGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let jsw1 : JV := l_direction
    let mut jfall1 := false
    repeat
        if jfall1 || JR.caseOf jsw1 #[(JV.int 0)] then
            jfall1 := true
            if JR.truth (<- JR.ge (<- JR.sub (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]) (JV.int 1)) (JV.int 0)) then
                return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[(<- JR.sub (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]) (JV.int 1)), (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[])])
            else
                return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
            pure ()
        if jfall1 || JR.caseOf jsw1 #[(JV.int 1)] then
            jfall1 := true
            if JR.truth (<- JR.lt (<- JR.add (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]) (JV.int 1)) (<- JR.call (<- JR.call this "getAllBinaryTiledLayer_0" #[]) "getColumns_0" #[])) then
                return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[(<- JR.add (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]) (JV.int 1)), (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[])])
            else
                return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
            pure ()
        if jfall1 || JR.caseOf jsw1 #[(JV.int 2)] then
            jfall1 := true
            if JR.truth (<- JR.ge (<- JR.sub (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]) (JV.int 1)) (JV.int 0)) then
                return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[(<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]), (<- JR.sub (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]) (JV.int 1))])
            else
                return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
            pure ()
        if jfall1 || JR.caseOf jsw1 #[(JV.int 3)] then
            jfall1 := true
            if JR.truth (<- JR.lt (<- JR.add (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]) (JV.int 1)) (<- JR.call (<- JR.call this "getAllBinaryTiledLayer_0" #[]) "getRows_0" #[])) then
                return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[(<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]), (<- JR.add (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]) (JV.int 1))])
            else
                return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
            pure ()
        if jfall1 || !(JR.caseOf jsw1 #[(JV.int 0), (JV.int 1), (JV.int 2), (JV.int 3)]) then
            jfall1 := true
            return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
        break
    pure JV.null


def m_isOfFourDirections_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_oldGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_newGeographicMapCellPosition : JV := (JR.arg jargs 1)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (JV.int 4))) then break
            if JR.truth (<- JR.eq l_newGeographicMapCellPosition (<- JR.call this "getCellPositionNoThrow_2" #[l_index, l_oldGeographicMapCellPosition])) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_getCellPositionAtXY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_allBinaryTiledLayer : JV := (<- JR.call this "getAllBinaryTiledLayer_0" #[])
    let mut l_i_column : JV := (JR.asI (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.div l_x (<- JR.call l_allBinaryTiledLayer "getCellHeight_0" #[]))]))
    let mut l_i_row : JV := (JR.asI (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.div l_y (<- JR.call l_allBinaryTiledLayer "getCellWidth_0" #[]))]))
    return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[l_i_column, l_i_row])


def m_getCellPositionAtXYNoThrow_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_allBinaryTiledLayer : JV := (<- JR.call this "getAllBinaryTiledLayer_0" #[])
    let mut l_i_column : JV := (JR.asI (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.div l_x (<- JR.call l_allBinaryTiledLayer "getCellHeight_0" #[]))]))
    let mut l_i_row : JV := (JR.asI (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.div l_y (<- JR.call l_allBinaryTiledLayer "getCellWidth_0" #[]))]))
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.call l_allBinaryTiledLayer "getColumns_0" #[]) l_i_column) (do pure (<- JR.gt (<- JR.call l_allBinaryTiledLayer "getRows_0" #[]) l_i_row))) then
        try
            return (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[l_i_column, l_i_row])
        catch jex0 =>
            if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
                let mut l_e : JV := jex0
                return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
            else
                throw jex0
        pure ()
    else
        return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    pure JV.null


def m_isOnMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_allBinaryTiledLayer : JV := (<- JR.call this "getAllBinaryTiledLayer_0" #[])
    let mut l_i_column : JV := (JR.asI (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]))
    let mut l_i_row : JV := (JR.asI (<- JR.call l_geographicMapCellPosition "getRow_0" #[]))
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.call l_allBinaryTiledLayer "getColumns_0" #[]) l_i_column) (do pure (<- JR.gt (<- JR.call l_allBinaryTiledLayer "getRows_0" #[]) l_i_row))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_getCellPositionAtNoThrow_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_geographicMapCellPositionList : JV := (JR.arg jargs 4)
    let _ := (<- JR.call l_geographicMapCellPositionList "clear_0" #[])
    let mut l_allBinaryTiledLayer : JV := (<- JR.call this "getAllBinaryTiledLayer_0" #[])
    let mut l_i_columnMin : JV := (JR.asI (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.div l_x (<- JR.call l_allBinaryTiledLayer "getCellHeight_0" #[]))]))
    let mut l_i_rowMin : JV := (JR.asI (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.div l_y (<- JR.call l_allBinaryTiledLayer "getCellWidth_0" #[]))]))
    let mut l_i_columnMax : JV := (JR.asI (<- JR.add (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.div l_x2 (<- JR.call l_allBinaryTiledLayer "getCellHeight_0" #[]))]) (JV.int 1)))
    let mut l_i_rowMax : JV := (JR.asI (<- JR.add (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.div l_y2 (<- JR.call l_allBinaryTiledLayer "getCellWidth_0" #[]))]) (JV.int 1)))
    if true then
        let mut l_columnIndex : JV := (JR.asI l_i_columnMin)
        repeat
            if !(JR.truth (<- JR.lt l_columnIndex l_i_columnMax)) then break
            if true then
                let mut l_rowIndex : JV := (JR.asI l_i_rowMin)
                repeat
                    if !(JR.truth (<- JR.lt l_rowIndex l_i_rowMax)) then break
                    if JR.truth (<- JR.cand (<- JR.gt (<- JR.call l_allBinaryTiledLayer "getColumns_0" #[]) l_columnIndex) (do pure (<- JR.gt (<- JR.call l_allBinaryTiledLayer "getRows_0" #[]) l_rowIndex))) then
                        let _ := (<- JR.call l_geographicMapCellPositionList "add_1" #[(<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getAt_2" #[l_columnIndex, l_rowIndex])])
                        pure ()
                    l_rowIndex := (JR.inc l_rowIndex)
                    pure ()
                pure ()
            l_columnIndex := (JR.inc l_columnIndex)
            pure ()
        pure ()
    return l_geographicMapCellPositionList


def m_getCellPositionsAt_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_currentCellPositionArray : JV := (JR.arg jargs 1)
    let mut l_cellPositionArray : JV := (JR.arg jargs 2)
    let mut l_hasChanged : JV := (JV.bool false)
    let mut l_size : JV := (JR.asI (<- JR.alen l_cellPositionArray))
    let mut l_size2 : JV := (JR.asI (<- JR.alen (<- JR.aget l_cellPositionArray (JV.int 0))))
    let mut l_xPortion : JV := (JR.asI (<- JR.div (<- JR.call l_layer "getXP_0" #[]) ((<- JR.sub l_size (JV.int 1)))))
    let mut l_yPortion : JV := (JR.asI (<- JR.div (<- JR.call l_layer "getYP_0" #[]) ((<- JR.sub l_size (JV.int 1)))))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 l_size2)) then break
                    let mut l_x : JV := (JR.asI (<- JR.mul l_xPortion l_index))
                    let mut l_y : JV := (JR.asI (<- JR.mul l_yPortion l_index))
                    JR.aset (<- JR.aget l_cellPositionArray l_index) l_index2 (<- JR.call this "getCellPositionAtXY_2" #[l_x, l_y])
                    if JR.truth (<- JR.ne (<- JR.aget (<- JR.aget l_currentCellPositionArray l_index) l_index2) (<- JR.aget (<- JR.aget l_cellPositionArray l_index) l_index2)) then
                        l_hasChanged := (JV.bool true)
                        pure ()
                    l_index2 := (JR.inc l_index2)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_hasChanged


def m_getCellTypeAtXY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_cellPosition : JV := (<- JR.call this "getCellPositionAtXY_2" #[l_x, l_y])
    return (<- JR.call this "getCellTypeAt_1" #[l_cellPosition])


def m_getGeographicMapCellPositionFactory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapCellPositionFactory")


def m_getGeographicMapCellPositionFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapCellPositionFactoryInterface")


def m_getGeographicMapCellTypeFactory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapCellTypeFactory_BasicGeographicMap")


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "SimpleGeographicMap" this "getId_0" #[])


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "SimpleGeographicMap" this "getName_0" #[])


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "SimpleGeographicMap" this "reset_0" #[])
    pure JV.null


def m_getAllBinaryTiledLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "SimpleGeographicMap" this "getAllBinaryTiledLayer_0" #[])


def m_getCellTypeFromMapCellTypeInt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellTypeId : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.callSuper "SimpleGeographicMap" this "getCellTypeFromMapCellTypeInt_1" #[l_cellTypeId]))


def m_getCellTypeAt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellPosition : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "SimpleGeographicMap" this "getCellTypeAt_1" #[l_cellPosition])


def m_getForegroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "SimpleGeographicMap" this "getForegroundBasicColor_0" #[])


def m_getBackgroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "SimpleGeographicMap" this "getBackgroundBasicColor_0" #[])


def jinit_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_cellTypeIdToGeographicMapCellType : JV := (JR.arg jargs 2)
    let mut l_tiledLayer : JV := (JR.arg jargs 3)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 4)
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 5)
    let mut l_geographicMapCellPositionFactoryInterface : JV := (JR.arg jargs 6)
    let mut l_geographicMapCellPositionBaseFactory : JV := (JR.arg jargs 7)
    let mut l_geographicMapCellTypeFactory : JV := (JR.arg jargs 8)
    let _ <- JR.superInit "SimpleGeographicMap" this #[l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor]
    let _ <- jfields this
    JR.setField this "geographicMapCellPositionFactoryInterface" l_geographicMapCellPositionFactoryInterface
    JR.setField this "geographicMapCellPositionFactory" (<- JR.call l_geographicMapCellPositionBaseFactory "getInstance_1" #[this])
    JR.setField this "geographicMapCellTypeFactory_BasicGeographicMap" l_geographicMapCellTypeFactory
    pure this

initialize JR.registerClass {
    name := "BasicGeographicMap",
    javaName := "org.allbinary.media.graphics.geography.map.BasicGeographicMap",
    super := "SimpleGeographicMap",
    interfaces := #["GeographicMapInterface"],
    isInterface := false,
    fields := #[("mathUtil", JV.null), ("geographicMapCellPositionFactory", JV.null), ("geographicMapCellPositionFactoryInterface", JV.null), ("geographicMapCellTypeFactory_BasicGeographicMap", JV.null)],
    statics := #[("NULL_BASIC_GEOGRAPHIC_MAP_ARRAY", JV.null)],
    methods := #[
        ("getCellPosition_2", #["int", "GeographicMapCellPosition"], false, m_getCellPosition_2), 
        ("getCellPositionNoThrow_2", #["int", "GeographicMapCellPosition"], false, m_getCellPositionNoThrow_2), 
        ("isOfFourDirections_2", #["GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_isOfFourDirections_2), 
        ("getCellPositionAtXY_2", #["int", "int"], false, m_getCellPositionAtXY_2), 
        ("getCellPositionAtXYNoThrow_2", #["int", "int"], false, m_getCellPositionAtXYNoThrow_2), 
        ("isOnMap_1", #["GeographicMapCellPosition"], false, m_isOnMap_1), 
        ("getCellPositionAtNoThrow_5", #["int", "int", "int", "int", "BasicArrayList"], false, m_getCellPositionAtNoThrow_5), 
        ("getCellPositionsAt_3", #["Layer", "GeographicMapCellPositionArrArr", "GeographicMapCellPositionArrArr"], false, m_getCellPositionsAt_3), 
        ("getCellTypeAtXY_2", #["int", "int"], false, m_getCellTypeAtXY_2), 
        ("getGeographicMapCellPositionFactory_0", #[], false, m_getGeographicMapCellPositionFactory_0), 
        ("getGeographicMapCellPositionFactoryInterface_0", #[], false, m_getGeographicMapCellPositionFactoryInterface_0), 
        ("getGeographicMapCellTypeFactory_0", #[], false, m_getGeographicMapCellTypeFactory_0), 
        ("getId_0", #[], false, m_getId_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("getAllBinaryTiledLayer_0", #[], false, m_getAllBinaryTiledLayer_0), 
        ("getCellTypeFromMapCellTypeInt_1", #["int"], false, m_getCellTypeFromMapCellTypeInt_1), 
        ("getCellTypeAt_1", #["GeographicMapCellPosition"], false, m_getCellTypeAt_1), 
        ("getForegroundBasicColor_0", #[], false, m_getForegroundBasicColor_0), 
        ("getBackgroundBasicColor_0", #[], false, m_getBackgroundBasicColor_0), 
        ("jinit_9", #["Integer", "String", "intArr", "AllBinaryTiledLayer", "BasicColor", "BasicColor", "GeographicMapCellPositionFactoryInterface", "GeographicMapCellPositionBaseFactory", "GeographicMapCellTypeFactory"], false, jinit_9)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicGeographicMap


