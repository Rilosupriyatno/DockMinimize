// Gambar icon DockMinimize: kotak gradasi biru, jendela, panah ke bawah menuju Dock.
import Cocoa

let out = CommandLine.arguments[1]
let S: CGFloat = 1024
let img = NSImage(size: NSSize(width: S, height: S))
img.lockFocus()

// Latar: squircle gradasi
let bg = NSBezierPath(roundedRect: NSRect(x: 100, y: 100, width: 824, height: 824), xRadius: 185, yRadius: 185)
NSGradient(colors: [NSColor(red: 0.36, green: 0.55, blue: 1.0, alpha: 1),
                    NSColor(red: 0.42, green: 0.25, blue: 0.86, alpha: 1)])!.draw(in: bg, angle: -90)

// Jendela
let win = NSRect(x: 250, y: 470, width: 524, height: 330)
NSColor(white: 1, alpha: 0.95).setFill()
NSBezierPath(roundedRect: win, xRadius: 40, yRadius: 40).fill()
NSColor(white: 0.88, alpha: 1).setFill()
let bar = NSBezierPath(roundedRect: NSRect(x: win.minX, y: win.maxY - 70, width: win.width, height: 70), xRadius: 40, yRadius: 40)
bar.append(NSBezierPath(rect: NSRect(x: win.minX, y: win.maxY - 70, width: win.width, height: 35)))
bar.fill()
for (i, c) in [NSColor.systemRed, .systemYellow, .systemGreen].enumerated() {
    c.setFill()
    NSBezierPath(ovalIn: NSRect(x: win.minX + 35 + CGFloat(i) * 50, y: win.maxY - 52, width: 34, height: 34)).fill()
}

// Panah ke bawah
let arrow = NSBezierPath()
arrow.move(to: NSPoint(x: 512, y: 300))
arrow.line(to: NSPoint(x: 400, y: 420)); arrow.line(to: NSPoint(x: 470, y: 420))
arrow.line(to: NSPoint(x: 470, y: 560)); arrow.line(to: NSPoint(x: 554, y: 560))
arrow.line(to: NSPoint(x: 554, y: 420)); arrow.line(to: NSPoint(x: 624, y: 420))
arrow.close()
NSColor(red: 0.42, green: 0.25, blue: 0.86, alpha: 1).setFill()
arrow.fill()

// Dock
NSColor(white: 1, alpha: 0.85).setFill()
NSBezierPath(roundedRect: NSRect(x: 230, y: 200, width: 564, height: 70), xRadius: 35, yRadius: 35).fill()

img.unlockFocus()
let rep = NSBitmapImageRep(data: img.tiffRepresentation!)!
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: out))
