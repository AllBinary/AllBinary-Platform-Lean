-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicGeographicMapExtractedPathCacheFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BasicGeographicMapExtractedPathCacheFactory" "instance" (<- JR.new "BasicGeographicMapExtractedPathCacheFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BasicGeographicMapExtractedPathCacheFactory" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxConcurrentPaths : JV := (JR.asI (JR.arg jargs 0))
    let mut l_maxPaths : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.ne l_maxConcurrentPaths (<- JR.getField this "maxConcurrentPaths")) then
        if true then
            let mut l_index : JV := (JR.asI l_maxConcurrentPaths)
            repeat
                if !(JR.truth (<- JR.ge l_index (<- JR.getField this "maxConcurrentPaths"))) then break
                let _ := (<- JR.call (<- JR.getInherited this "BasicGeographicMapExtractedPathCacheFactory" "list") "add_1" #[(<- JR.new "BasicArrayListS" #[l_maxPaths])])
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        JR.setField this "maxConcurrentPaths" (JR.asI l_maxConcurrentPaths)
        pure ()
    JR.setField this "maxPaths" (JR.asI l_maxPaths)
    pure JV.null


def m_getPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getInherited this "BasicGeographicMapExtractedPathCacheFactory" "list") "size_0" #[]) (JV.int 0)) then
        return (<- JR.call (<- JR.getInherited this "BasicGeographicMapExtractedPathCacheFactory" "list") "removeAt_1" #[(JV.int 0)])
    else
        return (<- JR.new "BasicArrayListS" #[(<- JR.getField this "maxPaths")])
    pure JV.null


def m_release_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_list "clear_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "BasicGeographicMapExtractedPathCacheFactory" "list") "add_1" #[l_list])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseBasicArrayListCache" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicGeographicMapExtractedPathCacheFactory",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathCacheFactory",
    super := "BaseBasicArrayListCache",
    interfaces := #[],
    isInterface := false,
    fields := #[("maxConcurrentPaths", (JV.int 0)), ("maxPaths", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["int", "int"], false, m_init_2), 
        ("getPath_0", #[], false, m_getPath_0), 
        ("release_1", #["BasicArrayList"], false, m_release_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicGeographicMapExtractedPathCacheFactory


