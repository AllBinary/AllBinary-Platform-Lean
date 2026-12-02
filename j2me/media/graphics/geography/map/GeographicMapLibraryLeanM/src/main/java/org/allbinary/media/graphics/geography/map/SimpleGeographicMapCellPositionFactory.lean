-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SimpleGeographicMapCellPositionFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION" (<- JR.new "GeographicMapCellPosition" #[(JV.int (-1)), (JV.int (-1)), (JV.int (-1)), (JV.int (-1)), (JV.int (-1)), (JV.int (-1))])
    pure JV.null


def m_getInstance_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_i_column : JV := (JR.asI (JR.arg jargs 1))
    let mut l_i_row : JV := (JR.asI (JR.arg jargs 2))
    let mut l_columns : JV := (JR.asI (JR.arg jargs 3))
    let mut l_rows : JV := (JR.asI (JR.arg jargs 4))
    let mut l_width : JV := (JR.asI (JR.arg jargs 5))
    let mut l_height : JV := (JR.asI (JR.arg jargs 6))
    return (<- JR.new "GeographicMapCellPosition" #[l_i_column, l_i_row, l_columns, l_rows, l_width, l_height])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SimpleGeographicMapCellPositionFactory",
    javaName := "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory",
    super := "Object",
    interfaces := #["GeographicMapCellPositionFactoryInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_GEOGRAPHIC_MAP_CELL_POSITION", JV.null)],
    methods := #[
        ("getInstance_7", #["BasicGeographicMap", "int", "int", "int", "int", "int", "int"], false, m_getInstance_7), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SimpleGeographicMapCellPositionFactory


