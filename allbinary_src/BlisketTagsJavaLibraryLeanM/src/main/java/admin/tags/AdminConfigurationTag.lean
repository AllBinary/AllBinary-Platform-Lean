-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdminConfigurationTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "AdminConfigurationTag" "setTagHelperFactory_1" #[(<- JR.new "AdminConfigurationHelperFactory" #[])])
    let _ := (<- JR.callInherited this "AdminConfigurationTag" "setTagRequestHelperFactory_1" #[(<- JR.new "AdminConfigurationRequestHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "AdminConfigurationTag",
    javaName := "admin.tags.AdminConfigurationTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdminConfigurationTag


