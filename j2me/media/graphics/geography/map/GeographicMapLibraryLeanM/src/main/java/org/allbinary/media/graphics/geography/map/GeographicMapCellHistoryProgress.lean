-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellHistoryProgress

def jfields (this : JV) : JM JV := do
    JR.setField this "totalVisitedArray" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_INT_ARRAY")
    JR.setField this "geographicMapCellHistoryArray" (<- JR.getStatic "GeographicMapCellHistory" "NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "totalVisitedArray" (<- JR.newArray "I" 1 #[(<- JR.alen (<- JR.getField this "geographicMapCellHistoryArray"))])
    pure JV.null


def m_isAnyProgress_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isProgressing : JV := (JV.bool false)
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "geographicMapCellHistoryArray")))
    let mut l_currentTotalVisited : JV := (JR.asI (JV.int 0))
    let mut l_totalVisited : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_totalVisited := (JR.asI (<- JR.call (<- JR.aget (<- JR.getField this "geographicMapCellHistoryArray") l_index) "getTotalVisited_0" #[]))
            l_currentTotalVisited := (JR.asI (<- JR.aget (<- JR.getField this "totalVisitedArray") l_index))
            if JR.truth (<- JR.lt l_currentTotalVisited l_totalVisited) then
                l_isProgressing := (JV.bool true)
                JR.aset (<- JR.getField this "totalVisitedArray") l_index (JR.asI l_totalVisited)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_isProgressing


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellHistoryArray : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GeographicMapCellHistoryProgressBase" this #[]
    let _ <- jfields this
    JR.setField this "geographicMapCellHistoryArray" l_geographicMapCellHistoryArray
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellHistoryProgress",
    javaName := "org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgress",
    super := "GeographicMapCellHistoryProgressBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("totalVisitedArray", JV.null), ("geographicMapCellHistoryArray", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("isAnyProgress_0", #[], false, m_isAnyProgress_0), 
        ("jinit_1", #["GeographicMapCellHistoryArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellHistoryProgress


