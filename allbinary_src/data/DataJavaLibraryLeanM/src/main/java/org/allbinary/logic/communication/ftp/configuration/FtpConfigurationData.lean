-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.ftp.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FtpConfigurationData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FtpConfigurationData",
    javaName := "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "FTP_NAME")), ("SERVER", (JV.str "FTP_SERVER")), ("PATH", (JV.str "FTP_PATH")), ("USERNAME", (JV.str "FTP_USERNAME")), ("PASSWORD", (JV.str "FTP_PASSWORD"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FtpConfigurationData


