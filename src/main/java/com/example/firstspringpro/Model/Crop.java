package com.example.firstspringpro.Model;

import jakarta.persistence.*;

@Entity
@Table(name = "crops")
public class Crop {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private String season;
    private String sowing;
    private String water;
    private String fertilizer;
    private String harvesting;

    @Column(length = 2000)
    private String description;

    private String image;

    // Default constructor
    public Crop() {
    }

    // Parameterized constructor
    public Crop(String name, String season, String sowing, String water, String fertilizer, String harvesting, String description, String image) {
        this.name = name;
        this.season = season;
        this.sowing = sowing;
        this.water = water;
        this.fertilizer = fertilizer;
        this.harvesting = harvesting;
        this.description = description;
        this.image = image;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSeason() {
        return season;
    }

    public void setSeason(String season) {
        this.season = season;
    }

    public String getSowing() {
        return sowing;
    }

    public void setSowing(String sowing) {
        this.sowing = sowing;
    }

    public String getWater() {
        return water;
    }

    public void setWater(String water) {
        this.water = water;
    }

    public String getFertilizer() {
        return fertilizer;
    }

    public void setFertilizer(String fertilizer) {
        this.fertilizer = fertilizer;
    }

    public String getHarvesting() {
        return harvesting;
    }

    public void setHarvesting(String harvesting) {
        this.harvesting = harvesting;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    // toString
    @Override
    public String toString() {
        return "Crop{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", season='" + season + '\'' +
                ", sowing='" + sowing + '\'' +
                ", water='" + water + '\'' +
                ", fertilizer='" + fertilizer + '\'' +
                ", harvesting='" + harvesting + '\'' +
                ", description='" + description + '\'' +
                ", image='" + image + '\'' +
                '}';
    }

    public String getWatering() {
        return this.water;
    }
}
