-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.proxy
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InterfaceCastProxy

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_newInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "Proxy" "newProxyInstance_3" #[(<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getClassLoader_0" #[]), (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getInterfaces_0" #[]), (<- JR.new "InterfaceCastProxy" #[l_anyType])])


def m_invoke_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_proxyObject : JV := (JR.arg jargs 0)
    let mut l_proxyMethod : JV := (JR.arg jargs 1)
    let mut l_proxyArgs : JV := (JR.arg jargs 2)
    let mut l_methodName : JV := (<- JR.call l_proxyMethod "getName_0" #[])
    let mut l_realMethod : JV := (<- JR.call (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[]) "getMethod_2" #[l_methodName, (<- JR.call l_proxyMethod "getParameterTypes_0" #[])])
    if JR.truth (JR.not (<- JR.call l_realMethod "isAccessible_0" #[])) then
        let _ := (<- JR.call l_realMethod "setAccessible_1" #[(JV.bool true)])
        pure ()
    return (<- JR.call l_proxyMethod "invoke_2" #[(<- JR.getField this "anyType"), l_proxyArgs])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "anyType" l_anyType
    pure this

initialize JR.registerClass {
    name := "InterfaceCastProxy",
    javaName := "org.allbinary.logic.java.proxy.InterfaceCastProxy",
    super := "Object",
    interfaces := #["InvocationHandler"],
    isInterface := false,
    fields := #[("anyType", JV.null)],
    statics := #[],
    methods := #[
        ("newInstance_1", #["Any"], true, m_newInstance_1), 
        ("invoke_3", #["Any", "Method", "AnyArr"], false, m_invoke_3), 
        ("jinit_1", #["Any"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InterfaceCastProxy


