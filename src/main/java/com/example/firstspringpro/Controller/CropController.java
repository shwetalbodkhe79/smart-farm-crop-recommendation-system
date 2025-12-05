package com.example.firstspringpro.Controller;

import com.example.firstspringpro.Model.Crop;
import com.example.firstspringpro.Service.CropService;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class CropController {

    private final CropService cropService;

    public CropController(CropService cropService) {
        this.cropService = cropService;
    }

    // Thymeleaf page
    @GetMapping("/crop-suggestion")
    public String cropSuggestionPage() {
        return "crop-suggestion";
    }

    @GetMapping("/crop/{id}")
    public String cropDetailPage(@PathVariable Long id, Model model) {
        cropService.findById(id).ifPresent(crop -> model.addAttribute("crop", crop));
        return "crop-detail";
    }

    // REST endpoints for AJAX
    @GetMapping("/api/crops")
    @ResponseBody
    public List<Crop> apiSearch(@RequestParam(name = "q", required = false) String q) {
        if (q == null || q.trim().isEmpty()) {
            return List.of();
        }
        return cropService.searchCrop(q);
    }

    @GetMapping("/api/autosuggest")
    @ResponseBody
    public List<String> apiSuggest(@RequestParam("q") String q) {
        return cropService.suggestNames(q);
    }

    @GetMapping("/api/crops/{id}")
    @ResponseBody
    public ResponseEntity<Crop> apiGetCrop(@PathVariable Long id) {
        return cropService.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/api/recommend/soil")
    @ResponseBody
    public List<Crop> apiRecommendBySoil(@RequestParam("soil") String soil) {
        return cropService.recommendBySoil(soil);
    }

    @GetMapping("/api/predict")
    @ResponseBody
    public List<Crop> apiPredict(@RequestParam("soil") String soil,
                                 @RequestParam("season") String season,
                                 @RequestParam("rainfall") double rainfall) {
        return cropService.predict(soil, season, rainfall);
    }
}
