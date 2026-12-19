// Enter in the input box starts the conversion instead of adding a new line.
// Shift + Enter still inserts a line break.
$(document).on("keydown", "#VAval", function(event) {
    if (event.key === "Enter" && !event.shiftKey) {
        event.preventDefault();
        $("#runVA").click();
    }
});
