-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellPositionEventUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "geographicMapCellPositionEventHandler" (<- JR.callStatic "GeographicMapCellPositionEventHandler" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPositionTracking : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "geographicMapCellPositionEvent") "setGeographicMapCellPosition_1" #[(<- JR.call l_geographicMapCellPositionTracking "getCurrentGeographicMapCellPosition_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "geographicMapCellPositionEventHandler") "fireEvent_1" #[(<- JR.getField this "geographicMapCellPositionEvent")])
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPositionTracking : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "geographicMapCellPositionEvent") "setGeographicMapCellPosition_1" #[(<- JR.call l_geographicMapCellPositionTracking "getCurrentGeographicMapCellPosition_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "geographicMapCellPositionEventHandler") "fireRemoveEvent_1" #[(<- JR.getField this "geographicMapCellPositionEvent")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "geographicMapCellPositionEvent" (<- JR.new "GeographicMapCellPositionEvent" #[l_anyType, (<- JR.getField (<- JR.callStatic "CellPositionFactory" "getInstance_0" #[]) "NONE")])
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellPositionEventUtil",
    javaName := "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("geographicMapCellPositionEvent", JV.null), ("geographicMapCellPositionEventHandler", JV.null)],
    statics := #[],
    methods := #[
        ("update_1", #["GeographicMapCellPositionTracking"], false, m_update_1), 
        ("remove_1", #["GeographicMapCellPositionTracking"], false, m_remove_1), 
        ("jinit_1", #["Any"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellPositionEventUtil


