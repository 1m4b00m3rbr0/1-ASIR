// Selecciona todas las celdas del tablero
const cells = document.querySelectorAll('[data-cell]');

// Selecciona el botón de reinicio
const restartButton = document.getElementById('restartButton');

// Selecciona el selector de modo de juego
const modeSelector = document.getElementById('mode');

// Combinaciones ganadoras del juego (líneas horizontales, verticales y diagonales)
const winningCombinations = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6]
];

// Define el turno inicial (X siempre comienza)
let currentTurn = 'X';

// Inicializa el estado del juego con todas las celdas vacías
let gameState = Array(9).fill(null);

// Obtiene el modo de juego actual desde el selector
let gameMode = modeSelector.value;

// Añade un evento para cambiar el modo de juego y reiniciar el juego
modeSelector.addEventListener('change', () => {
    gameMode = modeSelector.value;
    startGame();
});

// Añade un evento de clic a cada celda del tablero para manejar jugadas
cells.forEach(cell => {
    cell.addEventListener('click', handleClick, { once: true });
});

// Añade un evento de clic al botón de reinicio para reiniciar el juego
restartButton.addEventListener('click', startGame);

// Función que maneja los clics en las celdas
function handleClick(e) {
    const cell = e.target;
    const cellIndex = Array.from(cells).indexOf(cell);

    // Si la celda ya está ocupada, no hacer nada
    if (gameState[cellIndex] !== null) {
        return;
    }

    // Actualiza el estado del juego y el contenido de la celda
    gameState[cellIndex] = currentTurn;
    cell.textContent = currentTurn;

    // Verifica si el jugador actual ha ganado
    if (checkWin(currentTurn)) {
        alert(`${currentTurn} ha ganado!`);
        endGame();
        // Verifica si hay un empate
    } else if (gameState.every(cell => cell !== null)) {
        alert('Es un empate!');
        endGame();
    } else {
        // Cambia el turno
        currentTurn = currentTurn === 'X' ? 'O' : 'X';

        // Si es el turno de la máquina, hace un movimiento
        if (gameMode === 'ai' && currentTurn === 'O') {
            aiMove();
        }
    }
}

// Función que realiza el movimiento de la máquina (IA)
function aiMove() {
    // Encuentra todas las celdas vacías
    const emptyCells = gameState.map((cell, index) => cell === null ? index : null).filter(index => index !== null);

    // Selecciona una celda vacía al azar
    const randomIndex = emptyCells[Math.floor(Math.random() * emptyCells.length)];

    // Actualiza el estado del juego y el contenido de la celda seleccionada por la máquina
    gameState[randomIndex] = 'O';
    cells[randomIndex].textContent = 'O';

    // Verifica si la máquina ha ganado
    if (checkWin('O')) {
        alert('O ha ganado!');
        endGame();
        // Verifica si hay un empate
    } else if (gameState.every(cell => cell !== null)) {
        alert('Es un empate!');
        endGame();
    } else {
        // Cambia el turno de nuevo al jugador
        currentTurn = 'X';
    }
}

// Función que verifica si el jugador actual ha ganado
function checkWin(currentTurn) {
    return winningCombinations.some(combination => {
        return combination.every(index => {
            return gameState[index] === currentTurn;
        });
    });
}

// Función que termina el juego, removiendo los eventos de clic de las celdas
function endGame() {
    cells.forEach(cell => {
        cell.removeEventListener('click', handleClick);
    });
}

// Función que reinicia el juego a su estado inicial
function startGame() {
    gameState.fill(null); // Vacía el estado del juego
    currentTurn = 'X'; // Reinicia el turno a 'X'
    cells.forEach(cell => {
        cell.textContent = ''; // Limpia el contenido de cada celda
        cell.addEventListener('click', handleClick, { once: true }); // Añade el evento de clic a cada celda
    });
}

// Inicia el juego al cargar la página
startGame();