package com.example.service;

import com.example.model.UtenteDTO;
import org.springframework.validation.BindingResult;

import java.util.Map;

public interface UtenteValidationService {
    Map<String, String> validate(UtenteDTO utenteDTO, BindingResult bindingResult);
}

