-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DesktopBundle

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "bundle") "start_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_bundleContext : JV := (<- JR.callStatic "InputAutomationBundleActivator" "getBundleContext_0" #[])
    if JR.truth (<- JR.ne l_bundleContext JV.null) then
        let mut l_bundleArray : JV := (<- JR.call l_bundleContext "getBundles_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bundleArray))) then break
                let mut l_bundle : JV := (<- JR.aget l_bundleArray l_index)
                let mut l_symbolicName : JV := (<- JR.call l_bundle "getSymbolicName_0" #[])
                if JR.truth (<- JR.eq (<- JR.call l_symbolicName "compareTo_1" #[(<- JR.getStatic "DesktopBundle" "DESKTOP_SYMBOLIC_NAME")]) (JV.int 0)) then
                    JR.setField this "bundle" l_bundle
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        let mut l_textJDialog : JV := (<- JR.new "BasicTextJDialog" #[(JV.str "BundlContext is Null")])
        let _ := (<- JR.call l_textJDialog "setVisible_1" #[(JV.bool true)])
        pure ()
    pure this

initialize JR.registerClass {
    name := "DesktopBundle",
    javaName := "org.allbinary.input.automation.osgi.DesktopBundle",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("bundle", JV.null)],
    statics := #[("DESKTOP_SYMBOLIC_NAME", (JV.str "org.knopflerfish.bundle.desktop"))],
    methods := #[
        ("start_0", #[], false, m_start_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DesktopBundle


