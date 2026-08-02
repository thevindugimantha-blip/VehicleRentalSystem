package com.vehiclerental.service;

import com.vehiclerental.model.Booking;
import com.vehiclerental.repository.BookingRepository;
import org.springframework.stereotype.Service;
import com.vehiclerental.model.User;
import java.util.List;

@Service
public class BookingService {

    private final BookingRepository bookingRepository;


    public BookingService(BookingRepository bookingRepository) {
        this.bookingRepository = bookingRepository;
    }


    public Booking saveBooking(Booking booking) {

        return bookingRepository.save(booking);

    }
    public List<Booking> getBookingsByUser(User user){

    return bookingRepository.findByUser(user);

    }

      // UPDATE BOOKING
    public Booking updateBooking(Long id, Booking updatedBooking){

    Booking existingBooking = bookingRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Booking not found"));


    existingBooking.setPickupDate(
            updatedBooking.getPickupDate()
    );


    existingBooking.setReturnDate(
            updatedBooking.getReturnDate()
    );


    return bookingRepository.save(existingBooking);
    }



    // DELETE BOOKING
    public void deleteBooking(Long id){

        bookingRepository.deleteById(id);

    }
}
