package com.vehiclerental.repository;

import com.vehiclerental.model.Booking;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.vehiclerental.model.User;
import java.util.List;


public interface BookingRepository 
        extends JpaRepository<Booking, Long> {

    List<Booking> findByUser(User user);

}
