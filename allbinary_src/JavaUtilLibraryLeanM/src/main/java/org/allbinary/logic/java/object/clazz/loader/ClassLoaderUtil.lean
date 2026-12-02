-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.anyType.clazz.loader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ClassLoaderUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_classLoader : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getClassLoader_0" #[])
    if JR.truth (<- JR.ne l_classLoader JV.null) then
        return (<- JR.concat (JV.str "ClassLoader: ") (<- JR.call (<- JR.call l_classLoader "getClass_0" #[]) "getName_0" #[]))
    throw (<- JR.new "Exception" #[(JV.str "Unable to get ClassLoader")])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ClassLoaderUtil",
    javaName := "org.allbinary.logic.java.anyType.clazz.loader.ClassLoaderUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getName_1", #["Any"], true, m_getName_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ClassLoaderUtil


