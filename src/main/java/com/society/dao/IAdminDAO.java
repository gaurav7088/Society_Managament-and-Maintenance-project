package com.society.dao;

import com.society.model.Admin;

public interface IAdminDAO {

    Admin login(String email, String password);
    
    
}
