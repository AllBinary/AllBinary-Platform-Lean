-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TiledLayerUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TiledLayerUtil" "instance" (<- JR.new "TiledLayerUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TiledLayerUtil" "instance")


def m_keepOnBorderdMapX_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_terrainTiledLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_mapBorderBufferWidth : JV := (JR.asI (JR.arg jargs 3))
    let mut l_newX : JV := (JR.asI l_x)
    let mut l_maxRight : JV := (JR.asI (<- JR.sub (<- JR.sub (<- JR.call l_terrainTiledLayer "getWidth_0" #[]) l_width) l_mapBorderBufferWidth))
    if JR.truth (<- JR.gt (<- JR.add l_x l_width) l_maxRight) then
        l_newX := (JR.asI l_maxRight)
        pure ()
    if JR.truth (<- JR.lt l_x l_mapBorderBufferWidth) then
        l_newX := (JR.asI l_mapBorderBufferWidth)
        pure ()
    return (JR.asI l_newX)


def m_keepOnBorderdMapY_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_terrainTiledLayer : JV := (JR.arg jargs 0)
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_mapBorderBufferHeight : JV := (JR.asI (JR.arg jargs 3))
    let mut l_newY : JV := (JR.asI l_y)
    let mut l_maxBottom : JV := (JR.asI (<- JR.sub (<- JR.sub (<- JR.call l_terrainTiledLayer "getHeight_0" #[]) l_height) l_mapBorderBufferHeight))
    if JR.truth (<- JR.gt (<- JR.add l_y l_height) l_maxBottom) then
        l_newY := (JR.asI l_maxBottom)
        pure ()
    if JR.truth (<- JR.lt l_y l_mapBorderBufferHeight) then
        l_newY := (JR.asI l_mapBorderBufferHeight)
        pure ()
    return (JR.asI l_newY)


def m_keepOnMapX_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_terrainTiledLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_newX : JV := (JR.asI l_x)
    let mut l_maxRight : JV := (JR.asI (<- JR.sub (<- JR.call l_terrainTiledLayer "getWidth_0" #[]) l_width))
    if JR.truth (<- JR.ge l_x l_maxRight) then
        l_newX := (JR.asI l_maxRight)
        pure ()
    if JR.truth (<- JR.lt l_x (JV.int 0)) then
        l_newX := (JR.asI (JV.int 0))
        pure ()
    return (JR.asI l_newX)


def m_keepOnMapY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_terrainTiledLayer : JV := (JR.arg jargs 0)
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_newY : JV := (JR.asI l_y)
    let mut l_maxBottom : JV := (JR.asI (<- JR.sub (<- JR.call l_terrainTiledLayer "getHeight_0" #[]) l_height))
    if JR.truth (<- JR.ge l_y l_maxBottom) then
        l_newY := (JR.asI l_maxBottom)
        pure ()
    if JR.truth (<- JR.lt l_y (JV.int 0)) then
        l_newY := (JR.asI (JV.int 0))
        pure ()
    return (JR.asI l_newY)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TiledLayerUtil",
    javaName := "org.allbinary.game.layer.TiledLayerUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("keepOnBorderdMapX_4", #["AllBinaryTiledLayer", "int", "int", "int"], false, m_keepOnBorderdMapX_4), 
        ("keepOnBorderdMapY_4", #["AllBinaryTiledLayer", "int", "int", "int"], false, m_keepOnBorderdMapY_4), 
        ("keepOnMapX_3", #["AllBinaryTiledLayer", "int", "int"], false, m_keepOnMapX_3), 
        ("keepOnMapY_3", #["AllBinaryTiledLayer", "int", "int"], false, m_keepOnMapY_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TiledLayerUtil


