-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.hardware.windows
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WindowsHardware

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "Windows Hardware Profile")
    JR.setField this "MINHARDWARE" (JR.asI (JV.int 0))
    JR.setField this "componentFactory" (<- JR.callStatic "ComponentFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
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
                                return JV.null
    pure JV.null


def m_getMultimedia_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "multimediaInterfaceVector") "get_1" #[l_index])


def m_getBridge_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "bridgeInterfaceVector") "get_1" #[l_index])


def m_getCpu_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "cpuInterfaceVector") "get_1" #[l_index])


def m_getEthernet_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "ethernetInterfaceVector") "get_1" #[l_index])


def m_getFireWire_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "fireWireInterfaceVector") "get_1" #[l_index])


def m_getHardDriveController_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "hardDriveControllerInterfaceVector") "get_1" #[l_index])


def m_getHardDrive_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "hardDriveInterfaceVector") "get_1" #[l_index])


def m_getMachineAccessControlAddress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "macInterfaceVector") "get_1" #[l_index])


def m_getMonitor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "monitorInterfaceVector") "get_1" #[l_index])


def m_getUsb_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "usbInterfaceVector") "get_1" #[l_index])


def m_getVideo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "videoInterfaceVector") "get_1" #[l_index])


def m_getComponent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "componentInterfaceVector") "get_1" #[l_index])


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hardwareBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "componentInterfaceVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_componentInterface : JV := (<- JR.call (<- JR.getField this "componentInterfaceVector") "get_1" #[l_index])
            let _ := (<- JR.call l_hardwareBuffer "append_1" #[(<- JR.call l_componentInterface "toString_0" #[])])
            let _ := (<- JR.call l_hardwareBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_hardwareBuffer "toString_0" #[])


def m_compareTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hardwareInterface : JV := (JR.arg jargs 0)
    return (JV.bool true)


def m_difference_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hardwareInterface : JV := (JR.arg jargs 0)
    return (<- JR.getField (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "NULL_TABLE")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        JR.setField this "componentInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "videoInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "hardDriveControllerInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "cpuInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "usbInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "ethernetInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "multimediaInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "fireWireInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "bridgeInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "hardDriveInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "macInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        JR.setField this "monitorInterfaceVector" (<- JR.new "BasicArrayListD" #[])
        if JR.truth (<- JR.lt (<- JR.call (<- JR.getField this "componentInterfaceVector") "size_0" #[]) (<- JR.getField this "MINHARDWARE")) then
            throw (<- JR.new "Exception" #[(JV.str "Not Enough Data For A Valid License On Windows")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "WindowsHardware",
    javaName := "org.allbinary.logic.system.hardware.windows.WindowsHardware",
    super := "Object",
    interfaces := #["HardwareInterface"],
    isInterface := false,
    fields := #[("componentInterfaceVector", JV.null), ("videoInterfaceVector", JV.null), ("hardDriveControllerInterfaceVector", JV.null), ("cpuInterfaceVector", JV.null), ("usbInterfaceVector", JV.null), ("ethernetInterfaceVector", JV.null), ("multimediaInterfaceVector", JV.null), ("fireWireInterfaceVector", JV.null), ("bridgeInterfaceVector", JV.null), ("hardDriveInterfaceVector", JV.null), ("macInterfaceVector", JV.null), ("monitorInterfaceVector", JV.null), ("NAME", JV.null), ("MINHARDWARE", (JV.int 0)), ("componentFactory", JV.null)],
    statics := #[],
    methods := #[
        ("getComponentType_1", #["String"], false, m_getComponentType_1), 
        ("getMultimedia_1", #["int"], false, m_getMultimedia_1), 
        ("getBridge_1", #["int"], false, m_getBridge_1), 
        ("getCpu_1", #["int"], false, m_getCpu_1), 
        ("getEthernet_1", #["int"], false, m_getEthernet_1), 
        ("getFireWire_1", #["int"], false, m_getFireWire_1), 
        ("getHardDriveController_1", #["int"], false, m_getHardDriveController_1), 
        ("getHardDrive_1", #["int"], false, m_getHardDrive_1), 
        ("getMachineAccessControlAddress_1", #["int"], false, m_getMachineAccessControlAddress_1), 
        ("getMonitor_1", #["int"], false, m_getMonitor_1), 
        ("getUsb_1", #["int"], false, m_getUsb_1), 
        ("getVideo_1", #["int"], false, m_getVideo_1), 
        ("getComponent_1", #["int"], false, m_getComponent_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("compareTo_1", #["HardwareInterface"], false, m_compareTo_1), 
        ("difference_1", #["HardwareInterface"], false, m_difference_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WindowsHardware


