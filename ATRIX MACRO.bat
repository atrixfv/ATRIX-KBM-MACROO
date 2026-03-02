
ahk_script = '''; ATRIX MACRO V1 - Fortnite Macro System
; AutoHotkey v2 Script
; Created for educational purposes

#Requires AutoHotkey v2.0
#SingleInstance Force
#MaxThreadsPerHotkey 2

; ==================== CONFIGURATION ====================
global Config := {
    DoubleEdit: {
        Enabled: false,
        Key: "F",
        SecondaryKey: "G",
        Delay: 50
    },
    DragMacro: {
        Enabled: false,
        Key: "V",
        ResetKey: "R",
        Sensitivity: 5
    },
    AutoBuild: {
        Enabled: false,
        Key90s: "Z",
        KeyBox: "X", 
        KeyRamp: "C",
        KeyEdit: "F",
        Speed: 4
    },
    Settings: {
        EditDelay: 50,
        BuildSpeed: 4,
        DragSensitivity: 5
    }
}

; ==================== GUI SETUP ====================
TraySetIcon("shell32.dll", 259)

; Create Main GUI
MainGui := Gui("+AlwaysOnTop +Resize", "ATRIX MACRO V1")
MainGui.SetFont("s10 bold", "Segoe UI")
MainGui.BackColor := "0x0a0a0a"

; Title
MainGui.AddText("xm w400 c00ffff Center", "═══════════════════════════════════")
TitleText := MainGui.AddText("xm w400 c00ffff Center", "⚡ ATRIX MACRO V1 ⚡")
TitleText.SetFont("s16 bold", "Consolas")
MainGui.AddText("xm w400 c00ffff Center", "═══════════════════════════════════")

; Status Bar
MainGui.AddText("xm y+10 w400 c888888 Center", "Status: ")
StatusText := MainGui.AddText("w400 c00ff00 Center", "● SYSTEM READY")
StatusText.SetFont("s11 bold")

; ==================== DOUBLE EDIT SECTION ====================
MainGui.AddText("xm y+20 w400 cff00ff", "═══════════════════════════════════")
MainGui.AddText("xm w400 cffffff", "🎯 DOUBLE EDIT MACRO")
MainGui.AddText("xm w400 c888888", "Fast double edits for box fighting")

; Double Edit Toggle
MainGui.AddText("xm y+10 w200 cffffff", "Enable Double Edit:")
DEToggle := MainGui.AddCheckbox("x+10 yp w150 vDoubleEditToggle", " OFF")
DEToggle.OnEvent("Click", ToggleDoubleEdit)

; Double Edit Keys
MainGui.AddText("xm y+10 w150 c00ffff", "Activation Key:")
DEKeyBtn := MainGui.AddButton("x+10 yp w80 h25", Config.DoubleEdit.Key)
DEKeyBtn.OnEvent("Click", SetDEKey)
DEKeyBtn.SetFont("s9 bold", "Consolas")

MainGui.AddText("x+20 yp w150 c00ffff", "Secondary Key:")
DESecondaryBtn := MainGui.AddButton("x+10 yp w80 h25", Config.DoubleEdit.SecondaryKey)
DESecondaryBtn.OnEvent("Click", SetDESecondaryKey)
DESecondaryBtn.SetFont("s9 bold", "Consolas")

; ==================== DRAG MACRO SECTION ====================
MainGui.AddText("xm y+20 w400 cff00ff", "═══════════════════════════════════")
MainGui.AddText("xm w400 cffffff", "🖱️ DRAG MACRO")
MainGui.AddText("xm w400 c888888", "Automated drag editing with reset")

; Drag Toggle
MainGui.AddText("xm y+10 w200 cffffff", "Enable Drag Macro:")
DragToggle := MainGui.AddCheckbox("x+10 yp w150 vDragToggle", " OFF")
DragToggle.OnEvent("Click", ToggleDragMacro)

; Drag Keys
MainGui.AddText("xm y+10 w150 c00ffff", "Drag Key:")
DragKeyBtn := MainGui.AddButton("x+10 yp w80 h25", Config.DragMacro.Key)
DragKeyBtn.OnEvent("Click", SetDragKey)
DragKeyBtn.SetFont("s9 bold", "Consolas")

MainGui.AddText("x+20 yp w150 c00ffff", "Reset Key:")
DragResetBtn := MainGui.AddButton("x+10 yp w80 h25", Config.DragMacro.ResetKey)
DragResetBtn.OnEvent("Click", SetDragResetKey)
DragResetBtn.SetFont("s9 bold", "Consolas")

; ==================== AUTO BUILD SECTION ====================
MainGui.AddText("xm y+20 w400 cff00ff", "═══════════════════════════════════")
MainGui.AddText("xm w400 cffffff", "🏗️ AUTO BUILD MACRO")
MainGui.AddText("xm w400 c888888", "Instant 90s, boxes, and ramp rushes")

; Build Toggle
MainGui.AddText("xm y+10 w200 cffffff", "Enable Auto Build:")
BuildToggle := MainGui.AddCheckbox("x+10 yp w150 vBuildToggle", " OFF")
BuildToggle.OnEvent("Click", ToggleAutoBuild)

; Build Keys Grid
MainGui.AddText("xm y+10 w80 c00ffff", "90s Key:")
Build90sBtn := MainGui.AddButton("x+5 yp w60 h25", Config.AutoBuild.Key90s)
Build90sBtn.OnEvent("Click", SetBuild90sKey)
Build90sBtn.SetFont("s9 bold", "Consolas")

MainGui.AddText("x+15 yp w80 c00ffff", "Box Key:")
BuildBoxBtn := MainGui.AddButton("x+5 yp w60 h25", Config.AutoBuild.KeyBox)
BuildBoxBtn.OnEvent("Click", SetBuildBoxKey)
BuildBoxBtn.SetFont("s9 bold", "Consolas")

MainGui.AddText("x+15 yp w80 c00ffff", "Ramp:")
BuildRampBtn := MainGui.AddButton("x+5 yp w60 h25", Config.AutoBuild.KeyRamp)
BuildRampBtn.OnEvent("Click", SetBuildRampKey)
BuildRampBtn.SetFont("s9 bold", "Consolas")

MainGui.AddText("x+15 yp w80 c00ffff", "Edit:")
BuildEditBtn := MainGui.AddButton("x+5 yp w60 h25", Config.AutoBuild.KeyEdit)
BuildEditBtn.OnEvent("Click", SetBuildEditKey)
BuildEditBtn.SetFont("s9 bold", "Consolas")

; ==================== SETTINGS SECTION ====================
MainGui.AddText("xm y+20 w400 cff00ff", "═══════════════════════════════════")
MainGui.AddText("xm w400 cffffff", "⚙️ ADVANCED SETTINGS")

; Edit Delay Slider
MainGui.AddText("xm y+10 w200 c00ffff", "Edit Delay (ms):")
EditDelayText := MainGui.AddText("x+10 yp w100 cffffff", Config.Settings.EditDelay " ms")
EditDelaySlider := MainGui.AddSlider("xm w380 Range10-200 vEditDelaySlider", Config.Settings.EditDelay)
EditDelaySlider.OnEvent("Change", UpdateEditDelay)

; Build Speed Slider
MainGui.AddText("xm y+10 w200 c00ffff", "Build Speed:")
BuildSpeedText := MainGui.AddText("x+10 yp w100 cffffff", "Fast")
BuildSpeedSlider := MainGui.AddSlider("xm w380 Range1-5 vBuildSpeedSlider", Config.Settings.BuildSpeed)
BuildSpeedSlider.OnEvent("Change", UpdateBuildSpeed)

; Drag Sensitivity Slider
MainGui.AddText("xm y+10 w200 c00ffff", "Drag Sensitivity:")
DragSensText := MainGui.AddText("x+10 yp w100 cffffff", "Medium")
DragSensSlider := MainGui.AddSlider("xm w380 Range1-10 vDragSensSlider", Config.Settings.DragSensitivity)
DragSensSlider.OnEvent("Change", UpdateDragSens)

; ==================== CONTROL BUTTONS ====================
MainGui.AddText("xm y+20 w400 cff00ff", "═══════════════════════════════════")

SaveBtn := MainGui.AddButton("xm w120 h35", "💾 SAVE")
SaveBtn.OnEvent("Click", SaveConfig)
SaveBtn.SetFont("s9 bold")
SaveBtn.BackColor := "0x00ffff"

LoadBtn := MainGui.AddButton("x+20 yp w120 h35", "📂 LOAD")
LoadBtn.OnEvent("Click", LoadConfig)
LoadBtn.SetFont("s9 bold")

ResetBtn := MainGui.AddButton("x+20 yp w120 h35", "🔄 RESET")
ResetBtn.OnEvent("Click", ResetConfig)
ResetBtn.SetFont("s9 bold")

ExitBtn := MainGui.AddButton("xm y+15 w400 h35 cRed", "❌ EXIT ATRIX MACRO")
ExitBtn.OnEvent("Click", ExitApp)
ExitBtn.SetFont("s11 bold")

; Footer
MainGui.AddText("xm y+10 w400 c666666 Center", "ATRIX MACRO V1 | For Educational Use Only")
MainGui.AddText("xm w400 c666666 Center", "Press F12 to Toggle Overlay | F11 for Emergency Stop")

; ==================== HOTKEYS ====================
Hotkey("F12", ToggleGUI)
Hotkey("F11", EmergencyStop)

; ==================== FUNCTIONS ====================

ToggleDoubleEdit(*) {
    Config.DoubleEdit.Enabled := DEToggle.Value
    DEToggle.Text := Config.DoubleEdit.Enabled ? " ON ✓" : " OFF"
    UpdateStatus()
    
    if (Config.DoubleEdit.Enabled) {
        Hotkey(Config.DoubleEdit.Key, ExecuteDoubleEdit, "On")
    } else {
        Hotkey(Config.DoubleEdit.Key, ExecuteDoubleEdit, "Off")
    }
}

ToggleDragMacro(*) {
    Config.DragMacro.Enabled := DragToggle.Value
    DragToggle.Text := Config.DragMacro.Enabled ? " ON ✓" : " OFF"
    UpdateStatus()
    
    if (Config.DragMacro.Enabled) {
        Hotkey(Config.DragMacro.Key, ExecuteDragMacro, "On")
        Hotkey(Config.DragMacro.ResetKey, ExecuteDragReset, "On")
    } else {
        Hotkey(Config.DragMacro.Key, ExecuteDragMacro, "Off")
        Hotkey(Config.DragMacro.ResetKey, ExecuteDragReset, "Off")
    }
}

ToggleAutoBuild(*) {
    Config.AutoBuild.Enabled := BuildToggle.Value
    BuildToggle.Text := Config.AutoBuild.Enabled ? " ON ✓" : " OFF"
    UpdateStatus()
    
    if (Config.AutoBuild.Enabled) {
        Hotkey(Config.AutoBuild.Key90s, Execute90s, "On")
        Hotkey(Config.AutoBuild.KeyBox, ExecuteBox, "On")
        Hotkey(Config.AutoBuild.KeyRamp, ExecuteRamp, "On")
    } else {
        Hotkey(Config.AutoBuild.Key90s, Execute90s, "Off")
        Hotkey(Config.AutoBuild.KeyBox, ExecuteBox, "Off")
        Hotkey(Config.AutoBuild.KeyRamp, ExecuteRamp, "Off")
    }
}

; Key Setting Functions
SetDEKey(*) {
    newKey := KeyCaptureGUI("Double Edit Activation Key")
    if (newKey) {
        Config.DoubleEdit.Key := newKey
        DEKeyBtn.Text := newKey
        if (Config.DoubleEdit.Enabled) {
            Hotkey(Config.DoubleEdit.Key, ExecuteDoubleEdit, "On")
        }
    }
}

SetDESecondaryKey(*) {
    newKey := KeyCaptureGUI("Double Edit Secondary Key")
    if (newKey) {
        Config.DoubleEdit.SecondaryKey := newKey
        DESecondaryBtn.Text := newKey
    }
}

SetDragKey(*) {
    newKey := KeyCaptureGUI("Drag Macro Key")
    if (newKey) {
        Config.DragMacro.Key := newKey
        DragKeyBtn.Text := newKey
        if (Config.DragMacro.Enabled) {
            Hotkey(Config.DragMacro.Key, ExecuteDragMacro, "On")
        }
    }
}

SetDragResetKey(*) {
    newKey := KeyCaptureGUI("Drag Reset Key")
    if (newKey) {
        Config.DragMacro.ResetKey := newKey
        DragResetBtn.Text := newKey
        if (Config.DragMacro.Enabled) {
            Hotkey(Config.DragMacro.ResetKey, ExecuteDragReset, "On")
        }
    }
}

SetBuild90sKey(*) {
    newKey := KeyCaptureGUI("90s Build Key")
    if (newKey) {
        Config.AutoBuild.Key90s := newKey
        Build90sBtn.Text := newKey
        if (Config.AutoBuild.Enabled) {
            Hotkey(Config.AutoBuild.Key90s, Execute90s, "On")
        }
    }
}

SetBuildBoxKey(*) {
    newKey := KeyCaptureGUI("Box Build Key")
    if (newKey) {
        Config.AutoBuild.KeyBox := newKey
        BuildBoxBtn.Text := newKey
        if (Config.AutoBuild.Enabled) {
            Hotkey(Config.AutoBuild.KeyBox, ExecuteBox, "On")
        }
    }
}

SetBuildRampKey(*) {
    newKey := KeyCaptureGUI("Ramp Rush Key")
    if (newKey) {
        Config.AutoBuild.KeyRamp := newKey
        BuildRampBtn.Text := newKey
        if (Config.AutoBuild.Enabled) {
            Hotkey(Config.AutoBuild.KeyRamp, ExecuteRamp, "On")
        }
    }
}

SetBuildEditKey(*) {
    newKey := KeyCaptureGUI("Build Edit Key")
    if (newKey) {
        Config.AutoBuild.KeyEdit := newKey
        BuildEditBtn.Text := newKey
    }
}

; Key Capture GUI
KeyCaptureGUI(prompt) {
    CaptureGui := Gui("+AlwaysOnTop +ToolWindow", "Set Keybinding")
    CaptureGui.SetFont("s12 bold", "Segoe UI")
    CaptureGui.BackColor := "0x1a1a2e"
    
    CaptureGui.AddText("w300 c00ffff Center", prompt)
    CaptureGui.AddText("w300 cffffff Center", "Press any key...")
    
    capturedKey := ""
    
    CaptureGui.OnEvent("Close", (*) => capturedKey := "")
    CaptureGui.Show("w320 h150 Center")
    
    ; Wait for key press
    Loop {
        Sleep(50)
        if (!WinExist("Set Keybinding"))
            break
        
        ; Check for key press using InputHook
        ih := InputHook("L1 T1")
        ih.Start()
        ih.Wait()
        
        if (ih.Input) {
            capturedKey := ih.Input
            break
        }
    }
    
    CaptureGui.Destroy()
    return capturedKey
}

; Slider Update Functions
UpdateEditDelay(*) {
    Config.Settings.EditDelay := EditDelaySlider.Value
    EditDelayText.Text := EditDelaySlider.Value " ms"
    Config.DoubleEdit.Delay := EditDelaySlider.Value
}

UpdateBuildSpeed(*) {
    Config.Settings.BuildSpeed := BuildSpeedSlider.Value
    speeds := ["Very Slow", "Slow", "Normal", "Fast", "Turbo"]
    BuildSpeedText.Text := speeds[BuildSpeedSlider.Value]
    Config.AutoBuild.Speed := BuildSpeedSlider.Value
}

UpdateDragSens(*) {
    Config.Settings.DragSensitivity := DragSensSlider.Value
    sens := ["Very Low", "Low", "Med-Low", "Medium", "Med-High", "High", "Very High", "Ultra", "Extreme", "Max"]
    DragSensText.Text := sens[DragSensSlider.Value]
    Config.DragMacro.Sensitivity := DragSensSlider.Value
}

; ==================== MACRO EXECUTION ====================

ExecuteDoubleEdit(*) {
    if (!Config.DoubleEdit.Enabled)
        return
    
    ; First edit
    Send("{" Config.AutoBuild.KeyEdit " down}")
    Sleep(10)
    Send("{LButton down}")
    Sleep(Config.DoubleEdit.Delay)
    Send("{LButton up}")
    Send("{" Config.AutoBuild.KeyEdit " up}")
    
    ; Small delay between edits
    Sleep(20)
    
    ; Second edit
    Send("{" Config.AutoBuild.KeyEdit " down}")
    Sleep(10)
    Send("{LButton down}")
    Sleep(Config.DoubleEdit.Delay)
    Send("{LButton up}")
    Send("{" Config.AutoBuild.KeyEdit " up}")
}

ExecuteDragMacro(*) {
    if (!Config.DragMacro.Enabled)
        return
    
    ; Start drag edit
    Send("{" Config.AutoBuild.KeyEdit " down}")
    Sleep(10)
    
    ; Perform drag based on sensitivity
    MouseGetPos(&startX, &startY)
    dragDistance := Config.DragMacro.Sensitivity * 10
    
    MouseMove(startX + dragDistance, startY, 0)
    Sleep(50)
    Send("{LButton down}")
    Sleep(20)
    Send("{LButton up}")
    Send("{" Config.AutoBuild.KeyEdit " up}")
}

ExecuteDragReset(*) {
    if (!Config.DragMacro.Enabled)
        return
    
    ; Reset edit
    Send("{" Config.AutoBuild.KeyEdit " down}")
    Sleep(10)
    Send("{RButton down}")
    Sleep(20)
    Send("{RButton up}")
    Send("{" Config.AutoBuild.KeyEdit " up}")
}

Execute90s(*) {
    if (!Config.AutoBuild.Enabled)
        return
    
    speed := 60 - (Config.AutoBuild.Speed * 10)  ; Convert speed to delay
    
    ; Wall
    Send("{Wall}")
    Sleep(speed)
    Send("{LButton}")
    Sleep(speed)
    
    ; Stair
    Send("{Stair}")
    Sleep(speed)
    Send("{LButton}")
    Sleep(speed)
    
    ; Jump
    Send("{Space down}")
    Sleep(50)
    Send("{Space up}")
    
    ; Floor
    Send("{Floor}")
    Sleep(speed)
    Send("{LButton}")
}

ExecuteBox(*) {
    if (!Config.AutoBuild.Enabled)
        return
    
    speed := 60 - (Config.AutoBuild.Speed * 10)
    
    ; Build box around player
    Send("{Wall}")
    Sleep(speed)
    Send("{LButton}")
    Sleep(speed)
    
    Send("{Wall}")
    Sleep(speed)
    Send("{LButton}")
    Sleep(speed)
    
    Send("{Wall}")
    Sleep(speed)
    Send("{LButton}")
    Sleep(speed)
    
    Send("{Wall}")
    Sleep(speed)
    Send("{LButton}")
    Sleep(speed)
    
    Send("{Roof}")
    Sleep(speed)
    Send("{LButton}")
}

ExecuteRamp(*) {
    if (!Config.AutoBuild.Enabled)
        return
    
    speed := 60 - (Config.AutoBuild.Speed * 10)
    
    ; Ramp rush sequence
    Loop 3 {
        Send("{Stair}")
        Sleep(speed)
        Send("{LButton}")
        Sleep(speed)
        
        Send("{Wall}")
        Sleep(speed)
        Send("{LButton}")
        Sleep(speed)
        
        Send("{Floor}")
        Sleep(speed)
        Send("{LButton}")
        Sleep(speed)
        
        Send("{Space}")
        Sleep(100)
    }
}

; ==================== UTILITY FUNCTIONS ====================

UpdateStatus() {
    active := []
    if (Config.DoubleEdit.Enabled)
        active.Push("Double Edit")
    if (Config.DragMacro.Enabled)
        active.Push("Drag")
    if (Config.AutoBuild.Enabled)
        active.Push("Auto Build")
    
    if (active.Length = 0) {
        StatusText.Text := "● SYSTEM READY"
        StatusText.SetFont("c00ff00")
    } else {
        StatusText.Text := "● ACTIVE: " . join(active, ", ")
        StatusText.SetFont("c00ffff")
    }
}

join(arr, sep) {
    result := ""
    for index, value in arr {
        result .= value
        if (index < arr.Length)
            result .= sep
    }
    return result
}

ToggleGUI(*) {
    if (MainGui.Visible)
        MainGui.Hide()
    else
        MainGui.Show("w420 h750 Center")
}

EmergencyStop(*) {
    ; Disable all macros
    Config.DoubleEdit.Enabled := false
    Config.DragMacro.Enabled := false
    Config.AutoBuild.Enabled := false
    
    DEToggle.Value := 0
    DEToggle.Text := " OFF"
    DragToggle.Value := 0
    DragToggle.Text := " OFF"
    BuildToggle.Value := 0
    BuildToggle.Text := " OFF"
    
    ; Disable all hotkeys
    Hotkey(Config.DoubleEdit.Key, ExecuteDoubleEdit, "Off")
    Hotkey(Config.DragMacro.Key, ExecuteDragMacro, "Off")
    Hotkey(Config.DragMacro.ResetKey, ExecuteDragReset, "Off")
    Hotkey(Config.AutoBuild.Key90s, Execute90s, "Off")
    Hotkey(Config.AutoBuild.KeyBox, ExecuteBox, "Off")
    Hotkey(Config.AutoBuild.KeyRamp, ExecuteRamp, "Off")
    
    UpdateStatus()
    MsgBox("🛑 EMERGENCY STOP ACTIVATED`nAll macros have been disabled.", "ATRIX MACRO V1", "Icon!")
}

SaveConfig(*) {
    try {
        configFile := A_ScriptDir "\atrix_config.ini"
        
        ; Double Edit
        IniWrite(Config.DoubleEdit.Enabled, configFile, "DoubleEdit", "Enabled")
        IniWrite(Config.DoubleEdit.Key, configFile, "DoubleEdit", "Key")
        IniWrite(Config.DoubleEdit.SecondaryKey, configFile, "DoubleEdit", "SecondaryKey")
        IniWrite(Config.DoubleEdit.Delay, configFile, "DoubleEdit", "Delay")
        
        ; Drag Macro
        IniWrite(Config.DragMacro.Enabled, configFile, "DragMacro", "Enabled")
        IniWrite(Config.DragMacro.Key, configFile, "DragMacro", "Key")
        IniWrite(Config.DragMacro.ResetKey, configFile, "DragMacro", "ResetKey")
        IniWrite(Config.DragMacro.Sensitivity, configFile, "DragMacro", "Sensitivity")
        
        ; Auto Build
        IniWrite(Config.AutoBuild.Enabled, configFile, "AutoBuild", "Enabled")
        IniWrite(Config.AutoBuild.Key90s, configFile, "AutoBuild", "Key90s")
        IniWrite(Config.AutoBuild.KeyBox, configFile, "AutoBuild", "KeyBox")
        IniWrite(Config.AutoBuild.KeyRamp, configFile, "AutoBuild", "KeyRamp")
        IniWrite(Config.AutoBuild.KeyEdit, configFile, "AutoBuild", "KeyEdit")
        IniWrite(Config.AutoBuild.Speed, configFile, "AutoBuild", "Speed")
        
        ; Settings
        IniWrite(Config.Settings.EditDelay, configFile, "Settings", "EditDelay")
        IniWrite(Config.Settings.BuildSpeed, configFile, "Settings", "BuildSpeed")
        IniWrite(Config.Settings.DragSensitivity, configFile, "Settings", "DragSensitivity")
        
        MsgBox("✅ Configuration saved successfully!", "ATRIX MACRO V1", "Iconi")
    } catch Error as e {
        MsgBox("❌ Error saving config: " e.Message, "ATRIX MACRO V1", "Iconx")
    }
}

LoadConfig(*) {
    try {
        configFile := A_ScriptDir "\atrix_config.ini"
        
        if (!FileExist(configFile)) {
            MsgBox("⚠️ No configuration file found.", "ATRIX MACRO V1", "Iconi")
            return
        }
        
        ; Double Edit
        Config.DoubleEdit.Enabled := IniRead(configFile, "DoubleEdit", "Enabled", false)
        Config.DoubleEdit.Key := IniRead(configFile, "DoubleEdit", "Key", "F")
        Config.DoubleEdit.SecondaryKey := IniRead(configFile, "DoubleEdit", "SecondaryKey", "G")
        Config.DoubleEdit.Delay := IniRead(configFile, "DoubleEdit", "Delay", 50)
        
        ; Drag Macro
        Config.DragMacro.Enabled := IniRead(configFile, "DragMacro", "Enabled", false)
        Config.DragMacro.Key := IniRead(configFile, "DragMacro", "Key", "V")
        Config.DragMacro.ResetKey := IniRead(configFile, "DragMacro", "ResetKey", "R")
        Config.DragMacro.Sensitivity := IniRead(configFile, "DragMacro", "Sensitivity", 5)
        
        ; Auto Build
        Config.AutoBuild.Enabled := IniRead(configFile, "AutoBuild", "Enabled", false)
        Config.AutoBuild.Key90s := IniRead(configFile, "AutoBuild", "Key90s", "Z")
        Config.AutoBuild.KeyBox := IniRead(configFile, "AutoBuild", "KeyBox", "X")
        Config.AutoBuild.KeyRamp := IniRead(configFile, "AutoBuild", "KeyRamp", "C")
        Config.AutoBuild.KeyEdit := IniRead(configFile, "AutoBuild", "KeyEdit", "F")
        Config.AutoBuild.Speed := IniRead(configFile, "AutoBuild", "Speed", 4)
        
        ; Settings
        Config.Settings.EditDelay := IniRead(configFile, "Settings", "EditDelay", 50)
        Config.Settings.BuildSpeed := IniRead(configFile, "Settings", "BuildSpeed", 4)
        Config.Settings.DragSensitivity := IniRead(configFile, "Settings", "DragSensitivity", 5)
        
        ; Update UI
        UpdateUIFromConfig()
        
        MsgBox("✅ Configuration loaded successfully!", "ATRIX MACRO V1", "Iconi")
    } catch Error as e {
        MsgBox("❌ Error loading config: " e.Message, "ATRIX MACRO V1", "Iconx")
    }
}

UpdateUIFromConfig() {
    ; Update toggles
    DEToggle.Value := Config.DoubleEdit.Enabled
    DEToggle.Text := Config.DoubleEdit.Enabled ? " ON ✓" : " OFF"
    DragToggle.Value := Config.DragMacro.Enabled
    DragToggle.Text := Config.DragMacro.Enabled ? " ON ✓" : " OFF"
    BuildToggle.Value := Config.AutoBuild.Enabled
    BuildToggle.Text := Config.AutoBuild.Enabled ? " ON ✓" : " OFF"
    
    ; Update buttons
    DEKeyBtn.Text := Config.DoubleEdit.Key
    DESecondaryBtn.Text := Config.DoubleEdit.SecondaryKey
    DragKeyBtn.Text := Config.DragMacro.Key
    DragResetBtn.Text := Config.DragMacro.ResetKey
    Build90sBtn.Text := Config.AutoBuild.Key90s
    BuildBoxBtn.Text := Config.AutoBuild.KeyBox
    BuildRampBtn.Text := Config.AutoBuild.KeyRamp
    BuildEditBtn.Text := Config.AutoBuild.KeyEdit
    
    ; Update sliders
    EditDelaySlider.Value := Config.Settings.EditDelay
    BuildSpeedSlider.Value := Config.Settings.BuildSpeed
    DragSensSlider.Value := Config.Settings.DragSensitivity
    
    ; Update text
    EditDelayText.Text := Config.Settings.EditDelay " ms"
    speeds := ["Very Slow", "Slow", "Normal", "Fast", "Turbo"]
    BuildSpeedText.Text := speeds[Config.Settings.BuildSpeed]
    sens := ["Very Low", "Low", "Med-Low", "Medium", "Med-High", "High", "Very High", "Ultra", "Extreme", "Max"]
    DragSensText.Text := sens[Config.Settings.DragSensitivity]
    
    UpdateStatus()
}

ResetConfig(*) {
    result := MsgBox("Are you sure you want to reset all settings to default?", "ATRIX MACRO V1", "YesNo Icon?")
    if (result = "Yes") {
        Config.DoubleEdit := { Enabled: false, Key: "F", SecondaryKey: "G", Delay: 50 }
        Config.DragMacro := { Enabled: false, Key: "V", ResetKey: "R", Sensitivity: 5 }
        Config.AutoBuild := { Enabled: false, Key90s: "Z", KeyBox: "X", KeyRamp: "C", KeyEdit: "F", Speed: 4 }
        Config.Settings := { EditDelay: 50, BuildSpeed: 4, DragSensitivity: 5 }
        
        UpdateUIFromConfig()
        
        ; Disable all hotkeys
        Hotkey(Config.DoubleEdit.Key, ExecuteDoubleEdit, "Off")
        Hotkey(Config.DragMacro.Key, ExecuteDragMacro, "Off")
        Hotkey(Config.DragMacro.ResetKey, ExecuteDragReset, "Off")
        Hotkey(Config.AutoBuild.Key90s, Execute90s, "Off")
        Hotkey(Config.AutoBuild.KeyBox, ExecuteBox, "Off")
        Hotkey(Config.AutoBuild.KeyRamp, ExecuteRamp, "Off")
        
        MsgBox("✅ Configuration reset to defaults!", "ATRIX MACRO V1", "Iconi")
    }
}

; ==================== INITIALIZATION ====================

; Show GUI on startup
MainGui.Show("w420 h750 Center")
UpdateStatus()

; Tray menu
Tray := A_TrayMenu
Tray.Delete()
Tray.Add("Show/Hide GUI", ToggleGUI)
Tray.Add("Emergency Stop", EmergencyStop)
Tray.Add()
Tray.Add("Save Config", SaveConfig)
Tray.Add("Load Config", LoadConfig)
Tray.Add()
Tray.Add("Exit", ExitApp)
Tray.Default := "Show/Hide GUI"

return
'''

