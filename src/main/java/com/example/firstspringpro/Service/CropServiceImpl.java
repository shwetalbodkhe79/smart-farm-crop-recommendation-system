package com.example.firstspringpro.Service;

import com.example.firstspringpro.Model.Crop;
import com.example.firstspringpro.Repository.CropRepository;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class CropServiceImpl implements CropService {

    private final CropRepository cropRepository;

    public CropServiceImpl(CropRepository cropRepository) {
        this.cropRepository = cropRepository;
    }

    @Override
    public List<Crop> searchCrop(String name) {
        if (name == null || name.trim().isEmpty()) {
            return Collections.emptyList();
        }
        return cropRepository.findByNameContainingIgnoreCase(name.trim());
    }

    @Override
    public List<String> suggestNames(String q) {
        if (q == null || q.trim().isEmpty()) return Collections.emptyList();
        List<Crop> list = cropRepository.findByNameContainingIgnoreCase(q.trim());
        return list.stream()
                .map(Crop::getName)
                .distinct()
                .limit(10)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<Crop> findById(Long id) {
        return cropRepository.findById(id);
    }

    @Override
    public List<Crop> recommendBySoil(String soilType) {
        // Simple heuristic: map soil types to crop keywords
        Map<String, List<String>> map = new HashMap<>();
        map.put("black", Arrays.asList("cotton", "soybean", "sugarcane"));
        map.put("alluvial", Arrays.asList("rice", "wheat", "sugarcane"));
        map.put("laterite", Arrays.asList("cashew", "millet", "groundnut"));
        map.put("sandy", Arrays.asList("groundnut", "bajra", "millet"));
        map.put("loamy", Arrays.asList("tomato", "wheat", "rice", "soybean"));

        List<String> keywords = map.getOrDefault(soilType.toLowerCase(), Collections.emptyList());

        if (keywords.isEmpty()) {
            // fallback - return some versatile crops
            return cropRepository.findByNameContainingIgnoreCase("tomato")
                    .stream()
                    .limit(6)
                    .collect(Collectors.toList());
        }

        // search DB for crops matching keywords
        List<Crop> results = new ArrayList<>();
        for (String k : keywords) {
            results.addAll(cropRepository.findByNameContainingIgnoreCase(k));
        }

        // dedupe and limit
        return results.stream()
                .distinct()
                .limit(12)
                .collect(Collectors.toList());
    }

    @Override
    public List<Crop> predict(String soilType, String season, double monthlyRainfall) {
        // Simple heuristic "AI": score crops based on matching season/soil keywords and rainfall suitability
        List<Crop> all = cropRepository.findAll();
        Map<Crop, Integer> score = new HashMap<>();

        for (Crop c : all) {
            int s = 0;
            if (c.getSeason() != null && season != null && c.getSeason().toLowerCase().contains(season.toLowerCase())) s += 4;
            if (c.getName() != null && soilType != null && c.getName().toLowerCase().contains(soilType.toLowerCase())) s += 2;

            // Watering description heuristic
            String w = c.getWatering() == null ? "" : c.getWatering().toLowerCase();
            if (monthlyRainfall <= 50 && w.contains("less")) s += 3;
            if (monthlyRainfall > 50 && w.contains("heavy")) s += 3;
            if (w.contains("moderate")) s += 2;

            score.put(c, s);
        }

        return score.entrySet().stream()
                .sorted(Map.Entry.<Crop, Integer>comparingByValue().reversed())
                .map(Map.Entry::getKey)
                .limit(8)
                .collect(Collectors.toList());
    }
}
