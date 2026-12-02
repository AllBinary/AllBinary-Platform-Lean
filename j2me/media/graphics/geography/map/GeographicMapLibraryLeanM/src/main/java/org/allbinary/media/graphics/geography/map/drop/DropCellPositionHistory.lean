-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.drop
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DropCellPositionHistory

def jfields (this : JV) : JM JV := do
    JR.setField this "cellPositionFactory" (<- JR.callStatic "CellPositionFactory" "getInstance_0" #[])
    JR.setField this "positionList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "layerList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "DropCellPositionHistory" "SINGLETON" (<- JR.new "DropCellPositionHistory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "DropCellPositionHistory" "SINGLETON")


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellPosition : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "positionList") "add_1" #[l_cellPosition])
    let _ := (<- JR.call (<- JR.getField this "layerList") "add_1" #[l_layerInterface])
    pure JV.null


def m_addAll_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (JR.arg jargs 1)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let _ := (<- JR.call this "add_2" #[(<- JR.call l_list "get_1" #[l_index]), l_layerInterface])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellPosition : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "positionList") "indexOf_1" #[l_cellPosition]))
    if JR.truth (<- JR.ge l_index (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "positionList") "removeAt_1" #[l_index])
        let _ := (<- JR.call (<- JR.getField this "layerList") "removeAt_1" #[l_index])
        pure ()
    pure JV.null


def m_removeAll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.ne l_index (JV.int (-1)))) then break
        l_index := (JR.asI (<- JR.call (<- JR.getField this "layerList") "indexOf_1" #[l_layerInterface]))
        if JR.truth (<- JR.ge l_index (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField this "positionList") "removeAt_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "layerList") "removeAt_1" #[l_index])
            pure ()
        pure ()
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "positionList") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "layerList") "clear_0" #[])
    pure JV.null


def m_isCellPositionWithDrop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellPosition : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "positionList") "contains_1" #[l_cellPosition])


def m_anyCellPositionWithDrop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            if JR.truth (<- JR.call this "isCellPositionWithDrop_1" #[(<- JR.call l_list "get_1" #[l_index])]) then
                return (JV.bool true)
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_getCellPositionWithDrop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let mut l_cellPosition : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            l_cellPosition := (<- JR.call l_list "get_1" #[l_index])
            if JR.truth (<- JR.call this "isCellPositionWithDrop_1" #[l_cellPosition]) then
                return l_cellPosition
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    return (<- JR.getField (<- JR.getField this "cellPositionFactory") "NONE")


def m_getLayerInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellPosition : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "positionList") "indexOf_1" #[l_cellPosition]))
    if JR.truth (<- JR.ge l_index (JV.int 0)) then
        return (<- JR.call (<- JR.getField this "layerList") "get_1" #[l_index])
    else
        return (<- JR.getStatic "AllBinaryLayer" "NULL_ALLBINARY_LAYER")
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DropCellPositionHistory",
    javaName := "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("cellPositionFactory", JV.null), ("positionList", JV.null), ("layerList", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("add_2", #["CellPosition", "AllBinaryLayer"], false, m_add_2), 
        ("addAll_2", #["BasicArrayList", "AllBinaryLayer"], false, m_addAll_2), 
        ("remove_1", #["CellPosition"], false, m_remove_1), 
        ("removeAll_1", #["AllBinaryLayer"], false, m_removeAll_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("isCellPositionWithDrop_1", #["CellPosition"], false, m_isCellPositionWithDrop_1), 
        ("anyCellPositionWithDrop_1", #["BasicArrayList"], false, m_anyCellPositionWithDrop_1), 
        ("getCellPositionWithDrop_1", #["BasicArrayList"], false, m_getCellPositionWithDrop_1), 
        ("getLayerInterface_1", #["CellPosition"], false, m_getLayerInterface_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DropCellPositionHistory


