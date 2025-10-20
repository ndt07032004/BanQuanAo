/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

/**
 *
 * @author PC
 */

import Model.PendingEmailChange;
import Util.BDconnect;

import java.sql.*;

public class PendingEmailChangeDAO {

    public static void savePendingEmailChange(String username, String newEmail, String token, Timestamp expiresAt) {
        try (Connection conn = BDconnect.getConnection()) {
            String sql = "INSERT INTO pending_email_change (username, new_email, token, expires_at) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, newEmail);
            ps.setString(3, token);
            ps.setTimestamp(4, expiresAt);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static String getEmailByUsername(String username) {
        try (Connection conn = BDconnect.getConnection()) {
            String sql = "SELECT new_email FROM pending_email_change WHERE username = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("new_email");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public static PendingEmailChange findByToken(String token) {
        String sql = "SELECT * FROM pending_email_change WHERE token = ?";
        try (Connection con = BDconnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, token);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                PendingEmailChange change = new PendingEmailChange();
                change.setUsername(rs.getString("username"));
                change.setNewEmail(rs.getString("new_email"));
                change.setToken(token);
                change.setExpiresAt(rs.getTimestamp("expires_at"));
                return change;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
public static void deleteByUsername(String username) {
    String sql = "DELETE FROM pending_email_change WHERE username = ?";
    try (Connection con = BDconnect.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setString(1, username);
        ps.executeUpdate();
    } catch (Exception e) {
        e.printStackTrace();
    }
}
}