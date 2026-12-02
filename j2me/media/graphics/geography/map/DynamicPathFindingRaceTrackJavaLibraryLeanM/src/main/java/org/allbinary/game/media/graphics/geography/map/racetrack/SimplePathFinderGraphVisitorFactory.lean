-- Generated Code Do Not Modify
-- package org.allbinary.game.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SimplePathFinderGraphVisitorFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    return (<- JR.new "BasePathFinderGraphVisitor" #[l_geographicMapInterface, (<- JR.getField this "edgeMinimum"), (<- JR.getField this "minPathWeight"), (<- JR.getField this "maxPathWeight")])


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_edgeMinimum : JV := (JR.asI (JR.arg jargs 0))
    let mut l_minPathWeight : JV := (JR.asI (JR.arg jargs 1))
    let mut l_maxPathWeight : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "PathFinderGraphVisitorFactoryBase" this #[]
    let _ <- jfields this
    JR.setField this "edgeMinimum" (JR.asI l_edgeMinimum)
    JR.setField this "minPathWeight" (JR.asI l_minPathWeight)
    JR.setField this "maxPathWeight" (JR.asI l_maxPathWeight)
    pure this

initialize JR.registerClass {
    name := "SimplePathFinderGraphVisitorFactory",
    javaName := "org.allbinary.game.media.graphics.geography.map.racetrack.SimplePathFinderGraphVisitorFactory",
    super := "PathFinderGraphVisitorFactoryBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("edgeMinimum", (JV.int 0)), ("minPathWeight", (JV.int 0)), ("maxPathWeight", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getInstance_1", #["BasicGeographicMap"], false, m_getInstance_1), 
        ("jinit_3", #["int", "int", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SimplePathFinderGraphVisitorFactory


