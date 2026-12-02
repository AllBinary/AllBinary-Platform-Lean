-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationNewBundleRunnable

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setThread_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_thread : JV := (JR.arg jargs 0)
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "running")


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    JR.setField this "running" l_running
    pure JV.null


def m_updateModules_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "updateModules")])
    let mut l_list : JV := (<- JR.call this "findNewModules_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
    let mut l_bundle : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_bundle := (<- JR.call this "install_1" #[(<- JR.call l_list "get_1" #[l_index])])
            if JR.truth (<- JR.ne l_bundle JV.null) then
                let _ := (<- JR.call l_bundle "start_1" #[(<- JR.getStatic "InputAutomationNewBundleRunnable" "MODULES_START_LEVEL")])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getAllJarSymbolicNameHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getAllJarSymbolicNameHashMap")])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_jarFileBasicArrayList : JV := (<- JR.call this "getJarModuleFileBasicArrayList_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Jar Module Files: ") l_jarFileBasicArrayList), this, (JV.str "getAllJarSymbolicNameHashMap")])
    let mut l_size : JV := (JR.asI (<- JR.call l_jarFileBasicArrayList "size_0" #[]))
    let mut l_file : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_file := (<- JR.call l_jarFileBasicArrayList "get_1" #[l_index])
            if JR.truth (JR.not (<- JR.call l_file "isDirectory_0" #[])) then
                let mut l_fileInputStream : JV := (<- JR.new "FileInputStream" #[l_file])
                let mut l_jarInputStream : JV := (<- JR.new "JarInputStream" #[l_fileInputStream])
                let mut l_manifest : JV := (<- JR.call l_jarInputStream "getManifest_0" #[])
                if JR.truth (<- JR.eq l_manifest JV.null) then
                    pure ()
                else
                    let mut l_symbolicName : JV := (<- JR.call (<- JR.call l_manifest "getMainAttributes_0" #[]) "getValue_1" #[(<- JR.getStatic "Constants" "BUNDLE_SYMBOLICNAME")])
                    if JR.truth (<- JR.ne l_symbolicName JV.null) then
                        let _ := (<- JR.call l_hashMap "put_2" #[l_symbolicName, (<- JR.new "URL" #[(<- JR.concat (<- JR.getStatic "InputAutomationNewBundleRunnable" "FILE") (<- JR.call l_file "getAbsolutePath_0" #[]))])])
                        pure ()
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_hashMap


def m_getJarModuleFileBasicArrayList_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getJarModuleFileBasicArrayList")])
    let mut l_baseJarPath : JV := (<- JR.callStatic "System" "getProperty_1" #[(<- JR.getStatic "InputAutomationNewBundleRunnable" "JAR_DIR_PROP")])
    if JR.truth (<- JR.call l_baseJarPath "startsWith_1" #[(<- JR.getStatic "InputAutomationNewBundleRunnable" "FILE")]) then
        l_baseJarPath := (<- JR.call l_baseJarPath "substring_1" #[(<- JR.call (<- JR.getStatic "InputAutomationNewBundleRunnable" "FILE") "length_0" #[])])
        pure ()
    let mut l_jarFileFilter : JV := (<- JR.callStatic "BasicFileFilterUtil" "getInstance_1" #[(JV.str ".jar")])
    let mut l_path : JV := (<- JR.concat l_baseJarPath (<- JR.getStatic "InputAutomationNewBundleRunnable" "INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH"))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Path: ") l_path), this, (JV.str "getJarModuleFileBasicArrayList")])
    let mut l_file : JV := (<- JR.new "File" #[l_path])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "File: ") (<- JR.call l_file "getAbsolutePath_0" #[])) (JV.str " isDirectory: ")) (<- JR.call l_file "isDirectory_0" #[])), this, (JV.str "getJarModuleFileBasicArrayList")])
    return (<- JR.call (<- JR.callStatic "SubDirectory" "getInstance_0" #[]) "search_2" #[l_jarFileFilter, (<- JR.callStatic "FileWrapperUtil" "wrapFile_1" #[l_file])])


def m_getInstalledJarSymbolicNameBasicArrayList_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getInstalledJarSymbolicNameBasicArrayList")])
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_bundleContext : JV := (<- JR.callStatic "InputAutomationBundleActivator" "getBundleContext_0" #[])
    let mut l_bundleArray : JV := (<- JR.call l_bundleContext "getBundles_0" #[])
    if JR.truth (<- JR.ne l_bundleArray JV.null) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "bundleArray: ") (<- JR.alen l_bundleArray)), this, (JV.str "getInputAutomationModuleServices")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bundleArray))) then break
                let mut l_bundle : JV := (<- JR.aget l_bundleArray l_index)
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_bundle "getSymbolicName_0" #[])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_vector


def m_isInstalled_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_symbolicName : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START") l_symbolicName), this, (JV.str "isInstalled")])
    let mut l_list : JV := (<- JR.call this "getInstalledJarSymbolicNameBasicArrayList_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
    let mut l_nextSymbolicName : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextSymbolicName := (<- JR.call l_list "get_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call l_nextSymbolicName "compareTo_1" #[l_symbolicName]) (JV.int 0)) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_findNewModules_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "findNewModules")])
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_hashMap : JV := (<- JR.call this "getAllJarSymbolicNameHashMap_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "All: ") l_hashMap), this, (JV.str "findNewModules")])
    let mut l_set : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_symbolicNameArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_symbolicNameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_symbolicName : JV := (<- JR.aget l_symbolicNameArray l_index)
            if JR.truth (JR.not (<- JR.call this "isInstalled_1" #[l_symbolicName])) then
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_hashMap "get_1" #[l_symbolicName])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_vector


def m_install_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_url : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START") l_url), this, (JV.str "install")])
    let mut l_bundleContext : JV := (<- JR.callStatic "InputAutomationBundleActivator" "getBundleContext_0" #[])
    return (<- JR.call l_bundleContext "installBundle_1" #[(<- JR.call l_url "toString_0" #[])])


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        repeat
            if !(JR.truth (<- JR.call this "isRunning_0" #[])) then break
            let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED") (<- JR.call l_timeHelper "getElapsedTNT_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
            let _ := (<- JR.call this "updateModules_0" #[])
            break
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationBundleActivator : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "inputAutomationBundleActivator" l_inputAutomationBundleActivator
    JR.setField this "fileBasicArrayList" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "InputAutomationNewBundleRunnable",
    javaName := "org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable",
    super := "Object",
    interfaces := #["RunnableInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("inputAutomationBundleActivator", JV.null), ("running", (JV.bool false)), ("fileBasicArrayList", JV.null)],
    statics := #[("FILE", (JV.str "file:")), ("JAR_DIR_PROP", (JV.str "org.knopflerfish.gosg.jars")), ("INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH", (JV.str "ia/auto")), ("MODULES_START_LEVEL", (JR.asI (JV.int 8)))],
    methods := #[
        ("setThread_1", #["Thread"], false, m_setThread_1), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("updateModules_0", #[], false, m_updateModules_0), 
        ("getAllJarSymbolicNameHashMap_0", #[], false, m_getAllJarSymbolicNameHashMap_0), 
        ("getJarModuleFileBasicArrayList_0", #[], false, m_getJarModuleFileBasicArrayList_0), 
        ("getInstalledJarSymbolicNameBasicArrayList_0", #[], false, m_getInstalledJarSymbolicNameBasicArrayList_0), 
        ("isInstalled_1", #["String"], false, m_isInstalled_1), 
        ("findNewModules_0", #[], false, m_findNewModules_0), 
        ("install_1", #["URL"], false, m_install_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["InputAutomationBundleActivator"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationNewBundleRunnable


