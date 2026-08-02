package com.vehiclerental.controller;

import com.vehiclerental.model.Booking;
import com.vehiclerental.model.User;
import com.vehiclerental.model.Vehicle;
import com.vehiclerental.dto.BookingRequest;
import com.vehiclerental.repository.UserRepository;
import com.vehiclerental.repository.VehicleRepository;
import com.vehiclerental.service.BookingService;
import com.vehiclerental.model.Payment;
import com.vehiclerental.service.PaymentService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/bookings")
public class BookingController {


    private final BookingService bookingService;
    private final UserRepository userRepository;
    private final VehicleRepository vehicleRepository;
    private final PaymentService paymentService;

    public BookingController(
            BookingService bookingService,
            UserRepository userRepository,
            VehicleRepository vehicleRepository,
            PaymentService paymentService
    ){
        this.bookingService = bookingService;
        this.userRepository = userRepository;
        this.vehicleRepository = vehicleRepository;
        this.paymentService = paymentService;
    }

    @GetMapping("/customer/{userId}")
    public ResponseEntity<?> getCustomerBookings(
        @PathVariable Long userId
){

    User user = userRepository.findById(userId)
            .orElseThrow(() -> new RuntimeException("User not found"));

    return ResponseEntity.ok(
            bookingService.getBookingsByUser(user)
    );
}
    @PostMapping
    public ResponseEntity<?> createBooking(
            @RequestBody BookingRequest request
    ){

        User user = userRepository.findById(request.getUserId())
                .orElseThrow(() -> new RuntimeException("User not found"));


        Vehicle vehicle = vehicleRepository.findById(request.getVehicleId())
                .orElseThrow(() -> new RuntimeException("Vehicle not found"));


        Booking booking = new Booking();

        booking.setUser(user);
        booking.setVehicle(vehicle);

        booking.setPickupDate(request.getPickupDate());
        booking.setReturnDate(request.getReturnDate());

        booking.setTotalPrice(request.getTotalPrice());

        booking.setStatus("CONFIRMED");


       Booking savedBooking = bookingService.saveBooking(booking);

        Payment payment = new Payment();

        payment.setBooking(savedBooking);
        payment.setAmount(savedBooking.getTotalPrice());
        payment.setPaymentMethod("Not Selected");
        payment.setPaymentStatus("PENDING");

        paymentService.savePayment(payment);

        return ResponseEntity.ok(savedBooking);
    }
    @PutMapping("/{id}")
        public ResponseEntity<?> updateBooking(
        @PathVariable Long id,
        @RequestBody Booking booking){

        Booking updated =
            bookingService.updateBooking(id, booking);


                return ResponseEntity.ok(updated);
}
    @DeleteMapping("/{id}")
        public ResponseEntity<?> deleteBooking(
            @PathVariable Long id
    ){

        bookingService.deleteBooking(id);

        return ResponseEntity.ok("Booking deleted successfully");
    }

}
