package com.example.service;

import com.example.model.UserRole;
import java.util.Optional;

public interface UserRoleService {
    Optional<UserRole> findByName(String name);

}
