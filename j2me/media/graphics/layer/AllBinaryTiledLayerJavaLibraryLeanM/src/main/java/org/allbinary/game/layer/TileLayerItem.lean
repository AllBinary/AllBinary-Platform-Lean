-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TileLayerItem

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setOwner_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    pure JV.null


def m_getMinimumWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getWidth_0" #[]))


def m_getMinimumHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getHeight_0" #[]))


def m_getMinContentHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getHeight_0" #[]))


def m_getMinContentWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getWidth_0" #[]))


def m_getPrefContentHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getHeight_0" #[]))


def m_getPrefContentWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_height : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getWidth_0" #[]))


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "tiledLayer") "setPosition_3" #[l_x, l_y, (<- JR.call (<- JR.getField this "tiledLayer") "getZP_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "tiledLayer") "paint_1" #[l_graphics])
    pure JV.null


def m_paintUnselected_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_getLabel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "ABCustomItem" this "getLabel_0" #[])


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_tiledLayer : JV := (JR.arg jargs 1)
    let mut l_layout : JV := (JR.asI (JR.arg jargs 2))
    let mut l_altText : JV := (JR.arg jargs 3)
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 4)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "ABCustomItem" this #[l_label, l_backgroundBasicColor, l_foregroundBasicColor]
    let _ <- jfields this
    JR.setField this "tiledLayer" l_tiledLayer
    pure this

initialize JR.registerClass {
    name := "TileLayerItem",
    javaName := "org.allbinary.game.layer.TileLayerItem",
    super := "ABCustomItem",
    interfaces := #["ABCustomItemInterface"],
    isInterface := false,
    fields := #[("tiledLayer", JV.null)],
    statics := #[],
    methods := #[
        ("setOwner_1", #["Screen"], false, m_setOwner_1), 
        ("getMinimumWidth_0", #[], false, m_getMinimumWidth_0), 
        ("getMinimumHeight_0", #[], false, m_getMinimumHeight_0), 
        ("getMinContentHeight_0", #[], false, m_getMinContentHeight_0), 
        ("getMinContentWidth_0", #[], false, m_getMinContentWidth_0), 
        ("getPrefContentHeight_1", #["int"], false, m_getPrefContentHeight_1), 
        ("getPrefContentWidth_1", #["int"], false, m_getPrefContentWidth_1), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("paintUnselected_3", #["Graphics", "int", "int"], false, m_paintUnselected_3), 
        ("getLabel_0", #[], false, m_getLabel_0), 
        ("jinit_6", #["String", "AllBinaryTiledLayer", "int", "String", "BasicColor", "BasicColor"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TileLayerItem


