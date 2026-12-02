-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicGeographicMapCellPositionFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tiledLayer : JV := (<- JR.getField this "tiledLayer")
    let mut l_columns : JV := (JR.asI (<- JR.call this "getColumns_0" #[]))
    let mut l_rows : JV := (JR.asI (<- JR.call this "getRows_0" #[]))
    let mut l_width : JV := (JR.asI (<- JR.call l_tiledLayer "getCellWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_tiledLayer "getCellHeight_0" #[]))
    if true then
        let mut l_column : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_column l_columns)) then break
            if true then
                let mut l_row : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_row l_rows)) then break
                    let _ := (<- JR.call this "createInstance_4" #[l_column, l_row, l_width, l_height])
                    l_row := (JR.inc l_row)
                    pure ()
                pure ()
            l_column := (JR.inc l_column)
            pure ()
        pure ()
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCelPositionFactoryInitVisitorInterface : JV := (JR.arg jargs 0)
    let mut l_tiledLayer : JV := (<- JR.getField this "tiledLayer")
    let mut l_columns : JV := (JR.asI (<- JR.call this "getColumns_0" #[]))
    let mut l_rows : JV := (JR.asI (<- JR.call this "getRows_0" #[]))
    try
        let mut l_cellPosition : JV := JV.null
        if true then
            let mut l_column : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_column l_columns)) then break
                if true then
                    let mut l_row : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_row l_rows)) then break
                        l_cellPosition := (<- JR.call this "getAt_2" #[l_column, l_row])
                        let _ := (<- JR.call l_geographicMapCelPositionFactoryInitVisitorInterface "visit_2" #[l_tiledLayer, l_cellPosition])
                        l_row := (JR.inc l_row)
                        pure ()
                    pure ()
                l_column := (JR.inc l_column)
                pure ()
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_OPEN")]) "appendint_1" #[l_rows]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_CLOSE")]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_OPEN")]) "appendint_1" #[l_columns]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_CLOSE")]) "toString_0" #[]), this, (JV.str "visit"), l_e])
            throw l_e
        else
            throw jex0
    pure JV.null


def m_getAt_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_i_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_i_row : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.aget (<- JR.aget (<- JR.getField this "geographicMapCellPositionArray") l_i_row) l_i_column)


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anotherMapGeographicMapCellPosition : JV := (JR.arg jargs 0)
    return (<- JR.call this "getAt_2" #[(<- JR.call l_anotherMapGeographicMapCellPosition "getColumn_0" #[]), (<- JR.call l_anotherMapGeographicMapCellPosition "getRow_0" #[])])


def m_createInstance_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_i_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_i_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    let mut l_cellPositionCanBeNull : JV := (<- JR.aget (<- JR.aget (<- JR.getField this "geographicMapCellPositionArray") l_i_row) l_i_column)
    if JR.truth (<- JR.eq l_cellPositionCanBeNull JV.null) then
        l_cellPositionCanBeNull := (<- JR.call (<- JR.getField this "geographicMapCellPositionFactoryInterface") "getInstance_7" #[(<- JR.getField this "geographicMapInterface"), l_i_column, l_i_row, (<- JR.getField this "columns"), (<- JR.getField this "rows"), l_width, l_height])
        JR.aset (<- JR.aget (<- JR.getField this "geographicMapCellPositionArray") l_i_row) l_i_column l_cellPositionCanBeNull
        pure ()
    return l_cellPositionCanBeNull


def m_getColumns_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "columns"))


def m_getRows_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "rows"))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "geographicMapInterface" l_geographicMapInterface
    JR.setField this "geographicMapCellPositionFactoryInterface" (<- JR.call (<- JR.getField this "geographicMapInterface") "getGeographicMapCellPositionFactoryInterface_0" #[])
    JR.setField this "tiledLayer" (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[])
    JR.setField this "columns" (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getColumns_0" #[]))
    JR.setField this "rows" (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getRows_0" #[]))
    JR.setField this "geographicMapCellPositionArray" (<- JR.newArray "L" 2 #[(<- JR.getField this "rows"), (<- JR.getField this "columns")])
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "BasicGeographicMapCellPositionFactory",
    javaName := "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("geographicMapCellPositionArray", JV.null), ("geographicMapInterface", JV.null), ("geographicMapCellPositionFactoryInterface", JV.null), ("columns", (JV.int 0)), ("rows", (JV.int 0)), ("tiledLayer", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("visit_1", #["GeographicMapCellPositionFactoryInitVisitorInterface"], false, m_visit_1), 
        ("getAt_2", #["int", "int"], false, m_getAt_2), 
        ("getInstance_1", #["GeographicMapCellPosition"], false, m_getInstance_1), 
        ("createInstance_4", #["int", "int", "int", "int"], false, m_createInstance_4), 
        ("getColumns_0", #[], false, m_getColumns_0), 
        ("getRows_0", #[], false, m_getRows_0), 
        ("jinit_1", #["BasicGeographicMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicGeographicMapCellPositionFactory


