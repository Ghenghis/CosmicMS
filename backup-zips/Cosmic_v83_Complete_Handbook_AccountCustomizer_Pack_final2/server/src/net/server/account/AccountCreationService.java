package net.server.account;

import client.MapleClient;
import client.MapleCharacter;

public class AccountCreationService {

    public static void handlePostRegisterTemplate(MapleClient c, int accountId, String loginName) {
        if (c == null || accountId <= 0 || loginName == null) return;

        String code = null;
        int idx = loginName.indexOf('#');
        if (idx > 0 && idx < loginName.length() - 1) {
            code = loginName.substring(idx + 1);
        }

        AccountTemplateService svc = AccountTemplateService.getInstance();
        AccountTemplateService.Template tpl = null;

        if (code != null) {
            tpl = svc.getTemplateByCode(code);
        }
        if (tpl == null) {
            tpl = svc.getDefaultTemplate();
        }
        if (tpl == null) return;

        applyTemplate(c, accountId, tpl);
        svc.logAction(accountId, tpl.id, "AUTO_APPLY", null);
    }

    private static void applyTemplate(MapleClient c, int accountId,
                                      AccountTemplateService.Template tpl) {
        int created = 0;
        for (AccountTemplateService.TemplateCharacter tc : tpl.chars) {
            if (created >= tpl.maxChars) break;
            try {
                MapleCharacter chr = MapleCharacter.getDefault(c);
                chr.setJob(tc.job);
                chr.setLevel(tc.level);
                chr.changeMap(tc.map);
                chr.getStat().setStr(tc.str);
                chr.getStat().setDex(tc.dex);
                chr.getStat().setInt(tc.intel);
                chr.getStat().setLuk(tc.luk);
                chr.setRemainingAp(tc.ap);
                chr.setRemainingSp(tc.sp);
                if (tc.mesos > 0) {
                    chr.gainMeso(tc.mesos, false);
                }
                chr.setWorld(c.getWorld());
                chr.setAccountID(accountId);
                chr.saveNewChar();
                created++;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
