-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicGeographicMapUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BasicGeographicMapUtil" "instance" (<- JR.new "BasicGeographicMapUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BasicGeographicMapUtil" "instance")


def m_getBorderingRow_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_direction : JV := (JR.asI (JR.arg jargs 0))
    let mut l_oldGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_LOCATION_CHANGE : JV := (JR.asI (JV.int 1))
    let jsw0 : JV := l_direction
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.int 0)] then
            jfall0 := true
            return (JR.asI (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.int 1)] then
            jfall0 := true
            return (JR.asI (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.int 2)] then
            jfall0 := true
            return (JR.asI (<- JR.add (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]) l_LOCATION_CHANGE))
        if jfall0 || JR.caseOf jsw0 #[(JV.int 3)] then
            jfall0 := true
            return (JR.asI (<- JR.sub (<- JR.call l_oldGeographicMapCellPosition "getRow_0" #[]) l_LOCATION_CHANGE))
        if jfall0 || !(JR.caseOf jsw0 #[(JV.int 0), (JV.int 1), (JV.int 2), (JV.int 3)]) then
            jfall0 := true
            throw (<- JR.new "Exception" #[(JV.str "Only Four Directions")])
        break
    pure JV.null


def m_getBorderingColumn_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_direction : JV := (JR.asI (JR.arg jargs 0))
    let mut l_oldGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_LOCATION_CHANGE : JV := (JR.asI (JV.int 1))
    let jsw1 : JV := l_direction
    let mut jfall1 := false
    repeat
        if jfall1 || JR.caseOf jsw1 #[(JV.int 0)] then
            jfall1 := true
            return (JR.asI (<- JR.sub (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]) l_LOCATION_CHANGE))
        if jfall1 || JR.caseOf jsw1 #[(JV.int 1)] then
            jfall1 := true
            return (JR.asI (<- JR.add (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]) l_LOCATION_CHANGE))
        if jfall1 || JR.caseOf jsw1 #[(JV.int 2)] then
            jfall1 := true
            return (JR.asI (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]))
        if jfall1 || JR.caseOf jsw1 #[(JV.int 3)] then
            jfall1 := true
            return (JR.asI (<- JR.call l_oldGeographicMapCellPosition "getColumn_0" #[]))
        if jfall1 || !(JR.caseOf jsw1 #[(JV.int 0), (JV.int 1), (JV.int 2), (JV.int 3)]) then
            jfall1 := true
            throw (<- JR.new "Exception" #[(JV.str "Only Four Directions")])
        break
    pure JV.null


def m_isSameCellPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_toGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_fromColumn : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_fromRow : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getRow_0" #[]))
    let mut l_goColumn : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_goRow : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getRow_0" #[]))
    if JR.truth (<- JR.cand (<- JR.eq l_fromColumn l_goColumn) (do pure (<- JR.eq l_fromRow l_goRow))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_createAllBinaryTiledLayerArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_tiledLayerArray : JV := (<- JR.newArray "L" 1 #[(<- JR.alen l_geographicMapInterfaceArray)])
    return (<- JR.call this "getAllBinaryTiledLayerArray_3" #[l_geographicMapInterfaceArray, l_tiledLayerArray, (JV.int 0)])


def m_getAllBinaryTiledLayerArray_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_tiledLayerArray : JV := (JR.arg jargs 1)
    let mut l_startIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_geographicMapInterface : JV := JV.null
    let mut l_size : JV := (JR.asI (<- JR.alen l_geographicMapInterfaceArray))
    let mut l_count : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.add l_size l_startIndex))
        repeat
            let jtemp2 : JV := (JR.dec l_index)
            l_index := jtemp2
            
            if !(JR.truth (<- JR.ge jtemp2 l_startIndex)) then break
            l_geographicMapInterface := (<- JR.aget l_geographicMapInterfaceArray l_index)
            let jtemp1 : JV := l_count
            l_count := (JR.inc jtemp1)
            JR.aset l_tiledLayerArray jtemp1 (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
            pure ()
        pure ()
    return l_tiledLayerArray


def m_move_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    let mut l_geographicMapInterface : JV := JV.null
    let mut l_size : JV := (JR.asI (<- JR.alen l_geographicMapInterfaceArray))
    if true then
        let mut l_index : JV := (JR.asI l_size)
        repeat
            let jtemp4 : JV := (JR.dec l_index)
            l_index := jtemp4
            
            if !(JR.truth (<- JR.ge jtemp4 (JV.int 0))) then break
            l_geographicMapInterface := (<- JR.aget l_geographicMapInterfaceArray l_index)
            let _ := (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "moveDXY_2" #[l_dx, l_dy])
            pure ()
        pure ()
    pure JV.null


def m_setPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_geographicMapInterface : JV := JV.null
    let mut l_size : JV := (JR.asI (<- JR.alen l_geographicMapInterfaceArray))
    if true then
        let mut l_index : JV := (JR.asI l_size)
        repeat
            let jtemp7 : JV := (JR.dec l_index)
            l_index := jtemp7
            
            if !(JR.truth (<- JR.ge jtemp7 (JV.int 0))) then break
            l_geographicMapInterface := (<- JR.aget l_geographicMapInterfaceArray l_index)
            let _ := (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "setPosition_3" #[l_x, l_y, (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "getZP_0" #[])])
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicGeographicMapUtil",
    javaName := "org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getBorderingRow_2", #["int", "GeographicMapCellPosition"], false, m_getBorderingRow_2), 
        ("getBorderingColumn_2", #["int", "GeographicMapCellPosition"], false, m_getBorderingColumn_2), 
        ("isSameCellPosition_2", #["GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_isSameCellPosition_2), 
        ("createAllBinaryTiledLayerArray_1", #["BasicGeographicMapArr"], false, m_createAllBinaryTiledLayerArray_1), 
        ("getAllBinaryTiledLayerArray_3", #["BasicGeographicMapArr", "LayerArr", "int"], false, m_getAllBinaryTiledLayerArray_3), 
        ("move_3", #["BasicGeographicMapArr", "int", "int"], false, m_move_3), 
        ("setPosition_3", #["BasicGeographicMapArr", "int", "int"], false, m_setPosition_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicGeographicMapUtil


