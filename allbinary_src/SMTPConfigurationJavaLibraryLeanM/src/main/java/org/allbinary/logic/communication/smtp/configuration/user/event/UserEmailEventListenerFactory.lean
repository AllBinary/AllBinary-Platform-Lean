-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.user.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventListenerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_userEmailEventConfigurationInterface : JV := (JR.arg jargs 1)
    let mut l_userInterface : JV := (JR.arg jargs 2)
    let mut l_params : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
    let mut l_classes : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
    JR.aset l_classes (JV.int 0) (<- JR.classOf "UserInterface")
    JR.aset l_params (JV.int 0) l_userInterface
    return (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_4" #[l_abeClientInformation, (<- JR.call l_userEmailEventConfigurationInterface "getEventListenerClassPath_0" #[]), l_classes, l_params])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UserEmailEventListenerFactory",
    javaName := "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventListenerFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_3", #["AbeClientInformationInterface", "UserEmailEventConfigurationInterface", "UserInterface"], true, m_getInstance_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventListenerFactory


