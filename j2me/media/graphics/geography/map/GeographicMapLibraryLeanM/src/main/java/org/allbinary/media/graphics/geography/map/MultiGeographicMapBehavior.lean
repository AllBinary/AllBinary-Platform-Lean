-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MultiGeographicMapBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCellTypeAt_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_size : JV := (JR.asI (<- JR.alen l_geographicMapInterfaceArray))
    let mut l_cellType : JV := (<- JR.getStatic "GeographicMapCellType" "NULL_GEOGRAPHIC_MAP_CELL_TYPE")
    if true then
        let mut l_index : JV := (JR.asI l_size)
        repeat
            let jtemp1 : JV := (JR.dec l_index)
            l_index := jtemp1
            
            if !(JR.truth (<- JR.ge jtemp1 (JV.int 0))) then break
            l_cellType := (<- JR.call (<- JR.aget l_geographicMapInterfaceArray l_index) "getCellTypeAt_1" #[l_geographicMapCellPosition])
            JR.aset l_geographicMapCellTypeArray l_index l_cellType
            pure ()
        pure ()
    return l_geographicMapCellTypeArray


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MultiGeographicMapBehavior",
    javaName := "org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getCellTypeAt_3", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], false, m_getCellTypeAt_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultiGeographicMapBehavior


