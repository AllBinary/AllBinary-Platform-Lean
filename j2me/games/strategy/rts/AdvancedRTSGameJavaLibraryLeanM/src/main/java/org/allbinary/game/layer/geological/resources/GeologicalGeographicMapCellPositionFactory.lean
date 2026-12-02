-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geological.resources
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeologicalGeographicMapCellPositionFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_i_column : JV := (JR.asI (JR.arg jargs 1))
    let mut l_i_row : JV := (JR.asI (JR.arg jargs 2))
    let mut l_columns : JV := (JR.asI (JR.arg jargs 3))
    let mut l_rows : JV := (JR.asI (JR.arg jargs 4))
    let mut l_width : JV := (JR.asI (JR.arg jargs 5))
    let mut l_height : JV := (JR.asI (JR.arg jargs 6))
    let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_resources : JV := (JR.asI (<- JR.add (<- JR.aget (<- JR.getField this "resourcePerMapCellType") (<- JR.call l_tiledLayer "getCell_2" #[l_i_column, l_i_row])) (<- JR.call (<- JR.callStatic "MyRandomFactory" "getInstance_0" #[]) "getAbsoluteNextInt_1" #[(JV.int 1000)])))
    return (<- JR.new "GeologicalGeographicMapCellPosition" #[l_i_column, l_i_row, l_columns, l_rows, l_width, l_height, (<- JR.new "GeologicalResource" #[l_resources])])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resourcePerMapCellType : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "resourcePerMapCellType" l_resourcePerMapCellType
    pure this

initialize JR.registerClass {
    name := "GeologicalGeographicMapCellPositionFactory",
    javaName := "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory",
    super := "Object",
    interfaces := #["GeographicMapCellPositionFactoryInterface"],
    isInterface := false,
    fields := #[("resourcePerMapCellType", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_7", #["BasicGeographicMap", "int", "int", "int", "int", "int", "int"], false, m_getInstance_7), 
        ("jinit_1", #["intArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeologicalGeographicMapCellPositionFactory


