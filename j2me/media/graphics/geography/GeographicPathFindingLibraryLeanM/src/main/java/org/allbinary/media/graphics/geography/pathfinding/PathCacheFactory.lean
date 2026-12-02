-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathCacheFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "basicArrayListUtil" (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[])
    JR.setField this "hashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PathCacheFactory" "pathFactory" (<- JR.new "PathCacheFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PathCacheFactory" "pathFactory")


def m_getSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "hashtable") "size_0" #[]))


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathId : JV := (JR.arg jargs 0)
    let mut l_list : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "hashtable") "put_2" #[l_pathId, l_list])
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathId : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "hashtable") "remove_1" #[l_pathId])
    pure JV.null


def m_removeAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "hashtable") "clear_0" #[])
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "hashtable") "size_0" #[]) (JV.int 0)) then
        throw (<- JR.new "Exception" #[(JV.str "Did not clear")])
    pure JV.null


def m_getOrCreate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathIdInteger : JV := (JR.arg jargs 0)
    let mut l_listCanBeNull : JV := (<- JR.call (<- JR.getField this "hashtable") "get_1" #[l_pathIdInteger])
    if JR.truth (<- JR.eq l_listCanBeNull JV.null) then
        l_listCanBeNull := (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
        pure ()
    return l_listCanBeNull


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathCacheFactory",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("basicArrayListUtil", JV.null), ("hashtable", JV.null)],
    statics := #[("pathFactory", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getSize_0", #[], false, m_getSize_0), 
        ("add_2", #["Integer", "BasicArrayList"], false, m_add_2), 
        ("remove_1", #["Integer"], false, m_remove_1), 
        ("removeAll_0", #[], false, m_removeAll_0), 
        ("getOrCreate_1", #["Integer"], false, m_getOrCreate_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathCacheFactory


