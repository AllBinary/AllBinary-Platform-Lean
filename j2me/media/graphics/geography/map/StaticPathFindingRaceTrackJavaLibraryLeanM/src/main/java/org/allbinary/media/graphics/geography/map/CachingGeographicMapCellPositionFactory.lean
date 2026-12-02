-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CachingGeographicMapCellPositionFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createInstance_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_i_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_i_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    let mut l_hashtable : JV := (<- JR.callStatic "GeographicMapCellPositionFactory" "getHashtable_0" #[])
    let mut l_cellPositionKey : JV := (<- JR.callStatic "CellPosition" "toStringColRow_2" #[l_i_column, l_i_row])
    let mut l_cellPositionCanBeNull : JV := (<- JR.call l_hashtable "get_1" #[l_cellPositionKey])
    if JR.truth (<- JR.eq l_cellPositionCanBeNull JV.null) then
        l_cellPositionCanBeNull := (<- JR.call (<- JR.getInherited this "CachingGeographicMapCellPositionFactory" "geographicMapCellPositionFactoryInterface") "getInstance_7" #[(<- JR.getInherited this "CachingGeographicMapCellPositionFactory" "geographicMapInterface"), l_i_column, l_i_row, (<- JR.callInherited this "CachingGeographicMapCellPositionFactory" "getColumns_0" #[]), (<- JR.callInherited this "CachingGeographicMapCellPositionFactory" "getRows_0" #[]), l_width, l_height])
        JR.aset (<- JR.aget (<- JR.getInherited this "CachingGeographicMapCellPositionFactory" "geographicMapCellPositionArray") l_i_row) l_i_column l_cellPositionCanBeNull
        let _ := (<- JR.call l_hashtable "put_2" #[l_cellPositionKey, l_cellPositionCanBeNull])
        pure ()
    return l_cellPositionCanBeNull


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicGeographicMapCellPositionFactory" this #[l_geographicMapInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CachingGeographicMapCellPositionFactory",
    javaName := "org.allbinary.media.graphics.geography.map.CachingGeographicMapCellPositionFactory",
    super := "BasicGeographicMapCellPositionFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("createInstance_4", #["int", "int", "int", "int"], false, m_createInstance_4), 
        ("jinit_1", #["BasicGeographicMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CachingGeographicMapCellPositionFactory


