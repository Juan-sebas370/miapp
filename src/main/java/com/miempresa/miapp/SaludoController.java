package com.miempresa.miapp;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class SaludoController {
    @GetMapping("/saludo")
public String saludo() {
        return "Hola, soy Sebastian, mi proyecto Docker + Spring Boot funciona perfecto!";
    }
}