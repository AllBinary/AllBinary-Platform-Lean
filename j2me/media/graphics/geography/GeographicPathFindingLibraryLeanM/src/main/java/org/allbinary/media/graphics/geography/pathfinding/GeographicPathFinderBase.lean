-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicPathFinderBase

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GeographicPathFinderBase" "NULL_GEOGRAPHIC_PATH_FINDER_BASE" (<- JR.new "GeographicPathFinderBase" #[])
    pure JV.null


def m_searchTotalPath_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "RuntimeException" #[])


def m_searchTotalPathN_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 2))
    let mut l_multipassState : JV := (JR.arg jargs 3)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GeographicPathFinderBase",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonStrings", JV.null)],
    statics := #[("NULL_GEOGRAPHIC_PATH_FINDER_BASE", JV.null)],
    methods := #[
        ("searchTotalPath_3", #["BasicArrayList", "BasicArrayList", "int"], false, m_searchTotalPath_3), 
        ("searchTotalPathN_4", #["BasicArrayList", "BasicArrayList", "int", "MultipassState"], false, m_searchTotalPathN_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicPathFinderBase


