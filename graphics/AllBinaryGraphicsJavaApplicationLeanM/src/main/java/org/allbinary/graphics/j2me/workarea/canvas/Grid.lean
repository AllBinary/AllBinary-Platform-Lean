-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Grid

def jfields (this : JV) : JM JV := do
    JR.setField this "isGridOn" (JV.bool true)
    JR.setField this "isGridPossible" (JV.bool false)
    JR.setField this "zoom" (JR.asI (JV.int 3))
    JR.setField this "isChanged" (JV.bool true)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isGridOn_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isGridOn")


def m_isGridPossible_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isGridPossible")


def m_getGrid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "grid")


def m_getZoom_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "zoom"))


def m_showGrid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "isGridOn" l_value
    pure JV.null


def m_setZoom_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_zoom : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "zoom" (JR.asI l_zoom)
    if JR.truth (<- JR.lt (<- JR.getField this "zoom") (JV.int 1)) then
        l_zoom := (JR.asI (JV.int 1))
        pure ()
    JR.setField this "isChanged" (JV.bool true)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_grid : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "grid" (<- JR.getField l_grid "grid")
    let _ := (<- JR.call this "showGrid_1" #[(<- JR.getField l_grid "isGridOn")])
    JR.setField this "isGridPossible" (<- JR.getField l_grid "isGridPossible")
    let _ := (<- JR.call this "setZoom_1" #[(<- JR.call l_grid "getZoom_0" #[])])
    pure this

initialize JR.registerClass {
    name := "Grid",
    javaName := "org.allbinary.graphics.j2me.workarea.canvas.Grid",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("grid", JV.null), ("isGridOn", (JV.bool false)), ("isGridPossible", (JV.bool false)), ("zoom", (JV.int 0)), ("isChanged", (JV.bool false))],
    statics := #[],
    methods := #[
        ("isGridOn_0", #[], false, m_isGridOn_0), 
        ("isGridPossible_0", #[], false, m_isGridPossible_0), 
        ("getGrid_0", #[], false, m_getGrid_0), 
        ("getZoom_0", #[], false, m_getZoom_0), 
        ("showGrid_1", #["boolean"], false, m_showGrid_1), 
        ("setZoom_1", #["int"], false, m_setZoom_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Grid"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Grid


