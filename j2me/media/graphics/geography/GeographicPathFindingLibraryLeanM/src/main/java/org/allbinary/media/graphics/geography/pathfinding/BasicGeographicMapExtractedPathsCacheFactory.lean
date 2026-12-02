-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicGeographicMapExtractedPathsCacheFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BasicGeographicMapExtractedPathsCacheFactory" "instance" (<- JR.new "BasicGeographicMapExtractedPathsCacheFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BasicGeographicMapExtractedPathsCacheFactory" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxConcurrentPaths : JV := (JR.asI (JR.arg jargs 0))
    let mut l_maxPaths : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.ne l_maxConcurrentPaths (<- JR.getField this "maxConcurrentPaths")) then
        if true then
            let mut l_index : JV := (JR.asI l_maxConcurrentPaths)
            repeat
                if !(JR.truth (<- JR.ge l_index (<- JR.getField this "maxConcurrentPaths"))) then break
                let _ := (<- JR.call (<- JR.getInherited this "BasicGeographicMapExtractedPathsCacheFactory" "list") "add_1" #[(<- JR.new "BasicArrayListS" #[l_maxPaths])])
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        JR.setField this "maxConcurrentPaths" (JR.asI l_maxConcurrentPaths)
        pure ()
    JR.setField this "maxPaths" (JR.asI l_maxPaths)
    pure JV.null


def m_getPaths_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getInherited this "BasicGeographicMapExtractedPathsCacheFactory" "list") "size_0" #[]) (JV.int 0)) then
        return (<- JR.call (<- JR.getInherited this "BasicGeographicMapExtractedPathsCacheFactory" "list") "removeAt_1" #[(JV.int 0)])
    else
        return (<- JR.new "BasicArrayListS" #[(<- JR.getField this "maxPaths")])
    pure JV.null


def m_release_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let _ := (<- JR.call (<- JR.callStatic "BasicGeographicMapExtractedPathCacheFactory" "getInstance_0" #[]) "release_1" #[(<- JR.call l_list "get_1" #[l_index])])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_list "clear_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "BasicGeographicMapExtractedPathsCacheFactory" "list") "add_1" #[l_list])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseBasicArrayListCache" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicGeographicMapExtractedPathsCacheFactory",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory",
    super := "BaseBasicArrayListCache",
    interfaces := #[],
    isInterface := false,
    fields := #[("maxConcurrentPaths", (JV.int 0)), ("maxPaths", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["int", "int"], false, m_init_2), 
        ("getPaths_0", #[], false, m_getPaths_0), 
        ("release_1", #["BasicArrayList"], false, m_release_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicGeographicMapExtractedPathsCacheFactory


