function validatePasswordMatch() {
    const password = document.querySelector('[name="password"]');
    const confirm = document.querySelector('[name="confirmPassword"]');
    if (!password || !confirm) return true;
    if (password.value.length < 6) {
        alert('Password must contain at least 6 characters.');
        return false;
    }
    if (password.value !== confirm.value) {
        alert('Passwords do not match.');
        return false;
    }
    return true;
}

function confirmDelete(message) {
    return confirm(message || 'Are you sure you want to delete this record?');
}
