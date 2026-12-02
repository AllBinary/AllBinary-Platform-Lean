-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageUnifierProperties

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.mul (<- JR.call (<- JR.call this "getColumns_0" #[]) "intValue_0" #[]) (<- JR.call (<- JR.call (<- JR.call this "getImageUnifierCell_0" #[]) "getWidth_0" #[]) "intValue_0" #[])))


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.mul (<- JR.call (<- JR.call this "getRows_0" #[]) "intValue_0" #[]) (<- JR.call (<- JR.call (<- JR.call this "getImageUnifierCell_0" #[]) "getHeight_0" #[]) "intValue_0" #[])))


def m_getRows_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rows")


def m_setRows_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rows : JV := (JR.arg jargs 0)
    JR.setField this "rows" l_rows
    pure JV.null


def m_getColumns_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "columns")


def m_setColumns_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_columns : JV := (JR.arg jargs 0)
    JR.setField this "columns" l_columns
    pure JV.null


def m_getImageUnifierCell_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageUnifierCell")


def m_setImageUnifierCell_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageUnifierCell : JV := (JR.arg jargs 0)
    JR.setField this "imageUnifierCell" l_imageUnifierCell
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierProperties",
    javaName := "org.allbinary.media.image.ImageUnifierProperties",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("rows", JV.null), ("columns", JV.null), ("imageUnifierCell", JV.null)],
    statics := #[],
    methods := #[
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("getRows_0", #[], false, m_getRows_0), 
        ("setRows_1", #["Integer"], false, m_setRows_1), 
        ("getColumns_0", #[], false, m_getColumns_0), 
        ("setColumns_1", #["Integer"], false, m_setColumns_1), 
        ("getImageUnifierCell_0", #[], false, m_getImageUnifierCell_0), 
        ("setImageUnifierCell_1", #["ImageUnifierCell"], false, m_setImageUnifierCell_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageUnifierProperties


