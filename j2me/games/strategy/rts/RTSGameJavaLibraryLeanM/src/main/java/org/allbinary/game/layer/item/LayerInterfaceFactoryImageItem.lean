-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LayerInterfaceFactoryImageItem

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getLayerInterfaceFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "layerInterfaceFactoryInterface")


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.callSuper "ABCustomImageItem" this "paintXY_3" #[l_graphics, l_x, l_y])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.alen (<- JR.getField this "animationArray")))
        repeat
            let jtemp1 : JV := (JR.dec l_index)
            l_index := jtemp1
            
            if !(JR.truth (<- JR.ge jtemp1 (JV.int 0))) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationArray") l_index) "paintXY_3" #[l_graphics, l_x, l_y])
            pure ()
        pure ()
    pure JV.null


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_img : JV := (JR.arg jargs 1)
    let mut l_layout : JV := (JR.asI (JR.arg jargs 2))
    let mut l_altText : JV := (JR.arg jargs 3)
    let mut l_basicColor : JV := (JR.arg jargs 4)
    let mut l_animationArray : JV := (JR.arg jargs 5)
    let mut l_layerInterfaceFactoryInterface : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "ABCustomImageItem" this #[l_label, l_img, l_layout, l_altText, l_basicColor, (JV.int 0)]
    let _ <- jfields this
    JR.setField this "animationArray" l_animationArray
    JR.setField this "layerInterfaceFactoryInterface" l_layerInterfaceFactoryInterface
    pure this

initialize JR.registerClass {
    name := "LayerInterfaceFactoryImageItem",
    javaName := "org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem",
    super := "ABCustomImageItem",
    interfaces := #[],
    isInterface := false,
    fields := #[("animationArray", JV.null), ("layerInterfaceFactoryInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getLayerInterfaceFactoryInterface_0", #[], false, m_getLayerInterfaceFactoryInterface_0), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("jinit_7", #["String", "J_javax_microedition_lcdui_Image", "int", "String", "BasicColor", "AnimationArr", "LayerInterfaceFactoryInterface"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LayerInterfaceFactoryImageItem


