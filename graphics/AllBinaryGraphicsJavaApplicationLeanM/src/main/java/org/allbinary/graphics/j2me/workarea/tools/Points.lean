-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Points

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "pointVector") "clear_0" #[])
    pure JV.null


def m_getPoints_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "pointVector")


def m_addPoints_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "pointVector") "addAll2_1" #[l_vector])
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "pointVector") "size_0" #[]) (JV.int 1)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_getSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "pointVector") "size_0" #[]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "pointVector" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "Points",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.Points",
    super := "Object",
    interfaces := #["PointsInterface"],
    isInterface := false,
    fields := #[("pointVector", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("getPoints_0", #[], false, m_getPoints_0), 
        ("addPoints_1", #["BasicArrayList"], false, m_addPoints_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("getSize_0", #[], false, m_getSize_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Points


