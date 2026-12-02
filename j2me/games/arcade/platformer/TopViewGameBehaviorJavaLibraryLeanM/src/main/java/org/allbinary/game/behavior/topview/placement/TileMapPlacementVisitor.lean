-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview.placement
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TileMapPlacementVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lastMap : JV := (JR.arg jargs 0)
    let mut l_mapData : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TileMapPlacementVisitor",
    javaName := "org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("visit_2", #["TiledMap", "intArrArr"], false, m_visit_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TileMapPlacementVisitor


