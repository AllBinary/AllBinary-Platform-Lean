-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.loader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NativeLibraryHelperWrapper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_load_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_params : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
    JR.aset l_params (JV.int 0) (<- JR.call this "getLibraryName_0" #[])
    let mut l_classes : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
    JR.aset l_classes (JV.int 0) (<- JR.call (<- JR.call this "getLibraryName_0" #[]) "getClass_0" #[])
    JR.setField this "loader" (<- JR.new "NativeLibraryClassLoader" #[(<- JR.call (<- JR.callInherited this "NativeLibraryHelperWrapper" "getClass_0" #[]) "getClassLoader_0" #[])])
    let mut l_myClass : JV := (<- JR.call (<- JR.getField this "loader") "loadClass_1" #[(JV.str "dynamic.NativeLibraryHelper")])
    let mut l_constructor : JV := (<- JR.call l_myClass "getConstructor_1" #[l_classes])
    JR.setField this "anyType" (<- JR.call l_constructor "newInstance_1" #[l_params])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_method : JV := (<- JR.call (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[]) "getMethod_2" #[(<- JR.getField l_commonStrings "LOAD"), JV.null])
    let _ := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
    pure JV.null


def m_unload_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "anyType" JV.null
    JR.setField this "loader" JV.null
    let _ := (<- JR.callStatic "System" "gc_0" #[])
    let _ := (<- JR.callStatic "System" "gc_0" #[])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (JV.str "Library: ") (<- JR.call this "getLibraryName_0" #[]))


def m_getLibraryName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "libraryName")


def m_setLibraryName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_libraryName : JV := (JR.arg jargs 0)
    JR.setField this "libraryName" l_libraryName
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_libraryName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setLibraryName_1" #[l_libraryName])
    pure this

initialize JR.registerClass {
    name := "NativeLibraryHelperWrapper",
    javaName := "org.allbinary.logic.system.loader.NativeLibraryHelperWrapper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("libraryName", JV.null), ("loader", JV.null), ("anyType", JV.null)],
    statics := #[],
    methods := #[
        ("load_0", #[], false, m_load_0), 
        ("unload_0", #[], false, m_unload_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("getLibraryName_0", #[], false, m_getLibraryName_0), 
        ("setLibraryName_1", #["String"], false, m_setLibraryName_1), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NativeLibraryHelperWrapper


