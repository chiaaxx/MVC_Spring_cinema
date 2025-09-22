package com.example.service;

import com.example.model.UserRole;
import com.example.repository.UserRoleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class UserRoleServiceImpl implements UserRoleService{

    @Autowired
    private UserRoleRepository userRoleRepository;

    public Optional<UserRole> findByName(String name) {
        return userRoleRepository.findByName(name);
    }
}

