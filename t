

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>3D Christmas Tree</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: radial-gradient(circle at center, #142b38, #030810 75%);
    overflow: hidden;
    height: 100vh;
    font-family: Arial, sans-serif;
}

canvas {
    display: block;
    width: 100%;
    height: 100%;
}
</style>
</head>

<body>

<canvas id="tree"></canvas>

<script>
const canvas = document.getElementById("tree");
const ctx = canvas.getContext("2d");

let angle = 0;
let lights = [];

function resize() {
    canvas.width = innerWidth * devicePixelRatio;
    canvas.height = innerHeight * devicePixelRatio;

    ctx.setTransform(
        devicePixelRatio, 0, 0,
        devicePixelRatio, 0, 0
    );
}

window.addEventListener("resize", resize);
resize();

// Christmas light colors
const colors = [
    "#ff3030",
    "#00ff99",
    "#ffee44",
    "#3399ff",
    "#ff55dd"
];

// Create Christmas lights
for (let i = 0; i < 100; i++) {
    lights.push({
        height: Math.random(),
        color: colors[i % colors.length],
        size: 2 + Math.random() * 3
    });
}

function draw() {

    const w = innerWidth;
    const h = innerHeight;

    ctx.clearRect(0, 0, w, h);

    const cx = w / 2;
    const cy = h * 0.52;

    const treeHeight = Math.min(h * 0.68, 520);
    const maxRadius = Math.min(w * 0.27, 190);

    angle += 0.008;

    // Falling snow
    for (let i = 0; i < 80; i++) {

        const x = (i * 137 + angle * 15) % w;
        const y = (i * 97 + angle * 30) % h;

        ctx.fillStyle = "rgba(255,255,255,0.65)";

        ctx.beginPath();
        ctx.arc(x, y, 1.5, 0, Math.PI * 2);
        ctx.fill();
    }

    // Ground shadow
    ctx.fillStyle = "rgba(0,0,0,0.5)";

    ctx.beginPath();

    ctx.ellipse(
        cx,
        cy + treeHeight * 0.52,
        maxRadius * 1.2,
        20,
        0,
        0,
        Math.PI * 2
    );

    ctx.fill();

    // Christmas tree spring
    const turns = 12;
    const segments = 1000;

    ctx.beginPath();

    for (let i = 0; i <= segments; i++) {

        const t = i / segments;

        const radius =
            maxRadius * (1 - t) * 0.95 + 3;

        const theta =
            t * turns * Math.PI * 2 + angle;

        const x = cx + Math.cos(theta) * radius;

        const y =
            cy - treeHeight / 2 +
            t * treeHeight +
            Math.sin(theta) * radius * 0.25;

        if (i === 0) {
            ctx.moveTo(x, y);
        } else {
            ctx.lineTo(x, y);
        }
    }

    // Main green spring
    ctx.strokeStyle = "#064d2a";
    ctx.lineWidth = 12;
    ctx.lineCap = "round";

    ctx.shadowColor = "#00ff77";
    ctx.shadowBlur = 18;

    ctx.stroke();

    // Bright green highlights
    ctx.strokeStyle = "#29d875";
    ctx.lineWidth = 5;
    ctx.shadowBlur = 10;

    ctx.stroke();

    ctx.shadowBlur = 0;

    // Metallic highlights
    for (let i = 0; i < segments; i += 3) {

        const t = i / segments;

        const radius =
            maxRadius * (1 - t) * 0.95 + 3;

        const theta =
            t * turns * Math.PI * 2 + angle;

        const x = cx + Math.cos(theta) * radius;

        const y =
            cy - treeHeight / 2 +
            t * treeHeight +
            Math.sin(theta) * radius * 0.25;

        ctx.fillStyle = "rgba(190,255,220,0.7)";

        ctx.beginPath();
        ctx.arc(x, y, 1.2, 0, Math.PI * 2);
        ctx.fill();
    }

    // Christmas lights
    lights.forEach(light => {

        const t = light.height;

        const radius =
            maxRadius * (1 - t) * 0.95 + 3;

        const theta =
            t * turns * Math.PI * 2 + angle;

        const x = cx + Math.cos(theta) * radius;

        const y =
            cy - treeHeight / 2 +
            t * treeHeight +
            Math.sin(theta) * radius * 0.25;

        ctx.shadowColor = light.color;
        ctx.shadowBlur = 16;

        ctx.fillStyle = light.color;

        ctx.beginPath();

        ctx.arc(
            x,
            y,
            light.size,
            0,
            Math.PI * 2
        );

        ctx.fill();
    });

    ctx.shadowBlur = 0;

    // Tree trunk
    ctx.fillStyle = "#70401f";

    ctx.fillRect(
        cx - 15,
        cy + treeHeight / 2 - 5,
        30,
        55
    );

    // Glowing Christmas star
    ctx.save();

    ctx.translate(
        cx,
        cy - treeHeight / 2 - 12
    );

    ctx.rotate(angle * 0.3);

    ctx.shadowColor = "#ffdd44";
    ctx.shadowBlur = 30;

    ctx.fillStyle = "#ffe66b";

    ctx.beginPath();

    for (let i = 0; i < 10; i++) {

        const r = i % 2 === 0 ? 24 : 10;

        const a =
            i * Math.PI / 5 - Math.PI / 2;

        const x = Math.cos(a) * r;
        const y = Math.sin(a) * r;

        if (i === 0) {
            ctx.moveTo(x, y);
        } else {
            ctx.lineTo(x, y);
        }
    }

    ctx.closePath();
    ctx.fill();

    ctx.restore();

    // Repeat animation
    requestAnimationFrame(draw);
}

draw();

</script>

</body>
</html>
