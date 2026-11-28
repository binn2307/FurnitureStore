package com.furniturestore.model;

public class Category {
    private int id;
    private String name;
    private String slug;
    
    public int getId() {
        return id;
    }
    public String getSlug() {
        return slug;
    }
    public void setSlug(String slug) {
        this.slug = slug;
    }
    public void setId(int id) {
        this.id = id;
    }
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }
}