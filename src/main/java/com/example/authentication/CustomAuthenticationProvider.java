package com.example.authentication;

import com.example.model.Admin;
import com.example.model.UserRole;
import com.example.model.Utente;
import com.example.service.AdminService;
import com.example.service.UtenteService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;


@Component
public class CustomAuthenticationProvider implements AuthenticationProvider {

    private static final Logger logger = LoggerFactory.getLogger(CustomAuthenticationProvider.class);

    @Autowired
    private UtenteService utenteService;

    @Autowired
    private AdminService adminService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    public Authentication authenticate (Authentication authentication) throws AuthenticationException {


        String email = authentication.getName();
        String password = authentication.getCredentials().toString();


        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            throw new BadCredentialsException("Compila tutti i campi.");
        }


        int result = authorizedUser(email, password);

        List<GrantedAuthority> grantedAuthos = new ArrayList<>();

        if(result == 1){

            Utente matchingUser = utenteService.findByEmail(email);
            Set<UserRole> roles = matchingUser.getUserRoles();
            grantedAuthos = roles.stream()
                    .map(role -> new SimpleGrantedAuthority(role.getName()))
                    .collect(Collectors.toList());
            Authentication auth = new UsernamePasswordAuthenticationToken(email, password, grantedAuthos);


            return auth;
        } else if(result == 0){

            grantedAuthos.add(() -> "ROLE_ADMIN");
            Authentication auth = new UsernamePasswordAuthenticationToken(email, password, grantedAuthos);
            return auth;
        }else{

            throw new BadCredentialsException("Email o password errate.");
        }

    }

    private int authorizedUser(String email, String password) {

            Admin matchAdmin = adminService.findByEmail(email);
            if (matchAdmin != null && passwordEncoder.matches(password, matchAdmin.getPasswordHash())) {
                return 0;
            }

            Utente matchingUser = utenteService.findByEmail(email);
            if (matchingUser != null && passwordEncoder.matches(password, matchingUser.getPasswordHash())) {
                return 1;
            }

            return -1;

    }

    @Override
    public boolean supports(Class<?> authentication) {
        return UsernamePasswordAuthenticationToken.class.isAssignableFrom(authentication);
    }

}
