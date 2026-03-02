package com.cab.demo.repository;



import com.cab.demo.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    // This allows us to check if a user exists during login/register
    User findByEmail(String email);
}