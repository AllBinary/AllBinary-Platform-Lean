-- Generated Code Do Not Modify
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AppTest

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_testAddition_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "Assertions" "assertEquals_2" #[(JV.int 2), (<- JR.add (JV.int 1) (JV.int 1))])
    pure JV.null


def m_testStringEquality_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expected : JV := (JV.str "Hello World!")
    let mut l_actual : JV := (JV.str "Hello World!")
    let _ := (<- JR.callStatic "Assertions" "assertEquals_2" #[l_expected, l_actual])
    pure JV.null


def m_testBooleanAssertions_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "Assertions" "assertTrue_1" #[(JV.bool true)])
    let _ := (<- JR.callStatic "Assertions" "assertFalse_1" #[(JV.bool false)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AppTest",
    javaName := "AppTest",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("testAddition_0", #[], false, m_testAddition_0), 
        ("testStringEquality_0", #[], false, m_testStringEquality_0), 
        ("testBooleanAssertions_0", #[], false, m_testBooleanAssertions_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AppTest


