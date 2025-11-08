package client.command.normal;

import client.MapleClient;
import client.MapleCharacter;
import net.server.account.AccountTemplateService;
import net.server.account.AccountTemplateService.Template;

import java.util.List;

public class AccountInfoCommand {

    // Register this as @account
    public static boolean execute(MapleClient c, String[] args) {
        MapleCharacter chr = c.getPlayer();
        int accId = chr.getAccountID();

        AccountTemplateService svc = AccountTemplateService.getInstance();
        Template tpl = svc.getDefaultTemplate();

        List<MapleCharacter> chars = MapleCharacter.loadCharacters(accId, chr.getWorld());

        StringBuilder sb = new StringBuilder("[Account] ");
        sb.append("ID=").append(accId).append(" ");
        if (tpl != null) {
            sb.append("Tpl=").append(tpl.name).append("(").append(tpl.code).append(") ");
        } else {
            sb.append("Tpl=NONE ");
        }
        sb.append("Chars=").append(chars.size());
        chr.dropMessage(5, sb.toString());
        return true;
    }
}
