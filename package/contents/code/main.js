const desktopKeys = ["!", "@", "#", "$", "%"];

desktopKeys.forEach((key, index) => {
    const number = index + 1;
    registerShortcut(
        "Move Window and Follow to Desktop " + number,
        "Move Window and Follow to Desktop " + number,
        "Meta+" + key,
        () => {
            const window = workspace.activeWindow;
            const desktop = workspace.desktops[index];
            if (!window || !desktop || window.desktopWindow || window.dock) {
                return;
            }

            window.desktops = [desktop];
            if (window.desktops.some((assigned) => assigned.id === desktop.id)) {
                workspace.currentDesktop = desktop;
                workspace.activeWindow = window;
            }
        }
    );
});
