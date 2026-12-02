-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.hardware.components.linux
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Cpu

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "CPUFILE" (JV.str "/proc/cpuinfo")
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
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Cpu Data: ")]) "append_1" #[(<- JR.call this "toString_0" #[])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lineNumberReader : JV := (JR.arg jargs 0)
    let mut l_filePath : JV := (JR.arg jargs 1)
    try
        let mut l_fileReader : JV := (<- JR.new "FileReader" #[l_filePath])
        l_lineNumberReader := (<- JR.new "LineNumberReader" #[l_fileReader])
        JR.setField this "cpuHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        if JR.truth (<- JR.eq l_lineNumberReader JV.null) then
            let mut l_fileVector : JV := (<- JR.call (<- JR.callStatic "SubDirectory" "getInstance_0" #[]) "search_2" #[l_filePath, (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.getField (<- JR.callStatic "FilePathData" "getInstance_0" #[]) "PATH_START")])])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OS")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Cpu File BasicArrayList Size: ")]) "appendint_1" #[(<- JR.call l_fileVector "size_0" #[])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
                pure ()
            if JR.truth (JR.not (<- JR.call l_fileVector "isEmpty_0" #[])) then
                let mut l_file : JV := (<- JR.call l_fileVector "get_1" #[(JV.int 0)])
                l_lineNumberReader := (<- JR.new "LineNumberReader" #[(<- JR.new "FileReader" #[(<- JR.call l_file "getPath_0" #[])])])
                pure ()
            pure ()
        if JR.truth (<- JR.ne l_lineNumberReader JV.null) then
            let mut l_nextLine : JV := (<- JR.call l_lineNumberReader "readLine_0" #[])
            repeat
                if !(JR.truth (<- JR.ne l_nextLine JV.null)) then break
                let mut l_index : JV := (JR.asI (<- JR.call l_nextLine "indexOf_1" #[(JV.char 58)]))
                if JR.truth (<- JR.ge l_index (JV.int 0)) then
                    let mut l_key : JV := (<- JR.call l_nextLine "substring_2" #[(JV.int 0), l_index])
                    let mut l_valueIndex : JV := (JR.asI (<- JR.add l_index (JV.int 1)))
                    let mut l_value : JV := (<- JR.call l_nextLine "substring_2" #[l_valueIndex, (<- JR.call l_nextLine "length_0" #[])])
                    if JR.truth (<- JR.ge (<- JR.call l_key "indexOf_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "PROCESSOR") "toString_0" #[])]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.getField this "cpuHashMap") "put_2" #[(<- JR.getStatic "CpuInfo" "PROCESSOR"), l_value])
                        pure ()
                    if JR.truth (<- JR.ge (<- JR.call l_key "indexOf_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "VENDORID") "toString_0" #[])]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.getField this "cpuHashMap") "put_2" #[(<- JR.getStatic "CpuInfo" "VENDORID"), l_value])
                        pure ()
                    if JR.truth (<- JR.ge (<- JR.call l_key "indexOf_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "CPUFAMILY") "toString_0" #[])]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.getField this "cpuHashMap") "put_2" #[(<- JR.getStatic "CpuInfo" "CPUFAMILY"), l_value])
                        pure ()
                    if JR.truth (<- JR.ge (<- JR.call l_key "indexOf_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "MODEL") "toString_0" #[])]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.getField this "cpuHashMap") "put_2" #[(<- JR.getStatic "CpuInfo" "MODEL"), l_value])
                        pure ()
                    if JR.truth (<- JR.ge (<- JR.call l_key "indexOf_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "MODELNAME") "toString_0" #[])]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.getField this "cpuHashMap") "put_2" #[(<- JR.getStatic "CpuInfo" "MODELNAME"), l_value])
                        pure ()
                    if JR.truth (<- JR.ge (<- JR.call l_key "indexOf_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "STEPPING") "toString_0" #[])]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.getField this "cpuHashMap") "put_2" #[(<- JR.getStatic "CpuInfo" "STEPPING"), l_value])
                        pure ()
                    if JR.truth (<- JR.ge (<- JR.call l_key "indexOf_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "CPUMHZ") "toString_0" #[])]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.getField this "cpuHashMap") "put_2" #[(<- JR.getStatic "CpuInfo" "CPUMHZ"), l_value])
                        pure ()
                    if JR.truth (<- JR.ge (<- JR.call l_key "indexOf_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "CACHESIZE") "toString_0" #[])]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.getField this "cpuHashMap") "put_2" #[(<- JR.getStatic "CpuInfo" "CACHESIZE"), l_value])
                        pure ()
                    pure ()
                l_nextLine := (<- JR.call l_lineNumberReader "readLine_0" #[])
                pure ()
            pure ()
        pure ()
    finally
        if JR.truth (<- JR.ne l_lineNumberReader JV.null) then
            let _ := (<- JR.call l_lineNumberReader "close_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_getProcessor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "cpuHashMap") "get_1" #[(<- JR.getStatic "CpuInfo" "PROCESSOR")])


def m_getVendorId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "cpuHashMap") "get_1" #[(<- JR.getStatic "CpuInfo" "VENDORID")])


def m_getCpuFamily_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "cpuHashMap") "get_1" #[(<- JR.getStatic "CpuInfo" "CPUFAMILY")])


def m_getModel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "cpuHashMap") "get_1" #[(<- JR.getStatic "CpuInfo" "MODEL")])


def m_getModelName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "cpuHashMap") "get_1" #[(<- JR.getStatic "CpuInfo" "MODELNAME")])


def m_getStepping_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "cpuHashMap") "get_1" #[(<- JR.getStatic "CpuInfo" "STEPPING")])


def m_getCpuSpeed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "cpuHashMap") "get_1" #[(<- JR.getStatic "CpuInfo" "CPUMHZ")])


def m_getCacheSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "cpuHashMap") "get_1" #[(<- JR.getStatic "CpuInfo" "CACHESIZE")])


def m_compareTo_1_CpuInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cpuInterface : JV := (JR.arg jargs 0)
    return (JV.bool true)


def m_compareTo_1_HardwareComponentInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_componentInterface : JV := (JR.arg jargs 0)
    return (JV.bool true)


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_stringMaker : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "PROCESSOR") "toString_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "COLON_SEP")]) "append_1" #[(<- JR.call this "getProcessor_0" #[])])
    let _ := (<- JR.call l_stringMaker "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "VENDORID") "toString_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "COLON_SEP")]) "append_1" #[(<- JR.call this "getVendorId_0" #[])])
    let _ := (<- JR.call l_stringMaker "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "CPUFAMILY") "toString_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "COLON_SEP")]) "append_1" #[(<- JR.call this "getCpuFamily_0" #[])])
    let _ := (<- JR.call l_stringMaker "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "MODEL") "toString_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "COLON_SEP")]) "append_1" #[(<- JR.call this "getModel_0" #[])])
    let _ := (<- JR.call l_stringMaker "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "MODELNAME") "toString_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "COLON_SEP")]) "append_1" #[(<- JR.call this "getModelName_0" #[])])
    let _ := (<- JR.call l_stringMaker "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "STEPPING") "toString_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "COLON_SEP")]) "append_1" #[(<- JR.call this "getStepping_0" #[])])
    let _ := (<- JR.call l_stringMaker "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "CPUMHZ") "toString_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "COLON_SEP")]) "append_1" #[(<- JR.call this "getCpuSpeed_0" #[])])
    let _ := (<- JR.call l_stringMaker "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.call (<- JR.getStatic "CpuInfo" "CACHESIZE") "toString_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "COLON_SEP")]) "append_1" #[(<- JR.call this "getCacheSize_0" #[])])
    return (<- JR.call l_stringMaker "toString_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_1" #[l_filePath])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_1" #[(<- JR.getField this "CPUFILE")])
    pure this

initialize JR.registerClass {
    name := "Cpu",
    javaName := "org.allbinary.logic.system.hardware.components.linux.Cpu",
    super := "Object",
    interfaces := #["CpuInterface", "HardwareComponentInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("CPUFILE", JV.null), ("cpuHashMap", JV.null)],
    statics := #[],
    methods := #[
        ("init_1", #["String"], false, m_init_1), 
        ("init_2", #["LineNumberReader", "String"], false, m_init_2), 
        ("getProcessor_0", #[], false, m_getProcessor_0), 
        ("getVendorId_0", #[], false, m_getVendorId_0), 
        ("getCpuFamily_0", #[], false, m_getCpuFamily_0), 
        ("getModel_0", #[], false, m_getModel_0), 
        ("getModelName_0", #[], false, m_getModelName_0), 
        ("getStepping_0", #[], false, m_getStepping_0), 
        ("getCpuSpeed_0", #[], false, m_getCpuSpeed_0), 
        ("getCacheSize_0", #[], false, m_getCacheSize_0), 
        ("compareTo_1", #["CpuInterface"], false, m_compareTo_1_CpuInterface), 
        ("compareTo_1", #["HardwareComponentInterface"], false, m_compareTo_1_HardwareComponentInterface), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Cpu


