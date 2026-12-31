// アプリのアイコンを描く   swift icon.swift <府県> <出力png> [full]
import Cocoa
let key = CommandLine.arguments[1]
let r = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 1024, pixelsHigh: 1024, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: r)
func c(_ h: Int) -> NSColor { NSColor(red: CGFloat(h >> 16 & 255) / 255, green: CGFloat(h >> 8 & 255) / 255, blue: CGFloat(h & 255) / 255, alpha: 1) }
let full = CommandLine.arguments.count > 3   // 余白と角丸のない版（スマホ用）
if full { let t = NSAffineTransform(); t.scale(by: 1024.0 / 824); t.translateX(by: -100, yBy: -100); t.concat() }
let frame = NSRect(x: 100, y: 100, width: 824, height: 824)
let box = full ? NSBezierPath(rect: frame) : NSBezierPath(roundedRect: frame, xRadius: 185, yRadius: 185)
let sky: [String: (Int, Int)] = ["ibaraki": (0x2F8FCB, 0xBFE6F5), "gunma": (0xE58A4E, 0xFBE3B8), "saitama": (0x4B78C9, 0xCFE0FA), "osaka": (0x2F9FB0, 0xCDF0EC), "kyoto": (0x7A4FA3, 0xF6C9C0), "hyogo": (0x5AA9E6, 0xE3F3FC), "chiba": (0xF0A04B, 0xFFE9C2), "kanagawa": (0x3558A8, 0xF3C7D6), "miyazaki": (0x18A7C9, 0xFFF0C9), "aichi": (0x2F7FC4, 0xFCE6B8), "niigata": (0x4C8FD6, 0xE4F2FB)]
NSGradient(starting: c(sky[key]!.0), ending: c(sky[key]!.1))!.draw(in: box, angle: -90); box.addClip()
func poly(_ p: [(Double, Double)], _ h: Int) { let b = NSBezierPath(); b.move(to: NSPoint(x: p[0].0, y: p[0].1)); for q in p.dropFirst() { b.line(to: NSPoint(x: q.0, y: q.1)) }; b.close(); b.lineJoinStyle = .round; b.lineWidth = 10; c(h).setFill(); c(h).setStroke(); b.fill(); b.stroke() }
func rect(_ x: Double, _ y: Double, _ w: Double, _ h: Double, _ col: Int, _ rad: Double = 0) { c(col).setFill(); NSBezierPath(roundedRect: NSRect(x: x, y: y, width: w, height: h), xRadius: rad, yRadius: rad).fill() }
func oval(_ x: Double, _ y: Double, _ w: Double, _ h: Double, _ col: Int) { c(col).setFill(); NSBezierPath(ovalIn: NSRect(x: x, y: y, width: w, height: h)).fill() }
func roof(_ y: Double, _ half: Double, _ top: Double, _ h: Double, _ col: Int) { poly([(512 - half, y), (512 + half, y), (512 + top, y + h), (512 - top, y + h)], col) }
switch key {
case "ibaraki":   // 筑波山と海
  poly([(60, 430), (330, 720), (420, 640), (520, 760), (640, 640), (900, 430)], 0x3C7D5C)
  rect(60, 60, 920, 400, 0x1F6FA8); for (x, y) in [(150.0, 420.0), (700.0, 415.0)] { rect(x, y, 170, 14, 0xDDF3FB, 7) }
case "gunma":   // 山なみとだるま
  poly([(40, 430), (240, 690), (330, 610), (460, 770), (590, 620), (740, 710), (1000, 430)], 0x6B5B95)
  poly([(415, 715), (460, 770), (507, 715), (470, 738), (450, 700)], 0xFFFFFF)
  rect(60, 60, 920, 390, 0x3F8A55)
  oval(690, 380, 190, 200, 0xD8262C); oval(716, 420, 138, 104, 0xFFF3DF); oval(738, 456, 34, 34, 0x1B1B1B); oval(798, 456, 34, 34, 0x1B1B1B)
case "saitama":   // 川越の時の鐘
  rect(60, 60, 920, 370, 0x4E9A5B)
  poly([(400, 420), (624, 420), (592, 700), (432, 700)], 0x7A4B2E); rect(440, 560, 144, 16, 0x4A2C1A); rect(425, 480, 174, 16, 0x4A2C1A)
  roof(700, 150, 96, 34, 0x3A3F4B); rect(436, 734, 152, 62, 0x4A2C1A); oval(486, 738, 52, 54, 0xE8B84A); roof(796, 150, 24, 80, 0x3A3F4B)
case "osaka":   // 大阪城
  poly([(230, 400), (794, 400), (740, 520), (284, 520)], 0x8C93A0); rect(60, 60, 920, 350, 0x4B9A63)
  for (y, w, h) in [(520.0, 190.0, 60.0), (620.0, 145.0, 54.0), (712.0, 100.0, 50.0)] { rect(512 - w, y, 2 * w, h, 0xFBFBF6); for k in 0..<4 { rect(512 - w + 2 * w * (Double(k) + 0.5) / 4 - 13, y + 14, 26, 26, 0x2B3440) }; roof(y + h, w + 44, w - 36, 42, 0x2F8F7B) }
  poly([(440, 800), (584, 800), (512, 862)], 0x2F8F7B); rect(434, 800, 156, 10, 0xE8B84A)
case "hyogo":   // 姫路城
  poly([(40, 430), (300, 600), (512, 520), (760, 610), (1000, 430)], 0x5E9BB5)
  rect(60, 60, 920, 350, 0x4F9E6A); poly([(250, 400), (774, 400), (724, 500), (300, 500)], 0xA9AFB8)
  for (y, w, h) in [(500.0, 176.0, 54.0), (590.0, 140.0, 50.0), (676.0, 104.0, 46.0), (756.0, 72.0, 40.0)] { rect(512 - w, y, 2 * w, h, 0xFFFFFF); for k in 0..<4 { rect(512 - w + 2 * w * (Double(k) + 0.5) / 4 - 9, y + 12, 18, 24, 0x39424F) }; roof(y + h, w + 36, w - 30, 36, 0x76828F) }
  poly([(462, 832), (562, 832), (512, 872)], 0x76828F)
case "niigata":   // 雪の山と萬代橋
  poly([(40, 520), (250, 800), (470, 520)], 0x6B8FB8); poly([(300, 520), (560, 880), (820, 520)], 0x57799F); poly([(620, 520), (820, 760), (1010, 520)], 0x6B8FB8)
  poly([(186, 716), (250, 800), (316, 716), (280, 736), (250, 706), (220, 736)], 0xFFFFFF); poly([(460, 742), (560, 880), (660, 742), (612, 772), (560, 724), (508, 772)], 0xFFFFFF); poly([(756, 684), (820, 760), (880, 684), (848, 704), (820, 676), (790, 704)], 0xFFFFFF)
  rect(60, 500, 920, 40, 0x5AA469); rect(60, 60, 920, 440, 0x2C7FB8); rect(60, 480, 920, 40, 0xEADFC8)
  for k in 0..<4 { let x = 90 + 215 * Double(k); rect(x - 14, 380, 215, 110, 0xEADFC8); oval(x + 4, 270, 180, 200, 0x2C7FB8) }
case "aichi":   // 名古屋城（緑の屋根と金のしゃちほこ）
  oval(700, 640, 180, 180, 0xFFF3CF); rect(60, 60, 920, 350, 0x5AA469); poly([(230, 400), (794, 400), (744, 490), (280, 490)], 0xA9AFB8)
  for (y, w, h) in [(490.0, 200.0, 64.0), (594.0, 150.0, 58.0), (692.0, 100.0, 52.0)] { rect(512 - w, y, 2 * w, h, 0xFFFFFF); for k in 0..<4 { rect(512 - w + 2 * w * (Double(k) + 0.5) / 4 - 10, y + 16, 20, 26, 0x39424F) }; roof(y + h, w + 40, w - 34, 40, 0x3E9C86) }
  poly([(430, 784), (594, 784), (556, 834), (468, 834)], 0x3E9C86)
  for d in [-1.0, 1.0] { let b = NSBezierPath(); b.move(to: NSPoint(x: 512 + d * 34, y: 834)); b.curve(to: NSPoint(x: 512 + d * 62, y: 896), controlPoint1: NSPoint(x: 512 + d * 74, y: 838), controlPoint2: NSPoint(x: 512 + d * 34, y: 872)); b.lineWidth = 20; b.lineCapStyle = .round; c(0xF5B921).setStroke(); b.stroke() }
case "chiba":   // 犬吠埼灯台と海
  oval(640, 640, 170, 170, 0xFFF6DC); rect(60, 60, 920, 440, 0x2A7FB8)
  for (x, y) in [(130.0, 470.0), (650.0, 476.0), (760.0, 452.0)] { rect(x, y, 150, 12, 0xDDF3FB, 6) }
  poly([(100, 420), (150, 500), (420, 520), (560, 420)], 0x4C9A5B)
  poly([(270, 510), (390, 510), (366, 740), (294, 740)], 0xFFFFFF); rect(276, 740, 108, 16, 0x3A3F4B); rect(296, 756, 68, 62, 0xFFE27A); poly([(286, 820), (374, 820), (330, 862)], 0xD83A32)
case "kanagawa":   // 横浜の高層ビルと観覧車、富士山
  poly([(60, 430), (250, 640), (330, 640), (560, 430)], 0x6F86C9); poly([(214, 598), (250, 640), (330, 640), (368, 602), (320, 612), (290, 592), (256, 614)], 0xFFFFFF)
  rect(60, 60, 920, 380, 0x2C6FA8)
  poly([(470, 430), (610, 430), (590, 800), (490, 800)], 0xE4E9F2); rect(506, 800, 68, 26, 0xB9C2D3); for k in 0..<8 { rect(500, 462 + 40 * Double(k), 80, 14, 0x7F93B5) }
  c(0xFFF3C4).setStroke(); let w = NSBezierPath(ovalIn: NSRect(x: 660, y: 450, width: 210, height: 210)); w.lineWidth = 14; w.stroke()
  for k in 0..<4 { let a = Double(k) * .pi / 4, b = NSBezierPath(); b.move(to: NSPoint(x: 765 - 105 * cos(a), y: 555 - 105 * sin(a))); b.line(to: NSPoint(x: 765 + 105 * cos(a), y: 555 + 105 * sin(a))); b.lineWidth = 6; b.stroke() }
  oval(745, 535, 40, 40, 0xE23D55)
case "miyazaki":   // ヤシの木と日向灘
  oval(430, 560, 200, 200, 0xFFD65C); rect(60, 60, 920, 460, 0x1787B0)
  for (x, y) in [(380.0, 486.0), (540.0, 470.0), (460.0, 456.0)] { rect(x, y, 130, 12, 0xE2F7FB, 6) }
  poly([(60, 420), (200, 480), (420, 420)], 0xEBD9A0); poly([(600, 420), (820, 480), (1000, 420)], 0xEBD9A0)
  for (x, h) in [(240.0, 720.0), (780.0, 760.0)] {
    poly([(x - 16, 440), (x + 16, 440), (x + 9, h), (x - 9, h)], 0x8A5A34)
    for (dx, dy) in [(-150.0, -30.0), (-120.0, 60.0), (150.0, -30.0), (120.0, 60.0), (-70.0, -100.0), (70.0, -100.0), (0.0, 100.0)] { let b = NSBezierPath(); b.move(to: NSPoint(x: x, y: h)); b.curve(to: NSPoint(x: x + dx, y: h + dy), controlPoint1: NSPoint(x: x + dx * 0.3, y: h + dy * 0.4 + 60), controlPoint2: NSPoint(x: x + dx * 0.75, y: h + dy + 50)); b.lineWidth = 30; b.lineCapStyle = .round; c(0x2E8B4F).setStroke(); b.stroke() }
  }
default:   // 五重塔と山
  poly([(40, 430), (260, 610), (430, 520), (700, 640), (1000, 430)], 0x5B4B8A); rect(60, 60, 920, 380, 0x3E7A56)
  var y = 440.0
  for k in 0..<5 { let w = 92.0 - 8 * Double(k); rect(512 - w, y, 2 * w, 40, 0x8E3B2E); roof(y + 40, w + 72, w - 14, 26, 0x2C2A38); y += 68 }
  rect(505, y, 14, 88, 0xE8B84A)
}
let col: [String: Int] = ["ibaraki": 0x1E88E5, "gunma": 0xF28C28, "saitama": 0xE4572E, "osaka": 0xE5353F, "kyoto": 0x7C3AA0, "hyogo": 0xE24A3B, "chiba": 0xF2C318, "kanagawa": 0xE23D55, "miyazaki": 0xE5483A, "aichi": 0xE0332E, "niigata": 0x2F9E57]
rect(60, 60, 920, 116, 0x26313F); rect(60, 160, 920, 20, 0xAEB9C6)          // 線路
rect(170, 196, 684, 250, 0xF7F9FC, 46); rect(170, 262, 684, 46, col[key]!)   // 電車
rect(204, 330, 90, 80, 0x16202E, 14); rect(730, 330, 90, 80, 0x16202E, 14)
for x in [322.0, 526.0] { rect(x, 330, 176, 80, 0x16202E, 14) }
for x in [250.0, 640.0] { oval(x, 152, 62, 62, 0x111820); oval(x + 80, 152, 62, 62, 0x111820) }
try! r.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
