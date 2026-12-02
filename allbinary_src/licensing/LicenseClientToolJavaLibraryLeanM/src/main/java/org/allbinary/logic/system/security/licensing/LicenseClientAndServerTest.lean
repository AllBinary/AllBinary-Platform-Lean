-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LicenseClientAndServerTest

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "vector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_test_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    try
        let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_TESTING : JV := (JV.str "Testing with new licence:<br/>")
        let mut l_PROCESSING : JV := (JV.str "Processing: <br/>")
        let mut l_END : JV := (JV.str "<br/>End<br/>")
        let mut l_RESULT : JV := (JV.str "Test Result: ")
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "vector") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_TESTING])
                let mut l_serverName : JV := (<- JR.call (<- JR.getField this "vector") "get_1" #[l_index])
                try
                    let mut l_licenseInitInfo : JV := (<- JR.new "LicenseInitInfo" #[])
                    let _ := (<- JR.call l_licenseInitInfo "addServer_1" #[l_serverName])
                    let _ := (<- JR.call (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[]) "write_1" #[l_licenseInitInfo])
                    let mut l_abeClientInformation : JV := (<- JR.callStatic "AbeClientInformationInterfaceFactory" "getInstance_0" #[])
                    let mut l_xmlRpcAbeLicenseClient : JV := (<- JR.new "XmlRpcAbeLicenseRetrievalClient" #[l_abeClientInformation])
                    let mut l_abeLicenseInterface : JV := (<- JR.call l_xmlRpcAbeLicenseClient "get_1" #[JV.null])
                    if JR.truth (<- JR.ne l_abeLicenseInterface JV.null) then
                        let _ := (<- JR.call l_stringBuffer "append_1" #[l_PROCESSING])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_abeLicenseInterface "toString_0" #[])])
                        pure ()
                    let _ := (<- JR.call l_stringBuffer "append_1" #[l_END])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat l_RESULT (<- JR.call l_stringBuffer "toString_0" #[])), this, (JV.str "test")])
                    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                    pure ()
                catch jex1 =>
                    if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                        let mut l_e : JV := jex1
                        let _ := (<- JR.call l_list "add_1" #[l_serverName])
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Test Error: ") (<- JR.call l_stringBuffer "toString_0" #[])), this, (JV.str "test"), l_e])
                        pure ()
                    else
                        throw jex1
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Total Servers Failed: ") (<- JR.call l_list "size_0" #[])) (JV.str " Failed Servers: ")) (<- JR.call l_list "toString_0" #[])), this, (JV.str "test")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Test Error: ") (<- JR.call l_stringBuffer "toString_0" #[])), this, (JV.str "test"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    try
        let mut l_licensingTest : JV := (<- JR.new "LicenseClientAndServerTest" #[l_args])
        let _ := (<- JR.call l_licensingTest "test_0" #[])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "EXCEPTION"), (JV.str "main()"), (JV.str "main()"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_options : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[]) "setFilePath_1" #[(<- JR.concat (<- JR.getStatic "PrintLicenseInitInfo" "PATH") (<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "INIT_PATH"))])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_options))) then break
            let _ := (<- JR.call (<- JR.getField this "vector") "add_1" #[(<- JR.aget l_options l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.lt (<- JR.alen l_options) (JV.int 2)) then
        let mut l_file : JV := (<- JR.new "File" #[(<- JR.concat (<- JR.getStatic "PrintLicenseInitInfo" "PATH") (JV.str "testlicenseservers.txt"))])
        let mut l_reader : JV := (<- JR.new "FileReader" #[l_file])
        let mut l_lineNumberReader : JV := (<- JR.new "LineNumberReader" #[l_reader])
        repeat
            if !(JR.truth (<- JR.call l_lineNumberReader "ready_0" #[])) then break
            let _ := (<- JR.call (<- JR.getField this "vector") "add_1" #[(<- JR.call l_lineNumberReader "readLine_0" #[])])
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "LicenseClientAndServerTest",
    javaName := "org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("vector", JV.null)],
    statics := #[],
    methods := #[
        ("test_0", #[], false, m_test_0), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_1", #["StringArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LicenseClientAndServerTest


