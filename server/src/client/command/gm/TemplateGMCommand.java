package client.command.gm;

import client.MapleClient;
import client.MapleCharacter;
import net.server.account.AccountTemplateService;
import tools.DatabaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class TemplateGMCommand {

    // Register:
    // !templatelist
    // !templatesetdefault <id>
    public static boolean execute(MapleClient c, String[] args) {
        MapleCharacter gm = c.getPlayer();
        if (args.length == 0) {
            gm.dropMessage(6, "Usage: !templatelist / !templatesetdefault <id>");
            return true;
        }
        String sub = args[0].toLowerCase();
        switch (sub) {
            case "templatelist":
                listTemplates(gm);
                return true;
            case "templatesetdefault":
                if (args.length < 2) {
                    gm.dropMessage(6, "Usage: !templatesetdefault <id>");
                    return true;
                }
                try {
                    int id = Integer.parseInt(args[1]);
                    setDefaultTemplate(gm, id);
                } catch (NumberFormatException e) {
                    gm.dropMessage(6, "Invalid template id.");
                }
                return true;
            default:
                return false;
        }
    }

    private static void listTemplates(MapleCharacter gm) {
        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                 "SELECT id,name,code,is_default,enabled,max_chars FROM account_templates ORDER BY id ASC");
             ResultSet rs = ps.executeQuery()) {

            gm.dropMessage(6, "Templates:");
            while (rs.next()) {
                String line = String.format(
                    "ID=%d Name=%s Code=%s Default=%d Enabled=%d Max=%d",
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("code"),
                    rs.getInt("is_default"),
                    rs.getInt("enabled"),
                    rs.getInt("max_chars")
                );
                gm.dropMessage(6, line);
            }
        } catch (Exception e) {
            gm.dropMessage(6, "Error: " + e.getMessage());
        }
    }

    private static void setDefaultTemplate(MapleCharacter gm, int id) {
        try (Connection con = DatabaseConnection.getConnection()) {
            try (PreparedStatement ps = con.prepareStatement(
                "UPDATE account_templates SET is_default = 0")) {
                ps.executeUpdate();
            }
            int updated;
            try (PreparedStatement ps = con.prepareStatement(
                "UPDATE account_templates SET is_default = 1 WHERE id = ?")) {
                ps.setInt(1, id);
                updated = ps.executeUpdate();
            }
            if (updated == 0) {
                gm.dropMessage(6, "No template with id " + id);
            } else {
                AccountTemplateService.getInstance().getDefaultTemplate();
                gm.dropMessage(6, "Default template set to " + id);
            }
        } catch (Exception e) {
            gm.dropMessage(6, "Error: " + e.getMessage());
        }
    }
}
