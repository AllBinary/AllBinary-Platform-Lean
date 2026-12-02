-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.file.upload
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileUploadData

def jfields (this : JV) : JM JV := do
    JR.setField this "FILE" (JV.str "download_file_permissions.xml")
    JR.setField this "UPLOAD_TO_FILE_PATH" (JV.str "FILE_UPLOAD_UPLOAD_TO_FILE_PATH")
    JR.setField this "FILE_DATA" (JV.str "FILE_UPLOAD_FILE_DATA")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileUploadData" "instance" (<- JR.new "FileUploadData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FileUploadData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileUploadData",
    javaName := "org.allbinary.logic.communication.http.file.upload.FileUploadData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("FILE", JV.null), ("UPLOAD_TO_FILE_PATH", JV.null), ("FILE_DATA", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileUploadData


