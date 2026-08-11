/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mindmaze.util;

public class TestDB {
    public static void main(String[] args) {
        DBConnection.getConnection();
        DBConnection.closeConnection();
    }
}

