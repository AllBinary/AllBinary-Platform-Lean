-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSFormInput

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "groupCommonFactory" (<- JR.callStatic "GroupCommonFactory" "getInstance_0" #[])
    JR.setField this "hashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    JR.setField this "newUnconstructedRTSLayerInterfaceArray" (<- JR.newArray "L" 1 #[(JV.int 7)])
    JR.setField this "selectedGeographicCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "selectedStickyItem" (<- JR.callStatic "ABCustomItem" "getNullInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    pure JV.null


def m_processAtPoint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_point : JV := (JR.arg jargs 3)
    let mut l_index : JV := (JR.asI (<- JR.call this "getIndexAt_2" #[l_rtsPlayerLayerInterface, l_point]))
    if JR.truth (<- JR.lt l_index (JV.int 0)) then
        return JV.null
    let mut l_scrollSelectionForm : JV := (<- JR.call l_rtsPlayerLayerInterface "getCurrentScrollSelectionForm_0" #[])
    let mut l_item : JV := (<- JR.call l_scrollSelectionForm "get_1" #[l_index])
    if JR.truth (<- JR.eq l_item JV.null) then
        return JV.null
    let _ := (<- JR.call this "processGameSpecific_5" #[l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index])
    pure JV.null


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "setAllBinaryGameLayerManager_1" #[l_layerManager])
    pure JV.null


def m_processGameSpecific_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_item : JV := (JR.arg jargs 3)
    let mut l_index : JV := (JR.asI (JR.arg jargs 4))
    pure JV.null


def m_processSticky_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_point : JV := (JR.arg jargs 3)
    let mut l_index : JV := (JR.asI (<- JR.call this "getIndexAt_2" #[l_rtsPlayerLayerInterface, l_point]))
    if JR.truth (<- JR.lt l_index (JV.int 0)) then
        return (JV.bool false)
    let mut l_scrollSelectionForm : JV := (<- JR.call l_rtsPlayerLayerInterface "getCurrentScrollSelectionForm_0" #[])
    let mut l_item : JV := (<- JR.call l_scrollSelectionForm "get_1" #[l_index])
    if JR.truth (<- JR.eq l_item JV.null) then
        return (JV.bool false)
    let _ := (<- JR.call this "processStickyGameSpecific_5" #[l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index])
    return (JV.bool true)


def m_processStickyGameSpecific_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_item : JV := (JR.arg jargs 3)
    let mut l_index : JV := (JR.asI (JR.arg jargs 4))
    pure JV.null


def m_getItemAt_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Point: ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_point])]) "toString_0" #[]), this, (JV.str "getItemAt")])
    let mut l_scrollSelectionForm : JV := (<- JR.call l_rtsPlayerLayerInterface "getCurrentScrollSelectionForm_0" #[])
    return (<- JR.call l_scrollSelectionForm "getSelectedItem_1" #[l_point])


def m_getIndexAt_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Point: ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_point])]) "toString_0" #[]), this, (JV.str "getItemAt")])
    let mut l_scrollSelectionForm : JV := (<- JR.call l_rtsPlayerLayerInterface "getCurrentScrollSelectionForm_0" #[])
    return (JR.asI (<- JR.call l_scrollSelectionForm "getSelectedIndexForPoint_1" #[l_point]))


def m_getInstance_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    let mut l_aItem : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_item : JV := l_aItem
    let mut l_layerInterfaceFactoryInterface : JV := (<- JR.call l_item "getLayerInterfaceFactoryInterface_0" #[])
    let mut l_cellPoint : JV := (<- JR.call l_geographicMapCellPosition "getPoint_0" #[])
    if JR.truth (<- JR.ne l_layerInterfaceFactoryInterface JV.null) then
        let _ := (<- JR.call (<- JR.getField this "hashtable") "put_2" #[(<- JR.getStatic "AllBinaryGameLayerManager" "ID"), l_layerManager])
        return (<- JR.call l_layerInterfaceFactoryInterface "getNextInstance_4" #[(<- JR.call this "getHashtable_0" #[]), (<- JR.call l_cellPoint "getX_0" #[]), (<- JR.call l_cellPoint "getY_0" #[]), (<- JR.call l_cellPoint "getZ_0" #[])])
    return (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])


def m_getSelectedGeographicCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selectedGeographicCellPosition")


def m_setSelectedGeographicCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedGeographicCellPosition : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Selected GeographicMapCellPosition: ")]) "append_1" #[(<- JR.call l_selectedGeographicCellPosition "toString_0" #[])]) "toString_0" #[]), this, (JV.str "setSelectedGeographicCellPosition")])
    JR.setField this "selectedGeographicCellPosition" l_selectedGeographicCellPosition
    pure JV.null


def m_isStickyItemSelected_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "stickyItemSelected")


def m_setStickyItemSelected_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stickyItemSelected : JV := (JR.arg jargs 0)
    JR.setField this "stickyItemSelected" l_stickyItemSelected
    pure JV.null


def m_getSelectedStickyItem_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selectedStickyItem")


def m_setSelectedStickyItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedStickyItem : JV := (JR.arg jargs 0)
    JR.setField this "selectedStickyItem" l_selectedStickyItem
    pure JV.null


def m_getSelectedStickyItemIndex_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "selectedStickyItemIndex"))


def m_setSelectedStickyItemIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedStickyItemIndex : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "selectedStickyItemIndex" (JR.asI l_selectedStickyItemIndex)
    pure JV.null


def m_getHashtable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "hashtable")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_groupInterfaceArray : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "newUnconstructedRTSLayerInterfaceArray")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            JR.aset (<- JR.getField this "newUnconstructedRTSLayerInterfaceArray") l_index (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField this "groupInterfaceArray" l_groupInterfaceArray
    let _ := (<- JR.call (<- JR.getField this "hashtable") "put_2" #[(<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "NAME"), (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "DOWN")])
    if JR.truth (<- JR.ne l_groupInterfaceArray JV.null) then
        let _ := (<- JR.call (<- JR.getField this "hashtable") "put_2" #[(<- JR.getField (<- JR.getField this "groupCommonFactory") "ID"), l_groupInterfaceArray])
        pure ()
    pure this

initialize JR.registerClass {
    name := "RTSFormInput",
    javaName := "org.allbinary.game.input.form.RTSFormInput",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("groupCommonFactory", JV.null), ("hashtable", JV.null), ("newUnconstructedRTSLayerInterfaceArray", JV.null), ("groupInterfaceArray", JV.null), ("selectedGeographicCellPosition", JV.null), ("stickyItemSelected", (JV.bool false)), ("selectedStickyItemIndex", (JV.int 0)), ("selectedStickyItem", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("processAtPoint_4", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], false, m_processAtPoint_4), 
        ("process_1", #["AllBinaryLayerManager"], false, m_process_1), 
        ("processGameSpecific_5", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], false, m_processGameSpecific_5), 
        ("processSticky_4", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], false, m_processSticky_4), 
        ("processStickyGameSpecific_5", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], false, m_processStickyGameSpecific_5), 
        ("getItemAt_2", #["RTSPlayerLayerInterface", "GPoint"], false, m_getItemAt_2), 
        ("getIndexAt_2", #["RTSPlayerLayerInterface", "GPoint"], false, m_getIndexAt_2), 
        ("getInstance_3", #["AllBinaryLayerManager", "ABCustomItem", "GeographicMapCellPosition"], false, m_getInstance_3), 
        ("getSelectedGeographicCellPosition_0", #[], false, m_getSelectedGeographicCellPosition_0), 
        ("setSelectedGeographicCellPosition_1", #["GeographicMapCellPosition"], false, m_setSelectedGeographicCellPosition_1), 
        ("isStickyItemSelected_0", #[], false, m_isStickyItemSelected_0), 
        ("setStickyItemSelected_1", #["boolean"], false, m_setStickyItemSelected_1), 
        ("getSelectedStickyItem_0", #[], false, m_getSelectedStickyItem_0), 
        ("setSelectedStickyItem_1", #["ABCustomItem"], false, m_setSelectedStickyItem_1), 
        ("getSelectedStickyItemIndex_0", #[], false, m_getSelectedStickyItemIndex_0), 
        ("setSelectedStickyItemIndex_1", #["int"], false, m_setSelectedStickyItemIndex_1), 
        ("getHashtable_0", #[], false, m_getHashtable_0), 
        ("jinit_1", #["GroupArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSFormInput


