function validateSearch() {
    var source = document.getElementById("source").value.trim();
    var destination = document.getElementById("destination").value.trim();

    if (source === "") {
        alert("Please select a Source location.");
        return false;
    }
    if (destination === "") {
        alert("Please select a Destination location.");
        return false;
    }
    if (source.toLowerCase() === destination.toLowerCase()) {
        alert("Source and Destination cannot be the same.");
        return false;
    }
    return true;
}

function validateLogin() {
    var username = document.getElementById("username").value.trim();
    var password = document.getElementById("password").value;

    if (username === "" || password === "") {
        alert("Please enter both username and password.");
        return false;
    }
    return true;
}

function validateRegistration() {
    var username = document.getElementById("username").value.trim();
    var email = document.getElementById("email").value.trim();
    var password = document.getElementById("password").value;
    var confirmPassword = document.getElementById("confirmPassword").value;

    if (username.length < 3) {
        alert("Username must be at least 3 characters long.");
        return false;
    }

    var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email)) {
        alert("Please enter a valid email address.");
        return false;
    }

    if (password.length < 4) {
        alert("Password must be at least 4 characters long.");
        return false;
    }

    if (password !== confirmPassword) {
        alert("Passwords do not match.");
        return false;
    }

    return true;
}