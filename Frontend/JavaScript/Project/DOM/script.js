let calculation = 0;

let score = document.getElementById("score");
let decreaseBtn = document.getElementById("decrease");
let resetBtn = document.getElementById("reset");
let increaseBtn = document.getElementById("increase");

// Display counter
function updateDisplay() {
    score.innerText = calculation;
    displayColor();
}

// Change counter color
function displayColor() {
    if (calculation === 0) {
        score.style.color = "red";
    } else {
        score.style.color = "green";
    }
}

// Decrease counter
decreaseBtn.addEventListener("click", function () {
    if (calculation > 0) {
        calculation--;
    }

    updateDisplay();
});

// Reset counter
resetBtn.addEventListener("click", function () {
    calculation = 0;
    updateDisplay();
});

// Increase counter
increaseBtn.addEventListener("click", function () {
    calculation++;
    updateDisplay();
});

// Initial display
updateDisplay();