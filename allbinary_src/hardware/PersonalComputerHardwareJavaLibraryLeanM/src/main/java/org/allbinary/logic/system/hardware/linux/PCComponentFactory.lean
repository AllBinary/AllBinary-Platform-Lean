-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.hardware.linux
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PCComponentFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "componentFactory" (<- JR.callStatic "ComponentFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PCComponentFactory" "instance" (<- JR.new "PCComponentFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PCComponentFactory" "instance")


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_component : JV := (JR.arg jargs 0)
    let mut l_componentData : JV := (JR.arg jargs 1)
    try
        if JR.truth (<- JR.ne l_component JV.null) then
            if JR.truth (<- JR.eq (<- JR.call l_component "compareTo_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "ETHERNET") "toString_0" #[])]) (JV.int 0)) then
                return (<- JR.new "Ethernet" #[l_componentData])
            else
                if JR.truth (<- JR.eq (<- JR.call l_component "compareTo_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "BRIDGE") "toString_0" #[])]) (JV.int 0)) then
                    return (<- JR.new "Bridge" #[l_componentData])
                else
                    if JR.truth (<- JR.eq (<- JR.call l_component "compareTo_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "IDE") "toString_0" #[])]) (JV.int 0)) then
                        return (<- JR.new "HardDriveController" #[l_componentData])
                    else
                        if JR.truth (<- JR.eq (<- JR.call l_component "compareTo_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "MULTIMEDIA") "toString_0" #[])]) (JV.int 0)) then
                            return (<- JR.new "Media" #[l_componentData])
                        else
                            if JR.truth (<- JR.eq (<- JR.call l_component "compareTo_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "SCSI") "toString_0" #[])]) (JV.int 0)) then
                                return (<- JR.new "HardDriveController" #[l_componentData])
                            else
                                if JR.truth (<- JR.eq (<- JR.call l_component "compareTo_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "USB") "toString_0" #[])]) (JV.int 0)) then
                                    return (<- JR.new "Usb" #[l_componentData])
                                else
                                    if JR.truth (<- JR.eq (<- JR.call l_component "compareTo_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "VGA") "toString_0" #[])]) (JV.int 0)) then
                                        return (<- JR.new "Video" #[l_componentData])
                                    else
                                        if JR.truth (<- JR.eq (<- JR.call l_component "compareTo_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "PCI") "toString_0" #[])]) (JV.int 0)) then
                                            return (<- JR.new "PCI" #[l_componentData])
            pure ()
        return (<- JR.new "Unknown" #[l_componentData])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "FACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
                pure ()
            return (<- JR.new "Unknown" #[(<- JR.getField l_commonStrings "EXCEPTION")])
        else
            throw jex0
    pure JV.null


def m_getComponentType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_component : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ge (<- JR.call l_component "indexOf_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "ETHERNET") "toString_0" #[])]) (JV.int 0)) then
        return (<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "ETHERNET") "toString_0" #[])
    else
        if JR.truth (<- JR.ge (<- JR.call l_component "indexOf_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "BRIDGE") "toString_0" #[])]) (JV.int 0)) then
            return (<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "BRIDGE") "toString_0" #[])
        else
            if JR.truth (<- JR.ge (<- JR.call l_component "indexOf_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "IDE") "toString_0" #[])]) (JV.int 0)) then
                return (<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "IDE") "toString_0" #[])
            else
                if JR.truth (<- JR.ge (<- JR.call l_component "indexOf_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "MULTIMEDIA") "toString_0" #[])]) (JV.int 0)) then
                    return (<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "MULTIMEDIA") "toString_0" #[])
                else
                    if JR.truth (<- JR.ge (<- JR.call l_component "indexOf_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "SCSI") "toString_0" #[])]) (JV.int 0)) then
                        return (<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "SCSI") "toString_0" #[])
                    else
                        if JR.truth (<- JR.ge (<- JR.call l_component "indexOf_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "USB") "toString_0" #[])]) (JV.int 0)) then
                            return (<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "USB") "toString_0" #[])
                        else
                            if JR.truth (<- JR.ge (<- JR.call l_component "indexOf_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "VGA") "toString_0" #[])]) (JV.int 0)) then
                                return (<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "VGA") "toString_0" #[])
                            else
                                if JR.truth (<- JR.eq (<- JR.call l_component "compareTo_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "PCI") "toString_0" #[])]) (JV.int 0)) then
                                    return (<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "PCI") "toString_0" #[])
    return (<- JR.call (<- JR.getField (<- JR.getField this "componentFactory") "UNKNOWN") "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PCComponentFactory",
    javaName := "org.allbinary.logic.system.hardware.linux.PCComponentFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("componentFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_2", #["String", "String"], false, m_getInstance_2), 
        ("getComponentType_1", #["String"], false, m_getComponentType_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PCComponentFactory


