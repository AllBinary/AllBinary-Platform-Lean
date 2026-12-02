-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellPosition

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getPoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "point")


def m_getMidPoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "midPoint")


def m_setMidPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_midPoint : JV := (JR.arg jargs 0)
    JR.setField this "midPoint" l_midPoint
    pure JV.null


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_columns : JV := (JR.asI (JR.arg jargs 2))
    let mut l_rows : JV := (JR.asI (JR.arg jargs 3))
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_height : JV := (JR.asI (JR.arg jargs 5))
    let _ <- JR.superInit "CellPosition" this #[l_column, l_row, l_columns, l_rows]
    let _ <- jfields this
    let mut l_x : JV := (JR.asI (<- JR.mul (<- JR.callInherited this "GeographicMapCellPosition" "getColumn_0" #[]) l_width))
    let mut l_y : JV := (JR.asI (<- JR.mul (<- JR.callInherited this "GeographicMapCellPosition" "getRow_0" #[]) l_height))
    let mut l_pointFactory : JV := (<- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "point" (<- JR.call l_pointFactory "createXY_2" #[l_x, l_y])
    JR.setField this "midPoint" (<- JR.call l_pointFactory "createXY_2" #[(<- JR.add l_x ((<- JR.shr l_width (JV.int 1)))), (<- JR.add l_y ((<- JR.shr l_height (JV.int 1))))])
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellPosition",
    javaName := "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition",
    super := "CellPosition",
    interfaces := #[],
    isInterface := false,
    fields := #[("point", JV.null), ("midPoint", JV.null)],
    statics := #[],
    methods := #[
        ("getPoint_0", #[], false, m_getPoint_0), 
        ("getMidPoint_0", #[], false, m_getMidPoint_0), 
        ("setMidPoint_1", #["GPoint"], false, m_setMidPoint_1), 
        ("jinit_6", #["int", "int", "int", "int", "int", "int"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellPosition


