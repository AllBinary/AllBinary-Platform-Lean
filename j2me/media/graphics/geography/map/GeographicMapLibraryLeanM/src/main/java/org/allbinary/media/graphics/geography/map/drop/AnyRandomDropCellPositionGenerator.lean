-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.drop
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AnyRandomDropCellPositionGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "list" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "geographicMapInterface" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterface : JV := (JR.arg jargs 1)
    JR.setField this "geographicMapInterface" l_geographicMapInterface
    let mut l_basicGeographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
    let mut l_randomFactory : JV := (<- JR.callStatic "MyRandomFactory" "getInstance_0" #[])
    let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_total : JV := (JR.asI (<- JR.mul (<- JR.call l_tiledLayer "getColumns_0" #[]) (<- JR.call l_tiledLayer "getRows_0" #[])))
    let mut l_randomColumn : JV := (JR.asI (JV.int 0))
    let mut l_randomRow : JV := (JR.asI (JV.int 0))
    let mut l_geographicMapCellPosition : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI l_total)
        repeat
            let jtemp2 : JV := (JR.dec l_index)
            l_index := jtemp2
            
            if !(JR.truth (<- JR.ge jtemp2 (JV.int 0))) then break
            l_randomColumn := (JR.asI (<- JR.call l_randomFactory "getAbsoluteNextInt_1" #[(<- JR.call l_tiledLayer "getColumns_0" #[])]))
            l_randomRow := (JR.asI (<- JR.call l_randomFactory "getAbsoluteNextInt_1" #[(<- JR.call l_tiledLayer "getRows_0" #[])]))
            l_geographicMapCellPosition := (<- JR.call l_basicGeographicMapCellPositionFactory "getAt_2" #[l_randomColumn, l_randomRow])
            if JR.truth (<- JR.callInherited this "AnyRandomDropCellPositionGenerator" "isDropAllowedAt_1" #[l_geographicMapCellPosition]) then
                let _ := (<- JR.call (<- JR.getField this "list") "add_1" #[l_geographicMapCellPosition])
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_processTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseDropCellPositionGenerator" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AnyRandomDropCellPositionGenerator",
    javaName := "org.allbinary.media.graphics.geography.map.drop.AnyRandomDropCellPositionGenerator",
    super := "BaseDropCellPositionGenerator",
    interfaces := #[],
    isInterface := false,
    fields := #[("list", JV.null), ("geographicMapInterface", JV.null)],
    statics := #[],
    methods := #[
        ("update_2", #["AllBinaryGameLayerManager", "BasicGeographicMap"], false, m_update_2), 
        ("processTick_1", #["AllBinaryLayerManager"], false, m_processTick_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AnyRandomDropCellPositionGenerator