# Save the AHK v2 script
with open('/mnt/kimi/output/ATRIX_MACRO_V1.ahk', 'w') as f:
    f.write(ahk_script)

print("✅ ATRIX MACRO V1 - AutoHotkey v2 Script Created!")
print("\n🎮 FEATURES:")
print("   • Double Edit Macro - Fast consecutive edits")
print("   • Drag Macro - Automated drag editing with reset")
print("   • Auto Build - 90s, Box, and Ramp Rush macros")
print("   • Interactive GUI with live keybinding setup")
print("   • Save/Load configuration to INI file")
print("   • Emergency Stop (F11)")
print("   • Toggle GUI (F12)")
print("   • Adjustable delays and sensitivity")
print("\n⚙️ REQUIREMENTS:")
print("   • AutoHotkey v2.0 or later")
print("   • Download from: https://www.autohotkey.com/")
print("\n🚀 HOW TO USE:")
print("   1. Install AutoHotkey v2")
print("   2. Double-click ATRIX_MACRO_V1.ahk")
print("   3. Set your keybindings by clicking the buttons")
print("   4. Enable macros with checkboxes")
print("   5. Adjust sliders for timing")
print("   6. Click SAVE to store your config")
print("\n⚠️ IMPORTANT:")
print("   • Run as Administrator for best compatibility")
print("   • Adjust in-game building keys to match script")
print("   • Use at your own risk - macros may violate ToS")
print("\n📁 File saved to: /mnt/kimi/output/ATRIX_MACRO_V1.ahk")
