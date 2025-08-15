import SwiftUI

struct RoundedOctagonSpeechBubble: InsettableShape {
    /// Размер среза угла (делает из прямоугольника восьмиугольник)
    var chamfer: CGFloat = 16
    /// Радиус скругления вершин восьмиугольника
    var cornerRadius: CGFloat = 12
    /// Ширина основания треугольного хвостика
    var pointerWidth: CGFloat = 40
    /// Высота хвостика (насколько выступает вверх)
    var pointerHeight: CGFloat = 25
    /// Скругление у основания хвостика (место стыка с верхней гранью)
    var pointerBaseRadius: CGFloat = 8
    /// Скругление на самом кончике хвостика
    var pointerTipRadius: CGFloat = 3

    // поддержка .strokeBorder / .inset
    var insetAmount: CGFloat = 0
    func inset(by amount: CGFloat) -> some InsettableShape {
        var s = self
        s.insetAmount += amount
        return s
    }

    func path(in rect: CGRect) -> Path {
        // прямоугольник под тело, сверху оставляем место для хвостика
        let r = rect.insetBy(dx: insetAmount, dy: insetAmount)
        let body = r.insetBy(dx: 0, dy: pointerHeight)

        // клампы, чтобы не «сломать» геометрию
        let cham = max(0, min(chamfer, min(body.width, body.height) * 0.25))
        let cr = max(0, min(cornerRadius, cham)) // радиус не больше среза
        let pw = max(8, min(pointerWidth, body.width - 2*(cham + cr + 4)))
        let ph = max(6, min(pointerHeight, r.height * 0.5))
        let pbr = max(0, min(pointerBaseRadius, pw * 0.35))
        let ptr = max(0, min(pointerTipRadius, ph * 0.6))

        // ключевые точки по периметру (по часовой стрелке), включая хвостик
        let bx0 = body.minX, bx1 = body.maxX
        let by0 = body.minY, by1 = body.maxY
        let midX = body.midX
        let halfPW = pw / 2

        // Восьмиугольник (срезы по 45°):
        // top:   (bx0+cham, by0) ------ pointer ------ (bx1-cham, by0)
        // right: (bx1, by0+cham) | ... | (bx1, by1-cham)
        // bot:   (bx1-cham, by1) ------ (bx0+cham, by1)
        // left:  (bx0, by1-cham) | ... | (bx0, by0+cham)
        let p1  = CGPoint(x: bx0 + cham, y: by0)                 // top-left flat start
        let p2  = CGPoint(x: midX - halfPW, y: by0)              // base-left of pointer
        let p3  = CGPoint(x: midX, y: by0 - ph)                  // pointer tip (up)
        let p4  = CGPoint(x: midX + halfPW, y: by0)              // base-right of pointer
        let p5  = CGPoint(x: bx1 - cham, y: by0)                 // top-right flat end
        let p6  = CGPoint(x: bx1, y: by0 + cham)                 // right upper
        let p7  = CGPoint(x: bx1, y: by1 - cham)                 // right lower
        let p8  = CGPoint(x: bx1 - cham, y: by1)                 // bottom right
        let p9  = CGPoint(x: bx0 + cham, y: by1)                 // bottom left
        let p10 = CGPoint(x: bx0, y: by1 - cham)                 // left lower
        let p11 = CGPoint(x: bx0, y: by0 + cham)                 // left upper

        // Маршрут контура
        let pts = [p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11]

        // функция радиуса на конкретном «повороте»
        func radiusForCorner(index i: Int) -> CGFloat {
            switch i {
            case 2:       return ptr   // кончик треугольника
            case 1, 3:    return pbr   // места врезки хвостика
            default:      return cr    // остальные углы восьмиугольника
            }
        }

        var path = Path()
        guard pts.count >= 3 else { return path }

        // стартуем на первой точке
        path.move(to: pts[0])

        // проходим углы 1..(n-2)
        if pts.count >= 3 {
            for i in 1..<(pts.count - 1) {
                path.addArc(tangent1End: pts[i],
                            tangent2End: pts[i + 1],
                            radius: radiusForCorner(index: i))
            }
            // угол в последней точке
            path.addArc(tangent1End: pts[pts.count - 1],
                        tangent2End: pts[0],
                        radius: radiusForCorner(index: pts.count - 1))
            // угол в первой точке (замыкание)
            path.addArc(tangent1End: pts[0],
                        tangent2End: pts[1],
                        radius: radiusForCorner(index: 0))
        }

        path.closeSubpath()
        
        return path
    }
}
