-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCurrentLocation_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "currentLocation")


def m_getCurrentHomeLocation_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "currentHomeLocation")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    let mut l_storeName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    if JR.truth (<- JR.ne l_storeName JV.null) then
        JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
        JR.setField this "currentLocation" (<- JR.call (<- JR.new "Replace" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE"), (JV.str "%20")]) "all_1" #[(<- JR.concat (<- JR.call (<- JR.getField this "storeFrontInterface") "getCurrentHostName_0" #[]) (<- JR.call (<- JR.getField this "storeFrontInterface") "getCurrentHostNamePath_0" #[]))])
        JR.setField this "currentHomeLocation" (<- JR.call (<- JR.new "Replace" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE"), (JV.str "%20")]) "all_1" #[(<- JR.concat (<- JR.call (<- JR.getField this "storeFrontInterface") "getCurrentHomeHostName_0" #[]) (<- JR.call (<- JR.getField this "storeFrontInterface") "getCurrentHomeHostNamePath_0" #[]))])
        pure ()
    else
        let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
        JR.setField this "storeFrontInterface" (<- JR.new "StoreFront" #[])
        JR.setField this "currentLocation" (<- JR.getField l_stringUtil "EMPTY_STRING")
        JR.setField this "currentHomeLocation" (<- JR.getField l_stringUtil "EMPTY_STRING")
        pure ()
    pure this

initialize JR.registerClass {
    name := "StoreFrontHelper",
    javaName := "admin.taghelpers.StoreFrontHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("storeFrontInterface", JV.null), ("currentLocation", JV.null), ("currentHomeLocation", JV.null)],
    statics := #[],
    methods := #[
        ("getCurrentLocation_0", #[], false, m_getCurrentLocation_0), 
        ("getCurrentHomeLocation_0", #[], false, m_getCurrentHomeLocation_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontHelper


