package net.server.account;

import java.sql.*;
import java.util.*;
import tools.DatabaseConnection;

public class AccountTemplateService {

    private static final AccountTemplateService instance = new AccountTemplateService();
    public static AccountTemplateService getInstance() { return instance; }

    public static class TemplateCharacter {
        public int slot;
        public int job;
        public int level;
        public int map;
        public int str;
        public int dex;
        public int intel;
        public int luk;
        public int ap;
        public int sp;
        public int mesos;
        public String equipPresetJson;
        public String inventoryPresetJson;
    }

    public static class Template {
        public int id;
        public String name;
        public String code;
        public String description;
        public boolean isDefault;
        public boolean enabled;
        public int maxChars;
        public List<TemplateCharacter> chars = new ArrayList<TemplateCharacter>();
    }

    public Template getTemplateByCode(String code) {
        if (code == null || code.isEmpty()) return null;
        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                 "SELECT id,name,code,description,is_default,max_chars,enabled " +
                 "FROM account_templates WHERE code = ? AND enabled = 1")) {
            ps.setString(1, code);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Template t = mapTemplate(rs);
                    loadTemplateChars(con, t);
                    return t;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Template getDefaultTemplate() {
        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                 "SELECT id,name,code,description,is_default,max_chars,enabled " +
                 "FROM account_templates WHERE enabled = 1 " +
                 "ORDER BY is_default DESC, id ASC LIMIT 1");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                Template t = mapTemplate(rs);
                loadTemplateChars(con, t);
                return t;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public void logAction(int accountId, int templateId, String action, String gmName) {
        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                 "INSERT INTO account_template_audit (account_id, template_id, action, gm_name) " +
                 "VALUES (?,?,?,?)")) {
            ps.setInt(1, accountId);
            ps.setInt(2, templateId);
            ps.setString(3, action);
            ps.setString(4, gmName);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private Template mapTemplate(ResultSet rs) throws SQLException {
        Template t = new Template();
        t.id = rs.getInt("id");
        t.name = rs.getString("name");
        t.code = rs.getString("code");
        t.description = rs.getString("description");
        t.isDefault = rs.getInt("is_default") == 1;
        t.maxChars = rs.getInt("max_chars");
        t.enabled = rs.getInt("enabled") == 1;
        return t;
    }

    private void loadTemplateChars(Connection con, Template t) throws SQLException {
        try (PreparedStatement ps = con.prepareStatement(
            "SELECT slot,job,level,map,str,dex,`int`,luk,ap,sp,mesos," +
            "equip_preset_json,inventory_preset_json " +
            "FROM account_template_characters WHERE template_id = ? ORDER BY slot ASC")) {
            ps.setInt(1, t.id);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    TemplateCharacter c = new TemplateCharacter();
                    c.slot = rs.getInt("slot");
                    c.job = rs.getInt("job");
                    c.level = rs.getInt("level");
                    c.map = rs.getInt("map");
                    c.str = rs.getInt("str");
                    c.dex = rs.getInt("dex");
                    c.intel = rs.getInt("int");
                    c.luk = rs.getInt("luk");
                    c.ap = rs.getInt("ap");
                    c.sp = rs.getInt("sp");
                    c.mesos = rs.getInt("mesos");
                    c.equipPresetJson = rs.getString("equip_preset_json");
                    c.inventoryPresetJson = rs.getString("inventory_preset_json");
                    t.chars.add(c);
                }
            }
        }
    }
}
