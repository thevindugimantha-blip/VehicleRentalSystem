ackage com.vehiclerental.model;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "bookings")
public class Booking {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    @ManyToOne
    @JoinColumn(name = "vehicle_id")
    private Vehicle vehicle;

    private LocalDate pickupDate;
    private LocalDate returnDate;
    private double totalPrice;

    private String status = "PENDING";

    private LocalDateTime createdAt = LocalDateTime.now();

    // getters and setters
    public String getStatus() {
    return status;
    }

    public void setStatus(String status) {
    this.status = status;
    }
    public User getUser() {
    return user;
    }

    public void setUser(User user) {
    this.user = user;
    }


    public Vehicle getVehicle() {
    return vehicle;
    }

    public void setVehicle(Vehicle vehicle) {
    this.vehicle = vehicle;
    }
    public LocalDate getPickupDate() {
    return pickupDate;
    }


    public LocalDate getReturnDate() {
    return returnDate;
    }


    public double getTotalPrice() {
    return totalPrice;
    }
    
    public void setPickupDate(LocalDate pickupDate) {
    this.pickupDate = pickupDate;
    }


    public void setReturnDate(LocalDate returnDate) {
    this.returnDate = returnDate;
    }


    public void setTotalPrice(double totalPrice) {
    this.totalPrice = totalPrice;
    }   
}
