package com.example.firstspringpro.Service;

import com.example.firstspringpro.Model.Crop;

import java.util.List;
import java.util.Optional;

public interface CropService {
    List<Crop> searchCrop(String name);
    List<String> suggestNames(String q); // for autosuggest
    Optional<Crop> findById(Long id);
    List<Crop> recommendBySoil(String soilType);
    List<Crop> predict(String soilType, String season, double monthlyRainfall);
}
