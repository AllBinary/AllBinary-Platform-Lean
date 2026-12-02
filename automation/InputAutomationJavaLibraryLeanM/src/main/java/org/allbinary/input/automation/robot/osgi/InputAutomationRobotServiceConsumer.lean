-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationRobotServiceConsumer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundleContext : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "InputAutomationServiceConsumer" this #[(<- JR.call (<- JR.classOf "InputAutomationRobotServiceInterface") "getName_0" #[]), l_bundleContext, (<- JR.new "InputAutomationRobotOSGIServiceVisitor" #[])]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationRobotServiceConsumer",
    javaName := "org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer",
    super := "InputAutomationServiceConsumer",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_1", #["BundleContext"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationRobotServiceConsumer


