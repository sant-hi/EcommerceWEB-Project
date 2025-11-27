package com.Control;

public class Product {
    private int id;
    private String name;
    private String categoryId;
   
    private int price;

    public void setId(int id) { this.id = id; }
    public void setName(String name) { this.name = name; }
    public void setCategory(String category) { this.categoryId = category; }
   
    public void setPrice(double price2) { this.price = (int) price2; }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getCategory() { return categoryId; }
  
    public int getPrice() { return price; }
}
