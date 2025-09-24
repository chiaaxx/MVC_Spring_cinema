package com.example.exception;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.NoHandlerFoundException;

@ControllerAdvice
public class GlobalExceptionHandler {

    // gestisco eccezioni personalizzate
    @ExceptionHandler(UserAlreadyExistException.class)
    public String handleUserAlreadyExistException(UserAlreadyExistException ex, Model model) {
        model.addAttribute("errorMessage", ex.getMessage());
        ex.printStackTrace();
        return "error/userExistsError";
    }

    // gestione error 404
    @ExceptionHandler(NoHandlerFoundException.class)
    public String handle404(NoHandlerFoundException ex, Model model) {
        model.addAttribute("errorMessage", "La pagina richiesta non è stata trovata.");
        return "error/error404";
    }

    // gestisco errori generici
    @ExceptionHandler(Exception.class)
    public String handleException(Exception ex, Model model) {
        // Qui puoi fare log di eccezione se vuoi
        ex.printStackTrace();
        model.addAttribute("errorMessage", "Errore interno. Riprovare più tardi.");
        return "error/erroregenerico";
    }


}

