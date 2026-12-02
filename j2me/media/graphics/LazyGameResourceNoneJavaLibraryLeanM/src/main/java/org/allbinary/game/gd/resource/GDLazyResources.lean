-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLazyResources

def jfields (this : JV) : JM JV := do
    JR.setField this "imageResourceWidthArray" (<- JR.arrayOf "I" #[])
    JR.setField this "imageResourceHeightArray" (<- JR.arrayOf "I" #[])
    JR.setField this "requiredResourcesBeforeLoadingArray" (<- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDLazyResources" "instance" (<- JR.new "GDLazyResources" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDLazyResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDLazyResources",
    javaName := "org.allbinary.game.gd.resource.GDLazyResources",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageResourceWidthArray", JV.null), ("imageResourceHeightArray", JV.null), ("requiredResourcesBeforeLoadingArray", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLazyResources


