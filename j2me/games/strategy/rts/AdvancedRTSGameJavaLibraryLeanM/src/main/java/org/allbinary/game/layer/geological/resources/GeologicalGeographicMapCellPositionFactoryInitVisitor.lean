-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geological.resources
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeologicalGeographicMapCellPositionFactoryInitVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tiledLayer : JV := (JR.arg jargs 0)
    let mut l_cellPosition : JV := (JR.arg jargs 1)
    let mut l_geologicalGeographicMapCellPosition : JV := (l_cellPosition)
    let _ := (<- JR.call (<- JR.call l_geologicalGeographicMapCellPosition "getGeologicalResource_0" #[]) "init_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GeologicalGeographicMapCellPositionFactoryInitVisitor",
    javaName := "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactoryInitVisitor",
    super := "Object",
    interfaces := #["GeographicMapCellPositionFactoryInitVisitorInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("visit_2", #["AllBinaryTiledLayer", "GeographicMapCellPosition"], false, m_visit_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeologicalGeographicMapCellPositionFactoryInitVisitor


