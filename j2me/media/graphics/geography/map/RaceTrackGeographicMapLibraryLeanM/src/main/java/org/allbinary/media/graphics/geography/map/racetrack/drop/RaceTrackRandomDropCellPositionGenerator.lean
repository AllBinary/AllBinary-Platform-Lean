-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack.drop
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackRandomDropCellPositionGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "myRandomFactory" (<- JR.callStatic "MyRandomFactory" "getInstance_0" #[])
    JR.setField this "cellsPerRowOrColumn" (JR.asI (JV.int 3))
    JR.setField this "totalCells" (JR.asI (<- JR.mul (<- JR.getField this "cellsPerRowOrColumn") (<- JR.getField this "cellsPerRowOrColumn")))
    JR.setField this "rowArray" (<- JR.arrayOf "I" #[(JV.int 0), (JV.int 1), (JV.int 2), (JV.int 0), (JV.int 1), (JV.int 2), (JV.int 0), (JV.int 1), (JV.int 2)])
    JR.setField this "columnArray" (<- JR.arrayOf "I" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 1), (JV.int 1), (JV.int 1), (JV.int 2), (JV.int 2), (JV.int 2)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RaceTrackRandomDropCellPositionGenerator" "SINGLETON" (<- JR.new "RaceTrackRandomDropCellPositionGenerator" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RaceTrackRandomDropCellPositionGenerator" "SINGLETON")


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterface : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "RaceTrackDropCellPositionGenerator" this "update_2" #[l_allBinaryGameLayerManager, l_geographicMapInterface])
    let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    JR.setField this "cellWidth" (JR.asI (<- JR.div (<- JR.call l_tiledLayer "getCellWidth_0" #[]) (<- JR.getField this "cellsPerRowOrColumn")))
    JR.setField this "cellHeight" (JR.asI (<- JR.div (<- JR.call l_tiledLayer "getCellHeight_0" #[]) (<- JR.getField this "cellsPerRowOrColumn")))
    pure JV.null


def m_drop_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getInherited this "RaceTrackRandomDropCellPositionGenerator" "list") "get_1" #[l_index])
    let mut l_point : JV := (<- JR.call l_geographicMapCellPosition "getPoint_0" #[])
    let mut l_randomCell : JV := (JR.asI (<- JR.call (<- JR.getField this "myRandomFactory") "getAbsoluteNextInt_1" #[(<- JR.getField this "totalCells")]))
    let mut l_row : JV := (JR.asI (<- JR.aget (<- JR.getField this "rowArray") l_randomCell))
    let mut l_column : JV := (JR.asI (<- JR.aget (<- JR.getField this "columnArray") l_randomCell))
    let mut l_x : JV := (JR.asI (<- JR.add (<- JR.call l_point "getX_0" #[]) ((<- JR.mul l_row (<- JR.getField this "cellWidth")))))
    let mut l_y : JV := (JR.asI (<- JR.add (<- JR.call l_point "getY_0" #[]) ((<- JR.mul l_column (<- JR.getField this "cellHeight")))))
    let mut l_pickedUpLayerInterfaceFactory : JV := (<- JR.call (<- JR.callStatic "DropLayerFactory" "getInstance_0" #[]) "getRandomInstance_0" #[])
    let mut l_tiledLayer : JV := (<- JR.call (<- JR.getInherited this "RaceTrackRandomDropCellPositionGenerator" "raceTrackGeographicMap") "getAllBinaryTiledLayer_0" #[])
    let mut l_pickupLayer : JV := (<- JR.call (<- JR.callStatic "PickupLayerCircularStaticPool" "getInstance_0" #[]) "getInstanceXYZ_4" #[l_pickedUpLayerInterfaceFactory, l_x, l_y, (<- JR.add (<- JR.call l_tiledLayer "getZP_0" #[]) (JV.int 3))])
    let _ := (<- JR.call l_pickupLayer "setTiledLayer_1" #[l_tiledLayer])
    let _ := (<- JR.call l_allBinaryLayerManager "append_1" #[l_pickupLayer])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "RaceTrackDropCellPositionGenerator" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RaceTrackRandomDropCellPositionGenerator",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator",
    super := "RaceTrackDropCellPositionGenerator",
    interfaces := #[],
    isInterface := false,
    fields := #[("myRandomFactory", JV.null), ("cellsPerRowOrColumn", (JV.int 0)), ("totalCells", (JV.int 0)), ("rowArray", JV.null), ("columnArray", JV.null), ("cellWidth", (JV.int 0)), ("cellHeight", (JV.int 0))],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("update_2", #["AllBinaryGameLayerManager", "BasicGeographicMap"], false, m_update_2), 
        ("drop_2", #["AllBinaryLayerManager", "int"], false, m_drop_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackRandomDropCellPositionGenerator


