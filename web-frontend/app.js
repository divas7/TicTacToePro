const board = document.getElementById('board');
const cells = document.querySelectorAll('.cell');
const statusBadge = document.getElementById('status');
const scoreX = document.getElementById('score-x');
const scoreO = document.getElementById('score-o');
const resetBtn = document.getElementById('reset-btn');
const settingsBtn = document.getElementById('settings-btn');
const winnerModal = document.getElementById('winner-modal');
const winnerText = document.getElementById('winner-text');
const modalResetBtn = document.getElementById('modal-reset-btn');

// Settings Modal Elements
const settingsModal = document.getElementById('settings-modal');
const closeSettingsBtn = document.getElementById('close-settings');
const settingsForm = document.getElementById('settings-form');
const difficultySelect = document.getElementById('difficulty-select');
const soundToggle = document.getElementById('sound-toggle');
const animationsToggle = document.getElementById('animations-toggle');

let currentPlayer = 'X';
let gameActive = true;
let gameState = ["", "", "", "", "", "", "", "", ""];
let scores = { X: 0, O: 0 };
let settings = {
    difficulty: 'medium',
    sound: true,
    animations: true
};

const winningConditions = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8],
    [0, 3, 6], [1, 4, 7], [2, 5, 8],
    [0, 4, 8], [2, 4, 6]
];

function handleCellClick(clickedCellEvent) {
    const clickedCell = clickedCellEvent.target;
    const clickedCellIndex = parseInt(clickedCell.getAttribute('data-index'));

    if (gameState[clickedCellIndex] !== "" || !gameActive) {
        return;
    }

    handleCellPlayed(clickedCell, clickedCellIndex);
    handleResultValidation();
}

function handleCellPlayed(clickedCell, clickedCellIndex) {
    gameState[clickedCellIndex] = currentPlayer;
    clickedCell.classList.add(currentPlayer.toLowerCase());

    // Feedback
    if (settings.sound) {
        playMoveSound();
    }
    triggerHaptic();
}

function playMoveSound() {
    const audioCtx = new (window.AudioContext || window.webkitAudioContext)();
    const oscillator = audioCtx.createOscillator();
    const gainNode = audioCtx.createGain();

    oscillator.type = 'sine';
    oscillator.frequency.setValueAtTime(currentPlayer === 'X' ? 440 : 330, audioCtx.currentTime); // A4 for X, E4 for O

    gainNode.gain.setValueAtTime(0.1, audioCtx.currentTime);
    gainNode.gain.exponentialRampToValueAtTime(0.01, audioCtx.currentTime + 0.1);

    oscillator.connect(gainNode);
    gainNode.connect(audioCtx.destination);

    oscillator.start();
    oscillator.stop(audioCtx.currentTime + 0.1);
}

function triggerHaptic() {
    if ("vibrate" in navigator) {
        navigator.vibrate(20); // Short 20ms pulse
    }
}

function handleResultValidation() {
    let roundWon = false;
    for (let i = 0; i <= 7; i++) {
        const winCondition = winningConditions[i];
        let a = gameState[winCondition[0]];
        let b = gameState[winCondition[1]];
        let c = gameState[winCondition[2]];
        if (a === '' || b === '' || c === '') {
            continue;
        }
        if (a === b && b === c) {
            roundWon = true;
            break;
        }
    }

    if (roundWon) {
        showWinner(`Player ${currentPlayer} Wins!`);
        scores[currentPlayer]++;
        updateScores();
        gameActive = false;

        // Win Feedback
        if (settings.sound) playWinSound();
        triggerWinHaptic();
        return;
    }

    let roundDraw = !gameState.includes("");
    if (roundDraw) {
        showWinner("It's a Draw!");
        gameActive = false;

        // Draw Feedback
        if (settings.sound) playDrawSound();
        triggerDrawHaptic();
        return;
    }

    handlePlayerChange();
}

function playWinSound() {
    const audioCtx = new (window.AudioContext || window.webkitAudioContext)();
    const notes = [523.25, 659.25, 783.99, 1046.50]; // C5, E5, G5, C6

    notes.forEach((freq, i) => {
        const osc = audioCtx.createOscillator();
        const gain = audioCtx.createGain();
        osc.frequency.setValueAtTime(freq, audioCtx.currentTime + i * 0.1);
        gain.gain.setValueAtTime(0.1, audioCtx.currentTime + i * 0.1);
        gain.gain.exponentialRampToValueAtTime(0.01, audioCtx.currentTime + i * 0.1 + 0.2);
        osc.connect(gain);
        gain.connect(audioCtx.destination);
        osc.start(audioCtx.currentTime + i * 0.1);
        osc.stop(audioCtx.currentTime + i * 0.1 + 0.2);
    });
}

function playDrawSound() {
    const audioCtx = new (window.AudioContext || window.webkitAudioContext)();
    const osc = audioCtx.createOscillator();
    const gain = audioCtx.createGain();
    osc.frequency.setValueAtTime(300, audioCtx.currentTime);
    osc.frequency.linearRampToValueAtTime(150, audioCtx.currentTime + 0.3);
    gain.gain.setValueAtTime(0.1, audioCtx.currentTime);
    gain.gain.exponentialRampToValueAtTime(0.01, audioCtx.currentTime + 0.3);
    osc.connect(gain);
    gain.connect(audioCtx.destination);
    osc.start();
    osc.stop(audioCtx.currentTime + 0.3);
}

function triggerWinHaptic() {
    if ("vibrate" in navigator) {
        navigator.vibrate([100, 50, 100]); // Victory drum beat
    }
}

function triggerDrawHaptic() {
    if ("vibrate" in navigator) {
        navigator.vibrate(200); // Shorter single pulse
    }
}

function handlePlayerChange() {
    currentPlayer = currentPlayer === "X" ? "O" : "X";
    statusBadge.innerText = `Player ${currentPlayer}'s Turn`;
}

function showWinner(message) {
    winnerText.innerText = message;
    winnerModal.classList.add('active');
}

function updateScores() {
    scoreX.innerText = scores.X;
    scoreO.innerText = scores.O;
}

function restartGame() {
    gameActive = true;
    currentPlayer = "X";
    gameState = ["", "", "", "", "", "", "", "", ""];
    statusBadge.innerText = `Player X's Turn`;
    cells.forEach(cell => {
        cell.classList.remove('x');
        cell.classList.remove('o');
    });
    winnerModal.classList.remove('active');
}

cells.forEach(cell => cell.addEventListener('click', handleCellClick));
resetBtn.addEventListener('click', restartGame);
modalResetBtn.addEventListener('click', restartGame);

// Settings Handlers
settingsBtn.addEventListener('click', () => {
    // Populate form with current settings
    difficultySelect.value = settings.difficulty;
    soundToggle.checked = settings.sound;
    animationsToggle.checked = settings.animations;
    settingsModal.classList.add('active');
});

closeSettingsBtn.addEventListener('click', () => {
    settingsModal.classList.remove('active');
});

settingsForm.addEventListener('submit', (e) => {
    e.preventDefault();

    // Save settings
    settings.difficulty = difficultySelect.value;
    settings.sound = soundToggle.checked;
    settings.animations = animationsToggle.checked;

    // Persist to local storage
    localStorage.setItem('ticTacToePro_settings', JSON.stringify(settings));

    // Sync with backend (proactive)
    updateBackendSettings(settings);

    settingsModal.classList.remove('active');
    console.log('Settings saved:', settings);
});

// Load Settings on Init
function loadSettings() {
    const saved = localStorage.getItem('ticTacToePro_settings');
    if (saved) {
        settings = JSON.parse(saved);
        console.log('Loaded settings:', settings);
    }
}

async function updateBackendSettings(newSettings) {
    try {
        await fetch('http://localhost:8000/settings/', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(newSettings)
        });
    } catch (e) {
        console.log('Backend sync failed (offline mode)');
    }
}

loadSettings();

// Mock Backend Call Example
async function syncWithBackend() {
    try {
        const response = await fetch('http://localhost:8000/health/');
        const data = await response.json();
        console.log('Backend sync:', data);
    } catch (e) {
        console.log('Backend not running locally, using offline mode.');
    }
}

syncWithBackend();
