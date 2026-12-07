pragma ComponentBehavior: Bound

import QtQuick
import org.kde.kirigami as Kirigami

Kirigami.ShadowedRectangle {
    id: background

    property real surfaceOpacity: 0.55
    property bool useThemeColor: true
    property color customColor: "#20242b"
    property real requestedRadius: Kirigami.Units.cornerRadius * 2
    property real borderOpacity: 0.22
    property real shadowOpacity: 0.42
    property bool showHighlight: true
    property bool iceEffectEnabled: true

    readonly property color themeBackground: qtPalette.window
    readonly property color themeText: qtPalette.windowText
    readonly property color effectiveColor: useThemeColor
        ? themeBackground : customColor
    readonly property real effectiveLuminance: 0.2126 * effectiveColor.r
        + 0.7152 * effectiveColor.g + 0.722 * effectiveColor.b
    readonly property color borderReference: useThemeColor
        ? themeText : (effectiveLuminance > 0.55 ? "black" : "white")

    SystemPalette {
        id: qtPalette

        colorGroup: SystemPalette.Active
    }

    radius: Math.min(Math.max(0, requestedRadius),
        Math.min(width, height) / 2)
    color: iceEffectEnabled
        ? Qt.rgba(0.16, 0.34, 0.52, Math.min(0.88, Math.max(0.22, surfaceOpacity * 0.95)))
        : Qt.rgba(effectiveColor.r, effectiveColor.g,
            effectiveColor.b, Math.min(1, Math.max(0,
                surfaceOpacity * effectiveColor.a)))

    border.width: iceEffectEnabled ? 1.5 : (borderOpacity > 0.001 ? 1 : 0)
    border.color: iceEffectEnabled
        ? Qt.rgba(0.82, 0.94, 1.0, Math.min(0.85, Math.max(0.35, borderOpacity + 0.35)))
        : Qt.rgba(borderReference.r, borderReference.g,
            borderReference.b, Math.min(1, Math.max(0, borderOpacity)))

    shadow.xOffset: 0
    shadow.yOffset: 2
    shadow.size: iceEffectEnabled ? 14 : 10
    shadow.color: iceEffectEnabled
        ? Qt.rgba(0.45, 0.78, 1.0, Math.min(0.65, shadowOpacity + 0.12))
        : Qt.rgba(0, 0, 0, Math.min(1, Math.max(0, shadowOpacity)))

    Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        radius: Math.max(0, background.radius - 1)
        color: "transparent"
        visible: background.showHighlight && !background.iceEffectEnabled

        gradient: Gradient {
            orientation: Gradient.Vertical

            GradientStop {
                position: 0
                color: Qt.rgba(1, 1, 1, 0.14)
            }

            GradientStop {
                position: 0.55
                color: Qt.rgba(1, 1, 1, 0.025)
            }

            GradientStop {
                position: 1
                color: Qt.rgba(0, 0, 0, 0.08)
            }
        }
    }

    Canvas {
        id: iceCanvas
        anchors.fill: parent
        visible: background.iceEffectEnabled
        renderStrategy: Canvas.Cooperative

        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
        onVisibleChanged: if (visible) requestPaint()

        function clipRoundedRect(ctx, x, y, w, h, r) {
            var rad = Math.min(r, w / 2, h / 2);
            ctx.beginPath();
            ctx.moveTo(x + rad, y);
            ctx.lineTo(x + w - rad, y);
            ctx.quadraticCurveTo(x + w, y, x + w, y + rad);
            ctx.lineTo(x + w, y + h - rad);
            ctx.quadraticCurveTo(x + w, y + h, x + w - rad, y + h);
            ctx.lineTo(x + rad, y + h);
            ctx.quadraticCurveTo(x, y + h, x, y + h - rad);
            ctx.lineTo(x, y + rad);
            ctx.quadraticCurveTo(x, y, x + rad, y);
            ctx.closePath();
            ctx.clip();
        }

        function seededRandom(seed) {
            var x = Math.sin(seed * 12.9898 + 78.233) * 43758.5453;
            return x - Math.floor(x);
        }

        function drawCrystalStar(ctx, cx, cy, size, alpha) {
            ctx.save();
            ctx.strokeStyle = Qt.rgba(0.92, 0.98, 1.0, alpha);
            ctx.lineWidth = 1.0;
            ctx.beginPath();
            ctx.moveTo(cx - size, cy);
            ctx.lineTo(cx + size, cy);
            ctx.moveTo(cx, cy - size);
            ctx.lineTo(cx, cy + size);
            var d = size * 0.65;
            ctx.moveTo(cx - d, cy - d);
            ctx.lineTo(cx + d, cy + d);
            ctx.moveTo(cx - d, cy + d);
            ctx.lineTo(cx + d, cy - d);
            ctx.stroke();
            ctx.restore();
        }

        onPaint: {
            var ctx = getContext("2d");
            var w = width;
            var h = height;
            ctx.clearRect(0, 0, w, h);
            if (w <= 4 || h <= 4)
                return;

            ctx.save();
            clipRoundedRect(ctx, 1, 1, w - 2, h - 2, Math.max(0, background.radius - 1));

            // 1. Glacial frosted glass base gradient
            var baseGrad = ctx.createLinearGradient(0, 0, 0, h);
            baseGrad.addColorStop(0.0, Qt.rgba(0.84, 0.95, 1.0, 0.34));
            baseGrad.addColorStop(0.35, Qt.rgba(0.56, 0.82, 0.98, 0.20));
            baseGrad.addColorStop(0.75, Qt.rgba(0.32, 0.62, 0.86, 0.18));
            baseGrad.addColorStop(1.0, Qt.rgba(0.72, 0.90, 1.0, 0.26));
            ctx.fillStyle = baseGrad;
            ctx.fillRect(0, 0, w, h);

            // 2. Diagonal ice sheen & crystalline facets
            var sheenCount = Math.max(4, Math.floor(w / 95));
            for (var s = 0; s < sheenCount; s++) {
                var sx = (s + 0.3) * (w / sheenCount) + (seededRandom(s + 1) - 0.5) * 30;
                var sw = 18 + seededRandom(s + 11) * 34;
                var sheenGrad = ctx.createLinearGradient(sx, 0, sx + sw + 28, h);
                sheenGrad.addColorStop(0.0, Qt.rgba(1.0, 1.0, 1.0, 0.0));
                sheenGrad.addColorStop(0.5, Qt.rgba(0.90, 0.98, 1.0, 0.13));
                sheenGrad.addColorStop(1.0, Qt.rgba(1.0, 1.0, 1.0, 0.0));
                ctx.fillStyle = sheenGrad;
                ctx.beginPath();
                ctx.moveTo(sx, 0);
                ctx.lineTo(sx + sw, 0);
                ctx.lineTo(sx + sw + 26, h);
                ctx.lineTo(sx + 26, h);
                ctx.closePath();
                ctx.fill();
            }

            // 3. Subtle frost crystal stars across the ice
            var starCount = Math.max(6, Math.floor(w / 42));
            for (var k = 0; k < starCount; k++) {
                var kx = 14 + seededRandom(k * 3 + 7) * (w - 28);
                var ky = 10 + seededRandom(k * 5 + 13) * (h - 20);
                var kSize = 2.2 + seededRandom(k * 7 + 19) * 3.2;
                var kAlpha = 0.22 + seededRandom(k * 11 + 23) * 0.35;
                drawCrystalStar(ctx, kx, ky, kSize, kAlpha);
            }

            // 4. Translucent icicles hanging from the top snow rim
            var icicleStep = 18;
            var icicleCount = Math.floor((w - 20) / icicleStep);
            for (var ic = 0; ic < icicleCount; ic++) {
                var rVal = seededRandom(ic * 17 + 31);
                if (rVal < 0.38)
                    continue;
                var ix = 12 + ic * icicleStep + (seededRandom(ic + 5) - 0.5) * 6;
                var iw = 4 + seededRandom(ic + 41) * 5;
                var ih = 6 + seededRandom(ic + 53) * 9;
                var topY = 4 + Math.sin(ix * 0.045) * 1.5;

                var icGrad = ctx.createLinearGradient(ix, topY, ix, topY + ih);
                icGrad.addColorStop(0.0, Qt.rgba(0.92, 0.98, 1.0, 0.65));
                icGrad.addColorStop(1.0, Qt.rgba(0.68, 0.89, 1.0, 0.08));
                ctx.fillStyle = icGrad;
                ctx.beginPath();
                ctx.moveTo(ix - iw * 0.5, topY);
                ctx.lineTo(ix + iw * 0.5, topY);
                ctx.lineTo(ix, topY + ih);
                ctx.closePath();
                ctx.fill();
            }

            // 5. Organic snow cap along the top inner edge of the dock
            var snowGrad = ctx.createLinearGradient(0, 0, 0, 12);
            snowGrad.addColorStop(0.0, Qt.rgba(1.0, 1.0, 1.0, 0.92));
            snowGrad.addColorStop(0.55, Qt.rgba(0.92, 0.97, 1.0, 0.72));
            snowGrad.addColorStop(1.0, Qt.rgba(0.75, 0.90, 1.0, 0.22));
            ctx.fillStyle = snowGrad;

            ctx.beginPath();
            ctx.moveTo(0, 0);
            ctx.lineTo(w, 0);
            var seg = 14;
            for (var x = w; x >= 0; x -= seg) {
                var wave = 5.5 + Math.sin(x * 0.045) * 2.2 + Math.cos(x * 0.11) * 1.3;
                ctx.lineTo(x, wave);
            }
            ctx.lineTo(0, 6);
            ctx.closePath();
            ctx.fill();

            // 6. Soft bottom frost rim
            var botGrad = ctx.createLinearGradient(0, h - 7, 0, h);
            botGrad.addColorStop(0.0, Qt.rgba(0.78, 0.93, 1.0, 0.0));
            botGrad.addColorStop(1.0, Qt.rgba(0.88, 0.97, 1.0, 0.34));
            ctx.fillStyle = botGrad;
            ctx.fillRect(0, h - 7, w, 7);

            ctx.restore();
        }
    }
}
