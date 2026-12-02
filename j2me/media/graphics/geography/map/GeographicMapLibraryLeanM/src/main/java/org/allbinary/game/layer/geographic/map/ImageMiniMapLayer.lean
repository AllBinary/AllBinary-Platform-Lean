-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geographic.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageMiniMapLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "image_ImageMiniMapLayer" (<- JR.getStatic "NullImage" "NULL_IMAGE")
    JR.setField this "anchor" (JR.asI (<- JR.getStatic "Anchor" "TOP_LEFT"))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aWidth : JV := (JR.asI (<- JR.call (<- JR.getInherited this "ImageMiniMapLayer" "allBinaryTiledLayer") "getWidth_0" #[]))
    let mut l_aHeight : JV := (JR.asI (<- JR.call (<- JR.getInherited this "ImageMiniMapLayer" "allBinaryTiledLayer") "getHeight_0" #[]))
    JR.setField this "image_ImageMiniMapLayer" (<- JR.callStatic "PaintableToImageUtil" "getImage_3" #[(<- JR.getInherited this "ImageMiniMapLayer" "allBinaryTiledLayer"), l_aWidth, l_aHeight])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_graphics "drawImage_4" #[(<- JR.getField this "image_ImageMiniMapLayer"), (<- JR.getInherited this "ImageMiniMapLayer" "x"), (<- JR.getInherited this "ImageMiniMapLayer" "y"), (<- JR.getField this "anchor")])
    let _ := (<- JR.callInherited this "ImageMiniMapLayer" "paintDots_1" #[l_graphics])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_viewPosition : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "MiniMapLayer" this #[l_geographicMapInterface, l_viewPosition]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageMiniMapLayer",
    javaName := "org.allbinary.game.layer.geographic.map.ImageMiniMapLayer",
    super := "MiniMapLayer",
    interfaces := #[],
    isInterface := false,
    fields := #[("image_ImageMiniMapLayer", JV.null), ("anchor", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_2", #["BasicGeographicMap", "ViewPositionBase"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageMiniMapLayer


