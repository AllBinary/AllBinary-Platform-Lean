-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.loader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "useCustomLoader" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbeFactory" "instance" (<- JR.new "AbeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbeFactory" "instance")


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_className : JV := (JR.arg jargs 1)
    try
        return (<- JR.call (<- JR.call this "getClass_2" #[l_abeClientInformation, l_className]) "newInstance_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Failure for: ") l_className), this, (JV.str "getInstance(classname)"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Failure for: ") l_className), this, (JV.str "getInstance(classname)"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_getInstance_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_className : JV := (JR.arg jargs 1)
    let mut l_classes : JV := (JR.arg jargs 2)
    let mut l_params : JV := (JR.arg jargs 3)
    let mut l_constructor : JV := JV.null
    try
        let mut l_parent : JV := (<- JR.callStatic "WebappClassLoaderInfo" "getLoader_0" #[])
        if JR.truth (<- JR.getField this "useCustomLoader") then
            let mut l_loader : JV := (<- JR.new "AbeClassLoader" #[l_parent, (<- JR.call (<- JR.callStatic "AbKeys" "getInstance_0" #[]) "getKey_2" #[l_abeClientInformation, l_className])])
            let mut l_myClass : JV := (<- JR.call l_loader "loadClass_1" #[l_className])
            l_constructor := (<- JR.call l_myClass "getConstructor_1" #[l_classes])
            return (<- JR.call l_constructor "newInstance_1" #[l_params])
        else
            let mut l_myClass : JV := (<- JR.call l_parent "loadClass_1" #[l_className])
            l_constructor := (<- JR.call l_myClass "getConstructor_1" #[l_classes])
            return (<- JR.call l_constructor "newInstance_1" #[l_params])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Failure for: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_className])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "ConstructorUtil" "view_2" #[l_constructor, (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "getInstance(className,params)"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Failure for: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_className])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "ConstructorUtil" "view_2" #[l_constructor, (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "getInstance(className,params)"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_getClass_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_className : JV := (JR.arg jargs 1)
    try
        let mut l_parent : JV := (<- JR.callStatic "WebappClassLoaderInfo" "getLoader_0" #[])
        if JR.truth (<- JR.getField this "useCustomLoader") then
            let mut l_loader : JV := (<- JR.new "AbeClassLoader" #[l_parent, (<- JR.call (<- JR.callStatic "AbKeys" "getInstance_0" #[]) "getKey_2" #[l_abeClientInformation, l_className])])
            let mut l_c : JV := (<- JR.call l_loader "loadClass_1" #[l_className])
            return l_c
        else
            let mut l_c : JV := (<- JR.call l_parent "loadClass_1" #[l_className])
            return l_c
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Failure for: ") l_className), this, (JV.str "getClass(className)"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Failure for: ") l_className), this, (JV.str "getClass(className)"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbeFactory",
    javaName := "org.allbinary.logic.system.loader.AbeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("useCustomLoader", (JV.bool false))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_2", #["AbeClientInformationInterface", "String"], false, m_getInstance_2), 
        ("getInstance_4", #["AbeClientInformationInterface", "String", "ClassArr", "AnyArr"], false, m_getInstance_4), 
        ("getClass_2", #["AbeClientInformationInterface", "String"], false, m_getClass_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbeFactory


