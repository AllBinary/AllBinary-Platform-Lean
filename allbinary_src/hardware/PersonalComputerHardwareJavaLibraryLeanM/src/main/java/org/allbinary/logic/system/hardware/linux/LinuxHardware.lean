-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.hardware.linux
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LinuxHardware

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "NAME" (JV.str "Linux Hardware Profile")
    JR.setField this "MINHARDWARE" (JR.asI (JV.int 5))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    let mut l_lineNumberReader : JV := JV.null
    try
        let _ := (<- JR.call this "init_2" #[l_lineNumberReader, l_filePath])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OS")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Hardware Data: ") (<- JR.call this "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lineNumberReader : JV := (JR.arg jargs 0)
    let mut l_filePath : JV := (JR.arg jargs 1)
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
        let mut l_pciFile : JV := (<- JR.new "FileReader" #[l_filePath])
        l_lineNumberReader := (<- JR.new "LineNumberReader" #[l_pciFile])
        if JR.truth (<- JR.eq l_lineNumberReader JV.null) then
            let mut l_fileVector : JV := (<- JR.call (<- JR.callStatic "SubDirectory" "getInstance_0" #[]) "search_2" #[l_filePath, (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.getField (<- JR.callStatic "FilePathData" "getInstance_0" #[]) "PATH_START")])])
            if JR.truth (JR.not (<- JR.call l_fileVector "isEmpty_0" #[])) then
                let mut l_file : JV := (<- JR.call l_fileVector "get_1" #[(JV.int 0)])
                l_lineNumberReader := (<- JR.new "LineNumberReader" #[(<- JR.new "FileReader" #[(<- JR.call l_file "getPath_0" #[])])])
                pure ()
            if JR.truth (<- JR.eq l_lineNumberReader JV.null) then
                throw (<- JR.new "Exception" #[(JV.str "No Linux File Data")])
            pure ()
        if JR.truth (<- JR.ne l_lineNumberReader JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OS")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "PCI File Found"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
                pure ()
            let mut l_nextLine : JV := (<- JR.call l_lineNumberReader "readLine_0" #[])
            repeat
                if !(JR.truth (<- JR.ne l_nextLine JV.null)) then break
                if JR.truth (<- JR.call this "isNextHardware_1" #[l_nextLine]) then
                    break
                l_nextLine := (<- JR.call l_lineNumberReader "readLine_0" #[])
                pure ()
            repeat
                if !(JR.truth (<- JR.call this "isNextHardware_1" #[l_nextLine])) then break
                let mut l_componentData : JV := (<- JR.new "StringMaker" #[])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OS")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Found Hardware Device: ") (<- JR.call (<- JR.getField this "componentInterfaceVector") "size_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
                    pure ()
                let _ := (<- JR.call l_componentData "append_1" #[l_nextLine])
                let _ := (<- JR.call l_componentData "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
                l_nextLine := (<- JR.call l_lineNumberReader "readLine_0" #[])
                let mut l_componentType : JV := (<- JR.call (<- JR.callStatic "PCComponentFactory" "getInstance_0" #[]) "getComponentType_1" #[l_nextLine])
                repeat
                    if !(JR.truth (JV.bool true)) then break
                    let _ := (<- JR.call l_componentData "append_1" #[l_nextLine])
                    let _ := (<- JR.call l_componentData "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
                    l_nextLine := (<- JR.call l_lineNumberReader "readLine_0" #[])
                    if JR.truth (<- JR.cor (<- JR.eq l_nextLine JV.null) (do pure (<- JR.call this "isNextHardware_1" #[l_nextLine]))) then
                        break
                    pure ()
                let mut l_componentInterface : JV := (<- JR.call (<- JR.callStatic "PCComponentFactory" "getInstance_0" #[]) "getInstance_2" #[l_componentType, (<- JR.call l_componentData "toString_0" #[])])
                if JR.truth (<- JR.ne l_componentInterface JV.null) then
                    let _ := (<- JR.call (<- JR.getField this "componentInterfaceVector") "add_1" #[l_componentInterface])
                    pure ()
                pure ()
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OS")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Could not load PCI File"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
                pure ()
            pure ()
        let _ := (<- JR.call l_lineNumberReader "close_0" #[])
        pure ()
    finally
        if JR.truth (<- JR.ne l_lineNumberReader JV.null) then
            let _ := (<- JR.call l_lineNumberReader "close_0" #[])
            pure ()
        pure ()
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
            let _ := (<- JR.call l_hardwareBuffer "append_1" #[(JV.str "Component ")])
            let _ := (<- JR.call l_hardwareBuffer "appendint_1" #[l_index])
            let _ := (<- JR.call l_hardwareBuffer "append_1" #[(JV.str ": \n")])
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


def m_isNextHardware_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextLine : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_nextLine JV.null) then
        let mut l_index : JV := (JR.asI (<- JR.call l_nextLine "indexOf_1" #[(JV.str "Bus")]))
        if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.lt l_index (JV.int 4)))) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_1" #[l_path])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_1" #[(<- JR.getStatic "LinuxHardware" "PCIFILE")])
    if JR.truth (<- JR.lt (<- JR.call (<- JR.getField this "componentInterfaceVector") "size_0" #[]) (<- JR.getField this "MINHARDWARE")) then
        throw (<- JR.new "Exception" #[(JV.str "Not Enough Data For A Valid License On Linux")])
    let mut l_cpu : JV := (<- JR.new "Cpu" #[])
    if JR.truth (<- JR.ne l_cpu JV.null) then
        let _ := (<- JR.call (<- JR.getField this "cpuInterfaceVector") "add_1" #[l_cpu])
        let _ := (<- JR.call (<- JR.getField this "componentInterfaceVector") "add_1" #[l_cpu])
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OS")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Hardware Data: ") (<- JR.call this "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "LinuxHardware",
    javaName := "org.allbinary.logic.system.hardware.linux.LinuxHardware",
    super := "Object",
    interfaces := #["HardwareInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("componentInterfaceVector", JV.null), ("videoInterfaceVector", JV.null), ("hardDriveControllerInterfaceVector", JV.null), ("cpuInterfaceVector", JV.null), ("usbInterfaceVector", JV.null), ("ethernetInterfaceVector", JV.null), ("multimediaInterfaceVector", JV.null), ("fireWireInterfaceVector", JV.null), ("bridgeInterfaceVector", JV.null), ("hardDriveInterfaceVector", JV.null), ("macInterfaceVector", JV.null), ("monitorInterfaceVector", JV.null), ("NAME", JV.null), ("MINHARDWARE", (JV.int 0))],
    statics := #[("PCIFILE", (JV.str "/proc/pci"))],
    methods := #[
        ("init_1", #["String"], false, m_init_1), 
        ("init_2", #["LineNumberReader", "String"], false, m_init_2), 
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
        ("isNextHardware_1", #["String"], false, m_isNextHardware_1), 
        ("jinit_1", #["String"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LinuxHardware


