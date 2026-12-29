// DockMinimize: klik icon Dock dari app yang sedang aktif -> minimize semua window-nya (seperti Windows).
// Klik lagi -> Dock restore seperti biasa.
import Cocoa
import ApplicationServices

let systemWide = AXUIElementCreateSystemWide()
var swallowNextUp = false
var tap: CFMachPort?

func attr(_ el: AXUIElement, _ name: String) -> CFTypeRef? {
    var v: CFTypeRef?
    return AXUIElementCopyAttributeValue(el, name as CFString, &v) == .success ? v : nil
}

/// URL bundle app dari icon Dock di posisi klik, atau nil kalau bukan icon app.
func dockAppURL(at p: CGPoint) -> URL? {
    var hit: AXUIElement?
    guard AXUIElementCopyElementAtPosition(systemWide, Float(p.x), Float(p.y), &hit) == .success,
          let el = hit else { return nil }
    var pid: pid_t = 0
    AXUIElementGetPid(el, &pid)
    let owner = NSRunningApplication(processIdentifier: pid)?.bundleIdentifier
    let sub = attr(el, kAXSubroleAttribute) as? String
    let raw = attr(el, kAXURLAttribute)
    guard owner == "com.apple.dock", sub == "AXApplicationDockItem",
          let r = raw, CFGetTypeID(r) == CFURLGetTypeID() else { return nil }
    return ((r as! CFURL) as URL).standardizedFileURL
}

/// Minimize semua window yang terlihat. Return true kalau ada yang di-minimize.
func minimizeWindows(of app: NSRunningApplication) -> Bool {
    let axApp = AXUIElementCreateApplication(app.processIdentifier)
    guard let windows = attr(axApp, kAXWindowsAttribute) as? [AXUIElement] else { return false }
    var did = false
    for w in windows where attr(w, kAXSubroleAttribute) as? String == kAXStandardWindowSubrole
                        && attr(w, kAXMinimizedAttribute) as? Bool == false {
        if AXUIElementSetAttributeValue(w, kAXMinimizedAttribute as CFString, kCFBooleanTrue) == .success {
            did = true
        }
    }
    return did
}

let callback: CGEventTapCallBack = { _, type, event, _ in
    switch type {
    case .tapDisabledByTimeout, .tapDisabledByUserInput:
        if let tap { CGEvent.tapEnable(tap: tap, enable: true) }
    case .leftMouseDown:
        guard event.flags.intersection([.maskCommand, .maskAlternate, .maskControl, .maskShift]).isEmpty,
              let url = dockAppURL(at: event.location),
              let front = NSWorkspace.shared.frontmostApplication,
              front.bundleURL?.standardizedFileURL == url,
              minimizeWindows(of: front) else { break }
        swallowNextUp = true
        return nil // telan klik supaya Dock tidak restore lagi
    case .leftMouseUp where swallowNextUp:
        swallowNextUp = false
        return nil
    default: break
    }
    return Unmanaged.passUnretained(event)
}

let mask = CGEventMask((1 << CGEventType.leftMouseDown.rawValue) | (1 << CGEventType.leftMouseUp.rawValue))
func makeTap() -> CFMachPort? {
    CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap,
                      eventsOfInterest: mask, callback: callback, userInfo: nil)
}

// Izin Accessibility. Status izin di proses ini tidak ikut berubah saat izin diberikan, jadi tunggu sampai
// event tap bisa dibuat (cek ke sistem langsung), lalu buka ulang diri sendiri sebagai proses baru yang sudah dipercaya.
let opts = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
if !AXIsProcessTrustedWithOptions(opts) {
    while true {
        sleep(2)
        if let probe = makeTap() {
            CFMachPortInvalidate(probe)
            NSLog("DM izin diberikan, membuka ulang")
            let cfg = NSWorkspace.OpenConfiguration()
            cfg.createsNewApplicationInstance = true
            NSWorkspace.shared.openApplication(at: Bundle.main.bundleURL, configuration: cfg) { _, _ in exit(0) }
            RunLoop.main.run()
        }
    }
}

guard let t = makeTap() else {
    fputs("Gagal membuat event tap. Cek izin Accessibility.\n", stderr)
    exit(1)
}
tap = t
NSLog("DM siap")
CFRunLoopAddSource(CFRunLoopGetCurrent(), CFMachPortCreateRunLoopSource(nil, t, 0), .commonModes)
CGEvent.tapEnable(tap: t, enable: true)
NSApplication.shared.setActivationPolicy(.accessory)
NSApplication.shared.run()
