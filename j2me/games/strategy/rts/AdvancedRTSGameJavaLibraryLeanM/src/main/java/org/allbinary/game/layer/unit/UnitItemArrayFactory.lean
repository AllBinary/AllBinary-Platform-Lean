-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.unit
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UnitItemArrayFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "basicColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "WHITE")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UnitItemArrayFactory" "ITEMS" (<- JR.getField (<- JR.callStatic "CustomItemUtil" "getInstance_0" #[]) "CUSTOM_ITEM_ARRAY")
    pure JV.null


def m_createFlagItem_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_flagResources : JV := (JR.arg jargs 0)
    let mut l_layerInterfaceFactoryInterface : JV := (JR.arg jargs 1)
    let mut l_name : JV := (<- JR.getField l_flagResources "NAME")
    let mut l_index : JV := (JR.asI (<- JR.call l_name "indexOf_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")]))
    if JR.truth (<- JR.ge l_index (JV.int 0)) then
        l_name := (<- JR.call l_name "substring_1" #[l_index])
        pure ()
    return (<- JR.call this "createNamedFlagItem_3" #[l_flagResources, l_name, l_layerInterfaceFactoryInterface])


def m_createNamedFlagItem_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_flagResources : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_layerInterfaceFactoryInterface : JV := (JR.arg jargs 2)
    let mut l_IMAGE_CACHE : JV := (<- JR.callStatic "GameFeatureImageCacheFactory" "getInstance_0" #[])
    let mut l_image : JV := (<- JR.call l_IMAGE_CACHE "getWithKey_1" #[(<- JR.getField l_flagResources "RESOURCE_ICON")])
    let mut l_item : JV := (<- JR.new "LayerInterfaceFactoryImageItem" #[l_name, l_image, (<- JR.getStatic "LcduiImageItem" "LAYOUT_DEFAULT"), (<- JR.getField l_flagResources "NAME"), (<- JR.getField this "basicColor"), (<- JR.arrayOf "L" #[(<- JR.new "RTSLayerTextAnimation" #[(<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "DRAGGABLE"), l_image])]), l_layerInterfaceFactoryInterface])
    return l_item


def m_getItems_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "UnitItemArrayFactory" "ITEMS")


def m_getResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "resources")


def m_indexOf_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicGameResources : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.getField this "resources")) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            if JR.truth (<- JR.eq (<- JR.aget (<- JR.getField this "resources") l_index) l_basicGameResources) then
                return (JR.asI l_index)
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    return (JR.asI (JV.int (-1)))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resources : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "resources" l_resources
    pure this

initialize JR.registerClass {
    name := "UnitItemArrayFactory",
    javaName := "org.allbinary.game.layer.unit.UnitItemArrayFactory",
    super := "Object",
    interfaces := #["ItemArraySingletonFactoryInterface"],
    isInterface := false,
    fields := #[("commonSeps", JV.null), ("basicColor", JV.null), ("resources", JV.null)],
    statics := #[("ITEMS", JV.null)],
    methods := #[
        ("createFlagItem_2", #["FlagGameResources", "LayerInterfaceFactoryInterface"], false, m_createFlagItem_2), 
        ("createNamedFlagItem_3", #["FlagGameResources", "String", "LayerInterfaceFactoryInterface"], false, m_createNamedFlagItem_3), 
        ("getItems_0", #[], false, m_getItems_0), 
        ("getResources_0", #[], false, m_getResources_0), 
        ("indexOf_1", #["BasicGameResources"], false, m_indexOf_1), 
        ("jinit_1", #["BasicGameResourcesArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UnitItemArrayFactory


