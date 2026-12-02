-- Generated Code Do Not Modify
-- package org.allbinary.game.testgamedemo
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_R

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "R",
    javaName := "org.allbinary.game.testgamedemo.R",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_R


namespace jclass_R_attr

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "R_attr",
    javaName := "org.allbinary.game.testgamedemo.R$attr",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_R_attr


namespace jclass_R_drawable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "R_drawable",
    javaName := "org.allbinary.game.testgamedemo.R$drawable",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("testgamedemo_icon", (JR.asI (JV.int (JR.wrapI 0x7f020000)))), ("testgamedemo_wait_256_by_256", (JR.asI (JV.int (JR.wrapI 0x7f020001))))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_R_drawable


namespace jclass_R_id

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "R_id",
    javaName := "org.allbinary.game.testgamedemo.R$id",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("ad_area_bottom", (JR.asI (JV.int (JR.wrapI 0x7f060002)))), ("ad_area_left", (JR.asI (JV.int (JR.wrapI 0x7f060003)))), ("ad_area_right", (JR.asI (JV.int (JR.wrapI 0x7f060004)))), ("ad_area_top", (JR.asI (JV.int (JR.wrapI 0x7f060001)))), ("testgamedemo", (JR.asI (JV.int (JR.wrapI 0x7f060000)))), ("testgamedemo_gl", (JR.asI (JV.int (JR.wrapI 0x7f060005))))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_R_id


namespace jclass_R_layout

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "R_layout",
    javaName := "org.allbinary.game.testgamedemo.R$layout",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("testgamedemo_ad_overlay_layout", (JR.asI (JV.int (JR.wrapI 0x7f030000)))), ("testgamedemo_gl_layout", (JR.asI (JV.int (JR.wrapI 0x7f030001)))), ("testgamedemo_layout", (JR.asI (JV.int (JR.wrapI 0x7f030002))))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_R_layout


namespace jclass_R_raw

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "R_raw",
    javaName := "org.allbinary.game.testgamedemo.R$raw",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("error", (JR.asI (JV.int (JR.wrapI 0x7f040000)))), ("licenseinitdata", (JR.asI (JV.int (JR.wrapI 0x7f040001)))), ("partner", (JR.asI (JV.int (JR.wrapI 0x7f040002)))), ("select", (JR.asI (JV.int (JR.wrapI 0x7f040003)))), ("test", (JR.asI (JV.int (JR.wrapI 0x7f040004)))), ("testgamedemo_wait_256_by_256", (JR.asI (JV.int (JR.wrapI 0x7f040005)))), ("ouya_a", (JR.asI (JV.int (JR.wrapI 0x7f040012)))), ("ouya_key", (JR.asI (JV.int (JR.wrapI 0x7f040013)))), ("ouya_o", (JR.asI (JV.int (JR.wrapI 0x7f040014)))), ("ouya_u", (JR.asI (JV.int (JR.wrapI 0x7f040015)))), ("ouya_y", (JR.asI (JV.int (JR.wrapI 0x7f040016)))), ("touch_button_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040026)))), ("touch_button_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040027)))), ("touch_button_create_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040028)))), ("touch_button_create_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040029)))), ("touch_button_down_arrow_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f04002a)))), ("touch_button_down_arrow_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f04002b)))), ("touch_button_generic_action_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f04002c)))), ("touch_button_generic_action_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f04002d)))), ("touch_button_join_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f04002e)))), ("touch_button_join_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f04002f)))), ("touch_button_leave_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040030)))), ("touch_button_leave_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040031)))), ("touch_button_login_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040032)))), ("touch_button_login_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040033)))), ("touch_button_next_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040034)))), ("touch_button_next_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040035)))), ("touch_button_refresh_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040036)))), ("touch_button_refresh_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040037)))), ("touch_button_start_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040038)))), ("touch_button_start_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040039)))), ("touch_button_add_local_player_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040038)))), ("touch_button_add_local_player_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040039)))), ("touch_button_strafe_left_arrow_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f04003a)))), ("touch_button_strafe_left_arrow_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f04003b)))), ("touch_button_strafe_right_arrow_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f04003c)))), ("touch_button_strafe_right_arrow_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f04003d)))), ("touch_button_turn_left_arrow_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f04003e)))), ("touch_button_turn_left_arrow_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f04003f)))), ("touch_button_turn_right_arrow_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040040)))), ("touch_button_turn_right_arrow_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040041)))), ("touch_button_up_arrow_128_by_128", (JR.asI (JV.int (JR.wrapI 0x7f040042)))), ("touch_button_up_arrow_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040043)))), ("touch_button_generic_action_arrow_64_by_64", (JR.asI (JV.int (JR.wrapI 0x7f040009))))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_R_raw


namespace jclass_R_string

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "R_string",
    javaName := "org.allbinary.game.testgamedemo.R$string",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("progressbar_in_title_string", (JR.asI (JV.int (JR.wrapI 0x7f050001)))), ("testgamedemo_app_name", (JR.asI (JV.int (JR.wrapI 0x7f050000))))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_R_string


