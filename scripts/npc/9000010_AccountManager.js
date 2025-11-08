/*
 * Account Manager NPC (9000010)
 * Read-only overview of account & default template.
 */
importPackage(Packages.net.server.account);

function start() {
    var p = cm.getPlayer();
    var svc = AccountTemplateService.getInstance();
    var tpl = svc.getDefaultTemplate();

    var msg = "#e#bAccount Manager#k#n\r\n";
    msg += "Account ID: #b" + p.getAccountID() + "#k\r\n";
    if (tpl != null) {
        msg += "Default Template: #b" + tpl.name + " (" + tpl.code + ")#k\r\n";
        msg += "Max Template Characters: #b" + tpl.maxChars + "#k\r\n";
    } else {
        msg += "No default template configured.\r\n";
    }
    msg += "\r\nUse @account for quick info.";
    cm.sendOk(msg);
    cm.dispose();
}
