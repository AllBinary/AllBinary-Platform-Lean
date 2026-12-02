-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GraphicItemFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "DEFAULT" (<- JR.new "SelectionToolFactory" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GraphicItemFactory" "instance" (<- JR.new "GraphicItemFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GraphicItemFactory" "instance")


def m_getInstance_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemName : JV := (JR.arg jargs 0)
    let mut l_graphicsItemInterfaceFactoryInterface : JV := (<- JR.call (<- JR.getField this "graphicItems") "get_1" #[l_itemName])
    if JR.truth (<- JR.eq l_graphicsItemInterfaceFactoryInterface JV.null) then
        l_graphicsItemInterfaceFactoryInterface := (<- JR.getField this "DEFAULT")
        pure ()
    return l_graphicsItemInterfaceFactoryInterface


def m_getInstance_1_BasicArrayList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphicItemNodeList : JV := (JR.arg jargs 0)
    let mut l_numberOfItems : JV := (JR.asI (<- JR.call l_graphicItemNodeList "size_0" #[]))
    let mut l_graphicItemHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    if JR.truth (<- JR.callStatic "LOGGING" "contains_1" #[(<- JR.getStatic "LOGGING" "MENUEVENT")]) then
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfItems)) then break
            let mut l_graphicItem : JV := (<- JR.callStatic "GraphicItemBuilder" "getInstance_1" #[(<- JR.call l_graphicItemNodeList "get_1" #[l_index])])
            let _ := (<- JR.call l_graphicItemHashMap "put_2" #[(<- JR.call l_graphicItem "getTreeNode_0" #[]), l_graphicItem])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_graphicItemHashMap


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "graphicItems" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call (<- JR.getField this "graphicItems") "put_2" #[(<- JR.callStatic "LinesGraphicItem" "getStaticName_0" #[]), (<- JR.new "LinesGraphicItemFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "GraphicItemFactory",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("graphicItems", JV.null), ("DEFAULT", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["String"], false, m_getInstance_1_String), 
        ("getInstance_1", #["BasicArrayList"], false, m_getInstance_1_BasicArrayList), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GraphicItemFactory


