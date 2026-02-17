const vscode = acquireVsCodeApi();

window.addEventListener("load", main);

function main() {
    //
    const shownewsCheck = document.getElementById("shownews");
    shownewsCheck.addEventListener('change', function () {
        vscode.postMessage({ command: 'shownews', value: this.checked ? true : false });
    });
}
