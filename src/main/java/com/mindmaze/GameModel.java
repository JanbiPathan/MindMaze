/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author janbi
 */
package com.mindmaze;

/**
 * Simple POJO for games.
 */
public class GameModel {
    private int id;
    private String name;
    private String description;
    private String filePath;   // maps to DB 'filepath'
    private String category;
    private String image;      // maps to DB 'image' (path)

    public GameModel() {}

    public int getId() {
        return id;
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

    public String getDescription() {
        return description;
    }
    public void setDescription(String description) {
        this.description = description;
    }

    // filePath getter / setter (note capitalization)
    public String getFilePath() {
        return filePath;
    }
    public void setFilePath(String filePath) {
        this.filePath = filePath;
    }

    // category getter / setter
    public String getCategory() {
        return category;
    }
    public void setCategory(String category) {
        this.category = category;
    }

    // image getter / setter (stores image path)
    public String getImage() {
        return image;
    }
    public void setImage(String image) {
        this.image = image;
    }
}
