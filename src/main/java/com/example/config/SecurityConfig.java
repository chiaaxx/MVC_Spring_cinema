package com.example.config;


import com.example.authentication.CustomAuthenticationFailureHandler;
import com.example.authentication.CustomAuthenticationProvider;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityCustomizer;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.session.HttpSessionEventPublisher;


@Configuration
@EnableWebSecurity
public class SecurityConfig {


    private final CustomAuthenticationProvider customAuthProvider;

    @Autowired
    private CustomAuthenticationFailureHandler customFailureHandler;


    public SecurityConfig(CustomAuthenticationProvider customAuthProvider) {
        this.customAuthProvider = customAuthProvider;
    }




    @Bean
    protected SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {

        http
                .authenticationProvider(customAuthProvider)
                .authorizeRequests((authorize)-> authorize
                        .requestMatchers("/login", "/authenticateUser","/error","/validate", "/logout", "/registrazione", "/creaAdmin", "/css/**", "/js/**").permitAll()
                        .requestMatchers("/","/homepage").authenticated()
                        .anyRequest().authenticated()

                )
                .formLogin(form -> form
                        .loginPage("/login") // page Login
                        .loginProcessingUrl("/authenticateUser")
                        .defaultSuccessUrl("/homepage", true)  // torna alla homepage se autenticato
                        .failureHandler(customFailureHandler)
                        //.failureUrl("/login?error=true")    // mostra messaggio di errore se login fallisce
                        .usernameParameter("email")
                        .passwordParameter("password")
                        .permitAll()

                ).logout(logout -> logout
                        .logoutUrl("/logout")
                        .logoutSuccessUrl("/login?logout=true")
                        .deleteCookies("JSESSIONID")
                        .permitAll()
                )
                .exceptionHandling(exception -> exception
                        .accessDeniedPage("/accessDenied")
                )
                .sessionManagement(session -> session
                        .invalidSessionUrl("/")
                )

        ;

        return http.build();

    }

    @Bean
    public WebSecurityCustomizer webSecurityCustomizer() {
        return (web) -> web.ignoring().requestMatchers(
                "/WEB-INF/**",
                "/.well-known/**"
        );
    }

    @Bean
    public static HttpSessionEventPublisher httpSessionEventPublisher() {
        return new HttpSessionEventPublisher();
    }

    @Bean
    public AuthenticationManager authenticationManager(AuthenticationConfiguration authConfig) throws Exception {
        return authConfig.getAuthenticationManager();
    }

}



