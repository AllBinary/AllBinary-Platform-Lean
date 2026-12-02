-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.loader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbeClassLoader

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abCryptUtil" (<- JR.callStatic "AbCryptUtil" "getInstance_0" #[])
    JR.setField this "LOAD_CLASS" (JV.str "loadClass")
    JR.setField this "ENCRYPTED_EXTENSION" (<- JR.concat (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP") (JV.str "abc"))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbeClassLoader" "classes" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    pure JV.null


def m_findLoadedClass1_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getStatic "AbeClassLoader" "classes") "get_1" #[l_name])


def m_loadClass_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (<- JR.call this "loadClass_2" #[l_name, (JV.bool false)])


def m_loadClass_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_resolve : JV := (JR.arg jargs 1)
    let mut l_loadedWith : JV := (JV.str "findLoadedClass1")
    let mut l_logBuffer : JV := (<- JR.new "LogBuffer" #[])
    try
        let mut l_myClass : JV := (<- JR.call this "findLoadedClass1_1" #[l_name])
        if JR.truth (<- JR.eq l_myClass JV.null) then
            try
                l_loadedWith := (JV.str "super.loadClass")
                let mut l_normalClass : JV := (<- JR.callSuper "ClassLoader" this "loadClass_2" #[l_name, l_resolve])
                if JR.truth (<- JR.ne l_normalClass JV.null) then
                    return l_normalClass
                pure ()
            catch jex1 =>
                if (<- JR.isInstanceOfAny jex1 #["ClassNotFoundException"]) then
                    let mut l_e : JV := jex1
                    let _ := (<- JR.call l_logBuffer "add_1" #[(<- JR.callStatic "LogFactory" "getInstance_4" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failed to Load Class: ") l_name) (JV.str "\nwith: ")) l_loadedWith), this, (<- JR.getField this "LOAD_CLASS"), l_e])])
                    pure ()
                else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                    let mut l_e : JV := jex1
                    let _ := (<- JR.call l_logBuffer "add_1" #[(<- JR.callStatic "LogFactory" "getInstance_4" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failed to Load Class: ") l_name) (JV.str "\nwith: ")) l_loadedWith), this, (<- JR.getField this "LOAD_CLASS"), l_e])])
                    pure ()
                else if (<- JR.isInstanceOfAny jex1 #["NoClassDefFoundError"]) then
                    let mut l_e : JV := jex1
                    let _ := (<- JR.call l_logBuffer "add_1" #[(<- JR.callStatic "LogFactory" "getInstanceF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "NoClassDefFoundError Failed Loaded Class: ") l_name) (JV.str "\nwith: ")) l_loadedWith), this, (<- JR.getField this "LOAD_CLASS")])])
                    pure ()
                else
                    throw jex1
            let mut l_classBytes : JV := (<- JR.call this "loadClassBytesFromFile_1" #[l_name])
            if JR.truth (<- JR.eq l_classBytes JV.null) then
                throw (<- JR.new "ClassNotFoundException" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "My Bytes not loaded for: ") l_name) (JV.str "\nwith: ")) (JV.str "loadClassBytes"))])
            l_myClass := (<- JR.callInherited this "AbeClassLoader" "defineClass_4" #[l_name, l_classBytes, (JV.int 0), (<- JR.alen l_classBytes)])
            if JR.truth (<- JR.eq l_myClass JV.null) then
                throw (<- JR.new "ClassNotFoundException" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "My Class Not Defineable for: ") l_name) (JV.str "\nwith: ")) (JV.str "loadClassBytes"))])
            let _ := (<- JR.call (<- JR.getStatic "AbeClassLoader" "classes") "put_2" #[l_name, l_myClass])
            pure ()
        else
            let _ := (<- JR.call l_logBuffer "add_1" #[(<- JR.callStatic "LogFactory" "getInstanceF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Already Loaded: ") l_name) (JV.str "\nwith: ")) l_loadedWith), this, (<- JR.getField this "LOAD_CLASS")])])
            pure ()
        let _ := (<- JR.callInherited this "AbeClassLoader" "resolveClass_1" #[l_myClass])
        return l_myClass
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let _ := (<- JR.call l_logBuffer "logAll_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failure loading: ") l_name) (JV.str "\nwith: ")) l_loadedWith), this, (<- JR.getField this "LOAD_CLASS"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_loadClassBytesFromFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_in : JV := JV.null
    let mut l_cname : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    try
        l_cname := (<- JR.concat (<- JR.concat (<- JR.getStatic "AbeClassLoader" "PATH") (<- JR.call l_name "replace_2" #[(JV.char 46), (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATORCHAR")])) (<- JR.getField this "ENCRYPTED_EXTENSION"))
        l_in := (<- JR.new "FileInputStream" #[l_cname])
        let mut l_decrypted : JV := (<- JR.call (<- JR.getField this "abCryptUtil") "decrypt_2" #[l_in, (<- JR.getField this "key")])
        return l_decrypted
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["IOException"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "(Before LogBuffer Output) Failure loading Encrypted: ") l_name) (JV.str " File: ")) l_cname), (JV.str "AbeClassLoader"), (JV.str "loadClassBytes"), l_e])
                pure ()
            let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_in])
            pure ()
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_loadedWith : JV := (JV.str "loadClassBytes")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "(Before LogBuffer Output) Failed to Loaded Class: ") l_name) (JV.str " File: ")) l_cname) (JV.str "\nwith: ")) l_loadedWith), this, (JV.str "loadClassBytes"), l_e])
                pure ()
            pure ()
        else if (<- JR.isInstanceOfAny jex2 #["NoClassDefFoundError"]) then
            let mut l_e : JV := jex2
            let mut l_loadedWith : JV := (JV.str "loadClassBytes")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ") l_name) (JV.str " File: ")) l_cname) (JV.str "\nwith: ")) l_loadedWith), this, (JV.str "loadClassBytes")])
                pure ()
            pure ()
        else
            throw jex2
    return JV.null


def m_oldLoadClass_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_resolve : JV := (JR.arg jargs 1)
    let mut l_loadedWith : JV := (JV.str "findLoadedClass1")
    try
        let mut l_myClass : JV := (<- JR.call this "findLoadedClass1_1" #[l_name])
        if JR.truth (<- JR.eq l_myClass JV.null) then
            try
                l_loadedWith := (JV.str "super.loadClass")
                let mut l_normalClass : JV := (<- JR.callSuper "ClassLoader" this "loadClass_2" #[l_name, l_resolve])
                if JR.truth (<- JR.ne l_normalClass JV.null) then
                    return l_normalClass
                pure ()
            catch jex4 =>
                if (<- JR.isInstanceOfAny jex4 #["ClassNotFoundException"]) then
                    let mut l_e : JV := jex4
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADER")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failed Loaded Class: ") l_name) (JV.str " with: ")) l_loadedWith), this, (<- JR.getField this "LOAD_CLASS")])
                        pure ()
                    pure ()
                else if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
                    let mut l_e : JV := jex4
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADER")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failed Loaded Class: ") l_name) (JV.str " with: ")) l_loadedWith), this, (<- JR.getField this "LOAD_CLASS")])
                        pure ()
                    pure ()
                else if (<- JR.isInstanceOfAny jex4 #["NoClassDefFoundError"]) then
                    let mut l_e : JV := jex4
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADER")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failed Loaded Class: ") l_name) (JV.str " with: ")) l_loadedWith), this, (<- JR.getField this "LOAD_CLASS")])
                        pure ()
                    pure ()
                else
                    throw jex4
            l_loadedWith := (JV.str "loadClassBytes")
            let mut l_classBytes : JV := (<- JR.call this "loadClassBytesFromFile_1" #[l_name])
            if JR.truth (<- JR.eq l_classBytes JV.null) then
                throw (<- JR.new "ClassNotFoundException" #[(<- JR.concat (JV.str "Bytes not loaded for: ") l_name)])
            l_myClass := (<- JR.callInherited this "AbeClassLoader" "defineClass_4" #[l_name, l_classBytes, (JV.int 0), (<- JR.alen l_classBytes)])
            if JR.truth (<- JR.eq l_myClass JV.null) then
                throw (<- JR.new "ClassNotFoundException" #[(<- JR.concat (JV.str "Class Not Defineable for: ") l_name)])
            let _ := (<- JR.call (<- JR.getStatic "AbeClassLoader" "classes") "put_2" #[l_name, l_myClass])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADER")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Already Loaded: ") l_name) (JV.str " with: ")) l_loadedWith), this, (<- JR.getField this "LOAD_CLASS")])
                pure ()
            pure ()
        let _ := (<- JR.callInherited this "AbeClassLoader" "resolveClass_1" #[l_myClass])
        return l_myClass
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Failure loading: ") l_name), (JV.str "AbeClassLoader"), (<- JR.getField this "LOAD_CLASS"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parent : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ClassLoader" this #[l_parent]
    let _ <- jfields this
    JR.setField this "key" l_key
    JR.setStatic "AbeClassLoader" "PATH" (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (JV.str "WEB-INF/classes/"))
    pure this

initialize JR.registerClass {
    name := "AbeClassLoader",
    javaName := "org.allbinary.logic.system.loader.AbeClassLoader",
    super := "ClassLoader",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("abCryptUtil", JV.null), ("LOAD_CLASS", JV.null), ("ENCRYPTED_EXTENSION", JV.null), ("key", JV.null)],
    statics := #[("classes", JV.null), ("PATH", JV.null)],
    methods := #[
        ("findLoadedClass1_1", #["String"], false, m_findLoadedClass1_1), 
        ("loadClass_1", #["String"], false, m_loadClass_1), 
        ("loadClass_2", #["String", "boolean"], false, m_loadClass_2), 
        ("loadClassBytesFromFile_1", #["String"], false, m_loadClassBytesFromFile_1), 
        ("oldLoadClass_2", #["String", "boolean"], false, m_oldLoadClass_2), 
        ("jinit_2", #["ClassLoader", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbeClassLoader


