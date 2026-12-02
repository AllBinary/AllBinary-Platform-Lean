-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SelectAdvancedRTSLayerVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_selectedLayer : JV := l_anyType
    if JR.truth (<- JR.cand (<- JR.ne l_selectedLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) (do pure (<- JR.eq (<- JR.call l_selectedLayer "getType_0" #[]) (<- JR.callStatic "BuildingLayer" "getStaticType_0" #[])))) then
        let mut l_rtsGameLayer : JV := l_selectedLayer
        let mut l_assignWaypointsUtil : JV := (<- JR.callStatic "AssignWaypointsUtil" "getInstance_0" #[])
        let mut l_list : JV := (<- JR.call (<- JR.getField this "selectedRTSLayersPlayerGameInput") "getSelectedBasicArrayList_0" #[])
        let mut l_currentRTSLayer : JV := JV.null
        let mut l_unitLayer : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                l_currentRTSLayer := (<- JR.call l_list "get_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call l_currentRTSLayer "getType_0" #[]) (<- JR.callStatic "UnitLayer" "getStaticType_0" #[])) then
                    l_unitLayer := l_currentRTSLayer
                    let _ := (<- JR.call l_unitLayer "setParentLayer_1" #[l_rtsGameLayer])
                    let _ := (<- JR.call l_assignWaypointsUtil "set_2" #[l_unitLayer, l_rtsGameLayer])
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedRTSLayersPlayerGameInput : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Visitor" this #[]
    let _ <- jfields this
    JR.setField this "selectedRTSLayersPlayerGameInput" l_selectedRTSLayersPlayerGameInput
    pure this

initialize JR.registerClass {
    name := "SelectAdvancedRTSLayerVisitor",
    javaName := "org.allbinary.game.input.SelectAdvancedRTSLayerVisitor",
    super := "Visitor",
    interfaces := #[],
    isInterface := false,
    fields := #[("selectedRTSLayersPlayerGameInput", JV.null)],
    statics := #[],
    methods := #[
        ("visit_1", #["Any"], false, m_visit_1), 
        ("jinit_1", #["SelectedRTSLayersPlayerGameInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SelectAdvancedRTSLayerVisitor


