document.addEventListener('DOMContentLoaded', function () {
    const radioButtons = document.querySelectorAll('input[type="radio"]');
    const submitButton = document.querySelector('button[type="submit"], input[type="submit"]');

    submitButton.disabled = true; 

    function enableSubmitIfSelected() {
        const anySelected = Array.from(radioButtons).some(rb => rb.checked);
        if (submitButton) {
            submitButton.disabled = !anySelected;
        }
    }

    radioButtons.forEach(rb => {
        rb.addEventListener('change', enableSubmitIfSelected);
    });

    enableSubmitIfSelected();
});