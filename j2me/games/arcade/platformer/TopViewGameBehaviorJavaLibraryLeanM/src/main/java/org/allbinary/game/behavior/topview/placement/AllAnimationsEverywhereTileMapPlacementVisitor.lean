-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview.placement
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllAnimationsEverywhereTileMapPlacementVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lastMap : JV := (JR.arg jargs 0)
    let mut l_mapData : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asI (<- JR.alen l_mapData))
    let mut l_size2 : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.aget l_mapData (JV.int 0))) (JV.int 7)))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 l_size2)) then break
                    JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 1)
                    JR.aset (<- JR.aget l_mapData l_index) (<- JR.add l_index2 (JV.int 1)) (JV.int 17)
                    JR.aset (<- JR.aget l_mapData l_index) (<- JR.add l_index2 (JV.int 2)) (JV.int 33)
                    JR.aset (<- JR.aget l_mapData l_index) (<- JR.add l_index2 (JV.int 3)) (JV.int 49)
                    JR.aset (<- JR.aget l_mapData l_index) (<- JR.add l_index2 (JV.int 4)) (JV.int 65)
                    JR.aset (<- JR.aget l_mapData l_index) (<- JR.add l_index2 (JV.int 5)) (JV.int 81)
                    JR.aset (<- JR.aget l_mapData l_index) (<- JR.add l_index2 (JV.int 6)) (JV.int 97)
                    l_index2 := (JR.castLike l_index2 (<- JR.add l_index2 (JV.int 7)))
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TileMapPlacementVisitor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AllAnimationsEverywhereTileMapPlacementVisitor",
    javaName := "org.allbinary.game.behavior.topview.placement.AllAnimationsEverywhereTileMapPlacementVisitor",
    super := "TileMapPlacementVisitor",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("visit_2", #["TiledMap", "intArrArr"], false, m_visit_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllAnimationsEverywhereTileMapPlacementVisitor


