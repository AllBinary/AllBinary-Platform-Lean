-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ToolJPanel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "lineJButton" (<- JR.new "JButton" #[])
    JR.setField this "rectJButton" (<- JR.new "JButton" #[])
    JR.setField this "arcJButton" (<- JR.new "JButton" #[])
    JR.setField this "stringJButton" (<- JR.new "JButton" #[])
    JR.setField this "charJButton" (<- JR.new "JButton" #[])
    JR.setField this "roundRectJButton" (<- JR.new "JButton" #[])
    JR.setField this "imageJButton" (<- JR.new "JButton" #[])
    JR.setField this "fillArcJButton" (<- JR.new "JButton" #[])
    JR.setField this "fillRectJButton" (<- JR.new "JButton" #[])
    JR.setField this "fillRoundRectJButton" (<- JR.new "JButton" #[])
    JR.setField this "dottedLineJButton" (<- JR.new "JButton" #[])
    JR.setField this "dottedRectButton" (<- JR.new "JButton" #[])
    JR.setField this "dottedArcJButton" (<- JR.new "JButton" #[])
    JR.setField this "dottedFillRectJButton" (<- JR.new "JButton" #[])
    JR.setField this "dottedFillArcJButton" (<- JR.new "JButton" #[])
    JR.setField this "dottedFillRountRectJButton" (<- JR.new "JButton" #[])
    JR.setField this "colorJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "colorJList" (<- JR.new "JList" #[])
    let _ := (<- JR.callInherited this "ToolJPanel" "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 17), (JV.int 1)])])
    let _ := (<- JR.call (<- JR.getField this "lineJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "lineJButton") "setText_1" #[(<- JR.callStatic "LinesGraphicItem" "getStaticName_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "lineJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "lineJButton")])
    let _ := (<- JR.call (<- JR.getField this "rectJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "rectJButton") "setText_1" #[(JV.str "Rect")])
    let _ := (<- JR.call (<- JR.getField this "rectJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "rectJButton")])
    let _ := (<- JR.call (<- JR.getField this "arcJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "arcJButton") "setText_1" #[(JV.str "Arc")])
    let _ := (<- JR.call (<- JR.getField this "arcJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon3" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "arcJButton")])
    let _ := (<- JR.call (<- JR.getField this "stringJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "stringJButton") "setText_1" #[(JV.str "String")])
    let _ := (<- JR.call (<- JR.getField this "stringJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon4" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "stringJButton")])
    let _ := (<- JR.call (<- JR.getField this "charJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "charJButton") "setText_1" #[(JV.str "Char")])
    let _ := (<- JR.call (<- JR.getField this "charJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon5" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "charJButton")])
    let _ := (<- JR.call (<- JR.getField this "roundRectJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "roundRectJButton") "setText_1" #[(JV.str "Round Rect")])
    let _ := (<- JR.call (<- JR.getField this "roundRectJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon6" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "roundRectJButton")])
    let _ := (<- JR.call (<- JR.getField this "imageJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "imageJButton") "setText_1" #[(JV.str "Image")])
    let _ := (<- JR.call (<- JR.getField this "imageJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon7" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "imageJButton")])
    let _ := (<- JR.call (<- JR.getField this "fillArcJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "fillArcJButton") "setText_1" #[(JV.str "Fill Arc")])
    let _ := (<- JR.call (<- JR.getField this "fillArcJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon8" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "fillArcJButton")])
    let _ := (<- JR.call (<- JR.getField this "fillRectJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "fillRectJButton") "setText_1" #[(JV.str "Fill Rect")])
    let _ := (<- JR.call (<- JR.getField this "fillRectJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon9" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "fillRectJButton")])
    let _ := (<- JR.call (<- JR.getField this "fillRoundRectJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "fillRoundRectJButton") "setText_1" #[(JV.str "Fill Rnd Rect")])
    let _ := (<- JR.call (<- JR.getField this "fillRoundRectJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon10" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "fillRoundRectJButton")])
    let _ := (<- JR.call (<- JR.getField this "dottedLineJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "dottedLineJButton") "setText_1" #[(JV.str "Dot Line")])
    let _ := (<- JR.call (<- JR.getField this "dottedLineJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon11" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "dottedLineJButton")])
    let _ := (<- JR.call (<- JR.getField this "dottedRectButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "dottedRectButton") "setText_1" #[(JV.str "Dot Rect")])
    let _ := (<- JR.call (<- JR.getField this "dottedRectButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon12" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "dottedRectButton")])
    let _ := (<- JR.call (<- JR.getField this "dottedArcJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "dottedArcJButton") "setText_1" #[(JV.str "Dot Arc")])
    let _ := (<- JR.call (<- JR.getField this "dottedArcJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon13" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "dottedArcJButton")])
    let _ := (<- JR.call (<- JR.getField this "dottedFillRectJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "dottedFillRectJButton") "setText_1" #[(JV.str "Dot Fill Rect")])
    let _ := (<- JR.call (<- JR.getField this "dottedFillRectJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon14" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "dottedFillRectJButton")])
    let _ := (<- JR.call (<- JR.getField this "dottedFillArcJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "dottedFillArcJButton") "setText_1" #[(JV.str "Dot Fill Arc")])
    let _ := (<- JR.call (<- JR.getField this "dottedFillArcJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon15" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "dottedFillArcJButton")])
    let _ := (<- JR.call (<- JR.getField this "dottedFillRountRectJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "dottedFillRountRectJButton") "setText_1" #[(JV.str "Dot Fill Rnd Rect")])
    let _ := (<- JR.call (<- JR.getField this "dottedFillRountRectJButton") "addMouseListener_1" #[(<- JR.newWith "ToolJPanel_jAnon16" this #[] #[])])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "dottedFillRountRectJButton")])
    let _ := (<- JR.call (<- JR.getField this "colorJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
    let _ := (<- JR.call (<- JR.getField this "colorJPanel") "add_1" #[(<- JR.getField this "colorJList")])
    let _ := (<- JR.callInherited this "ToolJPanel" "add_1" #[(<- JR.getField this "colorJPanel")])
    pure JV.null


def m_dottedFillRountRectJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "dottedFillRountRectJButton") "getText_0" #[])])
    pure JV.null


def m_dottedFillArcJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "dottedFillArcJButton") "getText_0" #[])])
    pure JV.null


def m_dottedFillRectJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "dottedFillRectJButton") "getText_0" #[])])
    pure JV.null


def m_dottedArcJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "dottedArcJButton") "getText_0" #[])])
    pure JV.null


def m_dottedRectButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "dottedRectButton") "getText_0" #[])])
    pure JV.null


def m_dottedLineJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "dottedLineJButton") "getText_0" #[])])
    pure JV.null


def m_fillRoundRectJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "fillRoundRectJButton") "getText_0" #[])])
    pure JV.null


def m_fillRectJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "fillRectJButton") "getText_0" #[])])
    pure JV.null


def m_fillArcJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "fillArcJButton") "getText_0" #[])])
    pure JV.null


def m_imageJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "imageJButton") "getText_0" #[])])
    pure JV.null


def m_roundRectJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "roundRectJButton") "getText_0" #[])])
    pure JV.null


def m_charJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "charJButton") "getText_0" #[])])
    pure JV.null


def m_stringJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "stringJButton") "getText_0" #[])])
    pure JV.null


def m_arcJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "arcJButton") "getText_0" #[])])
    pure JV.null


def m_rectJButtonMouseClicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "rectJButton") "getText_0" #[])])
    pure JV.null


def m_lineJButtonMouseClicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "setSelectedTool_1" #[(<- JR.call (<- JR.getField this "lineJButton") "getText_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "ToolJPanel",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("arcJButton", JV.null), ("charJButton", JV.null), ("colorJList", JV.null), ("colorJPanel", JV.null), ("dottedArcJButton", JV.null), ("dottedFillArcJButton", JV.null), ("dottedFillRectJButton", JV.null), ("dottedFillRountRectJButton", JV.null), ("dottedLineJButton", JV.null), ("dottedRectButton", JV.null), ("fillArcJButton", JV.null), ("fillRectJButton", JV.null), ("fillRoundRectJButton", JV.null), ("imageJButton", JV.null), ("lineJButton", JV.null), ("rectJButton", JV.null), ("roundRectJButton", JV.null), ("stringJButton", JV.null)],
    statics := #[],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("dottedFillRountRectJButtonMousePressed_1", #["MouseEvent"], false, m_dottedFillRountRectJButtonMousePressed_1), 
        ("dottedFillArcJButtonMousePressed_1", #["MouseEvent"], false, m_dottedFillArcJButtonMousePressed_1), 
        ("dottedFillRectJButtonMousePressed_1", #["MouseEvent"], false, m_dottedFillRectJButtonMousePressed_1), 
        ("dottedArcJButtonMousePressed_1", #["MouseEvent"], false, m_dottedArcJButtonMousePressed_1), 
        ("dottedRectButtonMousePressed_1", #["MouseEvent"], false, m_dottedRectButtonMousePressed_1), 
        ("dottedLineJButtonMousePressed_1", #["MouseEvent"], false, m_dottedLineJButtonMousePressed_1), 
        ("fillRoundRectJButtonMousePressed_1", #["MouseEvent"], false, m_fillRoundRectJButtonMousePressed_1), 
        ("fillRectJButtonMousePressed_1", #["MouseEvent"], false, m_fillRectJButtonMousePressed_1), 
        ("fillArcJButtonMousePressed_1", #["MouseEvent"], false, m_fillArcJButtonMousePressed_1), 
        ("imageJButtonMousePressed_1", #["MouseEvent"], false, m_imageJButtonMousePressed_1), 
        ("roundRectJButtonMousePressed_1", #["MouseEvent"], false, m_roundRectJButtonMousePressed_1), 
        ("charJButtonMousePressed_1", #["MouseEvent"], false, m_charJButtonMousePressed_1), 
        ("stringJButtonMousePressed_1", #["MouseEvent"], false, m_stringJButtonMousePressed_1), 
        ("arcJButtonMousePressed_1", #["MouseEvent"], false, m_arcJButtonMousePressed_1), 
        ("rectJButtonMouseClicked_1", #["MouseEvent"], false, m_rectJButtonMouseClicked_1), 
        ("lineJButtonMouseClicked_1", #["MouseEvent"], false, m_lineJButtonMouseClicked_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel


namespace jclass_ToolJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mouseClicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "lineJButtonMouseClicked_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon1",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$1",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mouseClicked_1", #["MouseEvent"], false, m_mouseClicked_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon1


namespace jclass_ToolJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mouseClicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "rectJButtonMouseClicked_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon2",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$2",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mouseClicked_1", #["MouseEvent"], false, m_mouseClicked_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon2


namespace jclass_ToolJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "arcJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon3",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$3",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon3


namespace jclass_ToolJPanel_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "stringJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon4",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$4",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon4


namespace jclass_ToolJPanel_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "charJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon5",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$5",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon5


namespace jclass_ToolJPanel_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "roundRectJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon6",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$6",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon6


namespace jclass_ToolJPanel_jAnon7

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "imageJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon7",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$7",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon7


namespace jclass_ToolJPanel_jAnon8

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "fillArcJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon8",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$8",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon8


namespace jclass_ToolJPanel_jAnon9

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "fillRectJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon9",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$9",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon9


namespace jclass_ToolJPanel_jAnon10

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "fillRoundRectJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon10",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$10",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon10


namespace jclass_ToolJPanel_jAnon11

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "dottedLineJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon11",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$11",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon11


namespace jclass_ToolJPanel_jAnon12

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "dottedRectButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon12",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$12",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon12


namespace jclass_ToolJPanel_jAnon13

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "dottedArcJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon13",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$13",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon13


namespace jclass_ToolJPanel_jAnon14

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "dottedFillRectJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon14",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$14",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon14


namespace jclass_ToolJPanel_jAnon15

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "dottedFillArcJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon15",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$15",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon15


namespace jclass_ToolJPanel_jAnon16

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "dottedFillRountRectJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolJPanel_jAnon16",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$16",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolJPanel_jAnon16


