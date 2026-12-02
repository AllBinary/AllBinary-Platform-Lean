-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CompositeRTSFormInput

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSFormInput" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    let mut l_geographicMapCompositeInterface : JV := l_allBinaryGameLayerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "rtsFormInputArray")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") l_index) "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_processAtPoint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_point : JV := (JR.arg jargs 3)
    let mut l_scrollSelectionForm : JV := (<- JR.call l_rtsPlayerLayerInterface "getCurrentScrollSelectionForm_0" #[])
    let mut l_index : JV := (JR.asI (<- JR.call l_scrollSelectionForm "getSelectedIndexForPoint_1" #[l_point]))
    if JR.truth (<- JR.cand (<- JR.call this "isStickyItemSelected_0" #[]) (do pure (<- JR.eq l_associatedRtsLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])))) then
        if JR.truth (<- JR.le (<- JR.call this "getSelectedStickyItemIndex_0" #[]) (<- JR.aget (<- JR.getField this "itemIndex") (JV.int 0))) then
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 0)) "processAtPoint_4" #[l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.gt l_index (<- JR.aget (<- JR.getField this "itemIndex") (JV.int 0))) then
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 1)) "processAtPoint_4" #[l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point])
            pure ()
    pure JV.null


def m_processGameSpecific_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_item : JV := (JR.arg jargs 3)
    let mut l_index : JV := (JR.asI (JR.arg jargs 4))
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "CompositeRTSFormInput" "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "INDEX_LABEL") l_index) (JV.str " > ")) (<- JR.aget (<- JR.getField this "itemIndex") (JV.int 0))), this, (<- JR.getField l_commonStrings "PROCESS")])
    if JR.truth (<- JR.cand (<- JR.call this "isStickyItemSelected_0" #[]) (do pure (<- JR.eq l_associatedRtsLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])))) then
        if JR.truth (<- JR.le (<- JR.call this "getSelectedStickyItemIndex_0" #[]) (<- JR.aget (<- JR.getField this "itemIndex") (JV.int 0))) then
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 0)) "processGameSpecific_5" #[l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.gt l_index (<- JR.aget (<- JR.getField this "itemIndex") (JV.int 0))) then
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 1)) "processGameSpecific_5" #[l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index])
            pure ()
    pure JV.null


def m_processSticky_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_point : JV := (JR.arg jargs 3)
    return (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 0)) "processSticky_4" #[l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point])


def m_processStickyGameSpecific_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_item : JV := (JR.arg jargs 3)
    let mut l_index : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 0)) "processStickyGameSpecific_5" #[l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index])
    pure JV.null


def m_getSelectedStickyItemIndex_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 0)) "getSelectedStickyItemIndex_0" #[]))


def m_isStickyItemSelected_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 0)) "isStickyItemSelected_0" #[])


def m_setStickyItemSelected_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stickyItemSelected : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 0)) "setStickyItemSelected_1" #[l_stickyItemSelected])
    pure JV.null


def m_getSelectedStickyItem_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 0)) "getSelectedStickyItem_0" #[])


def m_setSelectedStickyItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedStickyItem : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "rtsFormInputArray") (JV.int 0)) "setSelectedStickyItem_1" #[l_selectedStickyItem])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_groupInterface : JV := (JR.arg jargs 0)
    let mut l_isPrimaryWaypointCreator : JV := (JR.arg jargs 1)
    let mut l_itemIndex : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "RTSFormInput" this #[l_groupInterface]
    let _ <- jfields this
    JR.setField this "itemIndex" l_itemIndex
    JR.setField this "isPrimaryWaypointCreator" l_isPrimaryWaypointCreator
    JR.setField this "rtsFormInputArray" (<- JR.newArray "L" 1 #[(JV.int 2)])
    JR.aset (<- JR.getField this "rtsFormInputArray") (JV.int 0) (<- JR.new "WaypointRTSFormInput" #[(<- JR.getInherited this "CompositeRTSFormInput" "groupInterfaceArray"), l_isPrimaryWaypointCreator])
    JR.aset (<- JR.getField this "rtsFormInputArray") (JV.int 1) (<- JR.new "UnitRTSFormInput" #[(<- JR.getInherited this "CompositeRTSFormInput" "groupInterfaceArray")])
    pure this

initialize JR.registerClass {
    name := "CompositeRTSFormInput",
    javaName := "org.allbinary.game.input.form.CompositeRTSFormInput",
    super := "RTSFormInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("rtsFormInputArray", JV.null), ("itemIndex", JV.null), ("isPrimaryWaypointCreator", (JV.bool false))],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("processAtPoint_4", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], false, m_processAtPoint_4), 
        ("processGameSpecific_5", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], false, m_processGameSpecific_5), 
        ("processSticky_4", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], false, m_processSticky_4), 
        ("processStickyGameSpecific_5", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], false, m_processStickyGameSpecific_5), 
        ("getSelectedStickyItemIndex_0", #[], false, m_getSelectedStickyItemIndex_0), 
        ("isStickyItemSelected_0", #[], false, m_isStickyItemSelected_0), 
        ("setStickyItemSelected_1", #["boolean"], false, m_setStickyItemSelected_1), 
        ("getSelectedStickyItem_0", #[], false, m_getSelectedStickyItem_0), 
        ("setSelectedStickyItem_1", #["ABCustomItem"], false, m_setSelectedStickyItem_1), 
        ("jinit_3", #["GroupArr", "boolean", "intArr"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CompositeRTSFormInput


