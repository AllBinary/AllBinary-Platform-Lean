-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.file.upload
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HttpFilePermissions

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "userRoles" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "file") "isFile_0" #[])


def m_getUserRoles_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userRoles")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fullPath : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "file" (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.new "AbPath" #[(<- JR.call l_fullPath "toFileSystemString_0" #[]), (<- JR.getField (<- JR.callStatic "FileUploadData" "getInstance_0" #[]) "FILE")])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Loading Privileges: ") (<- JR.call l_fullPath "toFileSystemString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    if JR.truth (<- JR.call this "isFile_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "userRoles") "add_1" #[(<- JR.getField (<- JR.callStatic "BasicUserRoleFactory" "getInstance_0" #[]) "ADMINISTRATOR")])
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "User Roles: ") (<- JR.getField this "userRoles")), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "HttpFilePermissions",
    javaName := "org.allbinary.logic.communication.http.file.upload.HttpFilePermissions",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("file", JV.null), ("userRoles", JV.null)],
    statics := #[],
    methods := #[
        ("isFile_0", #[], false, m_isFile_0), 
        ("getUserRoles_0", #[], false, m_getUserRoles_0), 
        ("jinit_1", #["AbPath"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HttpFilePermissions


