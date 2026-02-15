<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
<title>Should I Text Him?</title>

<style>
:root {
    --bg: linear-gradient(135deg, #ffd6e7, #ffeaf4);
    --card: white;
    --text: #333;
    --accent: #ff4d88;
}

body.dark {
    --bg: linear-gradient(135deg, #1e1e2f, #2b2b45);
    --card: #2f2f4a;
    --text: #f5f5f5;
    --accent: #ff79c6;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: var(--bg);
    display: flex;
    justify-content: center;
    align-items: flex-start;
    min-height: 100vh;
    padding: 15px;
    transition: 0.4s;
}

.card {
    background: var(--card);
    width: 100%;
    max-width: 420px;
    border-radius: 25px;
    padding: 25px;
    box-shadow: 0 10px 30px rgba(255,105,180,0.2);
    color: var(--text);
    display: flex;
    flex-direction: column;
}

h1 {
    text-align: center;
    color: var(--accent);
    font-size: 22px;
    margin-bottom: 20px;
}

input {
    width: 100%;
    padding: 14px;
    border-radius: 20px;
    border: 1px solid #ddd;
    font-size: 15px;
    margin-bottom: 15px;
}

.button-group {
    display: flex;
    gap: 10px;
}

button {
    flex: 1;
    padding: 14px;
    border-radius: 25px;
    border: none;
    background: var(--accent);
    color: white;
    font-size: 15px;
    cursor: pointer;
    transition: 0.2s;
}

button:active {
    transform: scale(0.97);
}

#loading {
    margin-top: 15px;
    text-align: center;
    display: none;
}

.dots::after {
    content: "";
    animation: dots 1.5s infinite;
}

@keyframes dots {
    0% { content: ""; }
    33% { content: "."; }
    66% { content: ".."; }
    100% { content: "..."; }
}

#result {
    margin-top: 15px;
    white-space: pre-line;
    font-weight: 500;
}

/* HISTORY STYLING */
.history-container {
    margin-top: 20px;
    max-height: 200px;
    overflow-y: auto;
}

.history-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 10px;
}

.history-header span {
    font-weight: bold;
    color: var(--accent);
}

.history-header button {
    padding: 5px 10px;
    font-size: 12px;
    border-radius: 15px;
}

.history-item {
    background: rgba(255, 105, 180, 0.15);
    border-radius: 15px;
    padding: 10px;
    margin-bottom: 10px;
    font-size: 13px;
    white-space: pre-line;
}
</style>
</head>

<body>

<div class="card">
    <h1>Should I Text Him? 💌</h1>

    <input type="text" id="situation" placeholder="Type your situation...">

    <div class="button-group">
        <button onclick="decide()">Tell Me</button>
        <button onclick="toggleDark()">🌙</button>
    </div>

    <div id="loading" class="dots">Thinking</div>
    <div id="result"></div>

    <div class="history-container">
        <div class="history-header">
            <span>💾 History</span>
            <button onclick="clearHistory()">Clear All</button>
        </div>
        <div id="history"></div>
    </div>
</div>

<audio id="clickSound">
    <source src="https://www.soundjay.com/buttons/sounds/button-16.mp3" type="audio/mpeg">
</audio>

<script>
const answers = [
    "No. Protect your peace.",
    "Yes… but don’t double text.",
    "Wait a little. Let him miss you.",
    "Text him casually. Act chill.",
    "Absolutely not. Stand strong queen.",
    "Okay fine… but keep it short."
];

function decide() {
    document.getElementById("clickSound").play();
    const situationInput = document.getElementById("situation").value.toLowerCase();
    let response = "";

    document.getElementById("loading").style.display = "block";
    document.getElementById("result").innerText = "";

    setTimeout(() => {
        document.getElementById("loading").style.display = "none";

        // Keyword logic
        if (situationInput.includes("late") || situationInput.includes("reply")) {
            response = "He replied late? Relax. Don’t reward slow energy.";
        }
        else if (situationInput.includes("ex")) {
            response = "If his ex is involved… absolutely no texting.";
        }
        else if (situationInput.includes("busy")) {
            response = "If he says he's busy, let him be busy.";
        }
        else if (situationInput.includes("fight") || situationInput.includes("argue")) {
            response = "After a fight, give space. Emotions need to cool.";
        }
        else if (situationInput.includes("miss")) {
            response = "If you miss him… text once. Not twice.";
        }
        else {
            const randomIndex = Math.floor(Math.random() * answers.length);
            response = answers[randomIndex];
        }

        const now = new Date();
        const time = now.toLocaleTimeString([], {hour: '2-digit', minute:'2-digit'});
        const finalText =
            `[${time}] 💬 ${situationInput || "No situation"}\n💖 ${response}`;

        document.getElementById("result").innerText = finalText;

        saveHistory(finalText);

    }, 1500);
}

function toggleDark() {
    document.body.classList.toggle("dark");
}

function saveHistory(text) {
    let history = JSON.parse(localStorage.getItem("history")) || [];
    history.unshift(text);
    if (history.length > 5) history = history.slice(0,5);
    localStorage.setItem("history", JSON.stringify(history));
    displayHistory();
}

function displayHistory() {
    const history = JSON.parse(localStorage.getItem("history")) || [];
    document.getElementById("history").innerHTML =
        history.map(item => `<div class="history-item">${item}</div>`).join("");
}

function clearHistory() {
    localStorage.removeItem("history");
    displayHistory();
}

displayHistory();
</script>

</body>
</html>
