package com.librarymanagement.common;

import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class ApiStatusController {

    @GetMapping("/api/health")
    public Map<String, String> health() {
        return Map.of(
            "status", "UP",
            "application", "Library Management Backend",
            "messageKh", "ប្រព័ន្ធ Backend ដំណើរការហើយ",
            "messageEn", "Library backend is running"
        );
    }
}
