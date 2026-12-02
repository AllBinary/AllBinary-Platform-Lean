-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.file.upload
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbFileUpload

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getItemIterator_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "FileUpload" this "getItemIterator_1" #[(<- JR.new "ServletRequestContext" #[l_request])])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileItemFactory : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "FileUpload" this #[l_fileItemFactory]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbFileUpload",
    javaName := "org.allbinary.logic.communication.http.file.upload.AbFileUpload",
    super := "FileUpload",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getItemIterator_1", #["HttpServletRequest"], false, m_getItemIterator_1), 
        ("jinit_1", #["FileItemFactory"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbFileUpload


