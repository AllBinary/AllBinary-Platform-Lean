-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log.config.type
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogConfigTypes

def jstaticinit0 (this : JV) : JM JV := do
    let _ := (<- JR.callStatic "LogConfigTypes" "init_0" #[])
    pure JV.null

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LogConfigTypes" "LOGGING" (<- JR.new "BasicArrayListD" #[])
    let _ <- jstaticinit0 JV.null
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "Initialize LogconfigTypes"), (JV.str "LogConfigTypes"), (JV.str "init()")])
        let _ := (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[])
        let mut l_loggingInitInfo : JV := (<- JR.new "LoggingInitInfo" #[])
        let mut l_logConfigTypeVector : JV := (<- JR.call l_loggingInitInfo "getTypeList_0" #[])
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Number Of Log Configs: ") (<- JR.call l_loggingInitInfo "getNumberOfLogConfigs_0" #[])), (JV.str "LogConfigTypes"), (JV.str "init()")])
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Number Of Log Config Type Names: ") (<- JR.call l_logConfigTypeVector "size_0" #[])), (JV.str "LogConfigTypes"), (JV.str "init()")])
        let _ := (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "addAllList_1" #[l_logConfigTypeVector])
        let _ := (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "add_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "NETBEANS_MODULE")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "PreLogUtil" "putSE_4" #[(JV.str "Unable to initialize LogConfigTypes"), (JV.str "LogConfigTypes"), (JV.str "init()"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_nameValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeData" "getInstance_0" #[]) "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    let mut l_name : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_nameValueNode])
    let mut l_descriptionValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeData" "getInstance_0" #[]) "DESCRIPTION"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_descriptionValueNode JV.null) then
        let mut l_description : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_descriptionValueNode])
        pure ()
    let mut l_availableLogConfigTypes : JV := (<- JR.getStatic "LogConfigType" "availableLogConfigTypes")
    let mut l_size : JV := (JR.asI (<- JR.call l_availableLogConfigTypes "size_0" #[]))
    let mut l_logConfigType : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_logConfigType := (<- JR.call l_availableLogConfigTypes "get_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_logConfigType "getName_0" #[]) "compareTo_1" #[l_name]) (JV.int 0)) then
                return l_logConfigType
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such LogConfigType: ") l_name)])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LogConfigTypes",
    javaName := "org.allbinary.logic.communication.log.config.type.LogConfigTypes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("JSP_ERROR_NO_FUNCTION", (JV.str "in JSP Not In Function")), ("LOGGING", JV.null)],
    methods := #[
        ("init_0", #[], true, m_init_0), 
        ("getInstance_1", #["Node"], true, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogConfigTypes


