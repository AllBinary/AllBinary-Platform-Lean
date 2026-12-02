-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geological.resources
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeologicalGeographicMapCellPosition

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getGeologicalResource_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geologicalResource")


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_columns : JV := (JR.asI (JR.arg jargs 2))
    let mut l_rows : JV := (JR.asI (JR.arg jargs 3))
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_height : JV := (JR.asI (JR.arg jargs 5))
    let mut l_geologicalResource : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "GeographicMapCellPosition" this #[l_column, l_row, l_columns, l_rows, l_width, l_height]
    let _ <- jfields this
    JR.setField this "geologicalResource" l_geologicalResource
    pure this

initialize JR.registerClass {
    name := "GeologicalGeographicMapCellPosition",
    javaName := "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition",
    super := "GeographicMapCellPosition",
    interfaces := #[],
    isInterface := false,
    fields := #[("geologicalResource", JV.null)],
    statics := #[],
    methods := #[
        ("getGeologicalResource_0", #[], false, m_getGeologicalResource_0), 
        ("jinit_7", #["int", "int", "int", "int", "int", "int", "GeologicalResource"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeologicalGeographicMapCellPosition


