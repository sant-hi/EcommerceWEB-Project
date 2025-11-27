package com.Model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.Control.Product;

public class Model {

    private Connection con;
    private PreparedStatement pstmt;
    private ResultSet res;
    private Statement stmt;

    private String email;
    private String password;
    private String uname;
    private long phn;

    // Setters
    public void setEmail(String email) { this.email = email.trim(); }
    public void setPassword(String password) { this.password = password.trim(); }
    public void setUname(String uname) { this.uname = uname; }
    public void setPhn(long phn) { this.phn = phn; }

    // Constructor: establish DB connection
    public Model() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/e_commerce?useSSL=false&allowPublicKeyRetrieval=true", 
                "root", "SPsh@578"
            );
            System.out.println("Database connection successful!");
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Database connection failed!");
        }
    }

    // Register user
    public boolean registerUser() {
        String sql = "INSERT INTO users(uname,email,phone,password) VALUES(?,?,?,?)";
        try {
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, uname);
            pstmt.setString(2, email);
            pstmt.setLong(3, phn);
            pstmt.setString(4, password);
            int x = pstmt.executeUpdate();
            return x > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Login user
    public boolean loginUser() {
        if (con == null) return false;
        String sql = "SELECT * FROM users WHERE email=? AND password=?";
        try {
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, email);
            pstmt.setString(2, password);
            res = pstmt.executeQuery();
            return res.next();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Close all resources
    public void closeResources() {
        try {
            if (res != null) res.close();
            if (pstmt != null) pstmt.close();
            if (stmt != null) stmt.close();
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Get all categories
    public String[] getCategories() {
        try {
            stmt = con.createStatement();
            // Adjust column name based on your products table
            res = stmt.executeQuery("SELECT DISTINCT category FROM products ORDER BY category ASC");
            List<String> categories = new ArrayList<>();
            while (res.next()) {
                categories.add(res.getString("category"));
            }
            return categories.toArray(new String[0]);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new String[0];
    }

    // Get products based on category and sub-category
    public Product[] getProducts(String category, String subCategory) {
        try {
            String query = "SELECT id, name, category, sub_category, cost FROM products";
            boolean hasCategory = category != null && !category.isEmpty();
            boolean hasSub = subCategory != null && !subCategory.isEmpty();

            if (hasCategory || hasSub) {
                query += " WHERE ";
                if (hasCategory) query += "LOWER(category) = LOWER('" + category + "')";
                if (hasCategory && hasSub) query += " AND ";
                if (hasSub) query += "LOWER(sub_category) = LOWER('" + subCategory + "')";
            }

            stmt = con.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
            res = stmt.executeQuery(query);

            List<Product> products = new ArrayList<>();
            while (res.next()) {
                Product p = new Product();
                p.setId(res.getInt("id"));
                p.setName(res.getString("name"));
                p.setCategory(res.getString("category"));
                p.setPrice(res.getInt("cost"));
                products.add(p);
            }
            return products.toArray(new Product[0]);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new Product[0];
    }
}
