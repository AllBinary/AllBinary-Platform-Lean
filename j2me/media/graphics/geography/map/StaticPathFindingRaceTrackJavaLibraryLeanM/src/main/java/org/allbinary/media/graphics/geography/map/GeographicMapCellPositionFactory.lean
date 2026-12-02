-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellPositionFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GeographicMapCellPositionFactory" "hashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_allBinaryTiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_geographicMapCellPositionFactoryCanBeNull : JV := (<- JR.call (<- JR.getStatic "GeographicMapCellPositionFactory" "hashtable") "get_1" #[(<- JR.call l_allBinaryTiledLayer "getDataId_0" #[])])
    if JR.truth (<- JR.eq l_geographicMapCellPositionFactoryCanBeNull JV.null) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Creating GeographicMapCellPositionFactory for TileLayer: ")]) "appendint_1" #[(<- JR.call (<- JR.call l_allBinaryTiledLayer "getDataId_0" #[]) "intValue_0" #[])]) "toString_0" #[]), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
        l_geographicMapCellPositionFactoryCanBeNull := (<- JR.new "BasicGeographicMapCellPositionFactory" #[l_geographicMapInterface])
        let _ := (<- JR.call (<- JR.getStatic "GeographicMapCellPositionFactory" "hashtable") "put_2" #[(<- JR.call l_allBinaryTiledLayer "getDataId_0" #[]), l_geographicMapCellPositionFactoryCanBeNull])
        return l_geographicMapCellPositionFactoryCanBeNull
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Reusing GeographicMapCellPositionFactory for TileLayer: ")]) "appendint_1" #[(<- JR.call (<- JR.call l_allBinaryTiledLayer "getDataId_0" #[]) "intValue_0" #[])]) "toString_0" #[]), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
        return l_geographicMapCellPositionFactoryCanBeNull
    pure JV.null


def m_getHashtable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GeographicMapCellPositionFactory" "hashtable")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GeographicMapCellPositionBaseFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellPositionFactory",
    javaName := "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactory",
    super := "GeographicMapCellPositionBaseFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("hashtable", JV.null)],
    methods := #[
        ("getInstance_1", #["BasicGeographicMap"], false, m_getInstance_1), 
        ("getHashtable_0", #[], true, m_getHashtable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellPositionFactory


