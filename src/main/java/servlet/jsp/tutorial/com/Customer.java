package servlet.jsp.tutorial.com;

import java.io.Serializable;

/**
 * Customer - JavaBean for representing customer data
 *
 * This is a classic POJO (Plain Old Java Object) that follows JavaBean conventions:
 * - Private fields
 * - Public no-arg constructor
 * - Public getters and setters for all properties
 * - Implements Serializable for session storage
 *
 * Used in JSP pages with:
 * - jsp:useBean tag
 * - jsp:setProperty tag
 * - Expression Language (EL)
 */
public class Customer implements Serializable {

    private static final long serialVersionUID = 1L;

    // Private fields
    private int id;
    private String name;
    private String surname;
    private String email;
    private String phone;
    private String address;

    /**
     * Default no-arg constructor (required for JavaBean)
     */
    public Customer() {
        // Default constructor
    }

    /**
     * Parameterized constructor for convenience
     */
    public Customer(int id, String name, String surname) {
        this.id = id;
        this.name = name;
        this.surname = surname;
    }

    /**
     * Full parameterized constructor
     */
    public Customer(int id, String name, String surname, String email, String phone, String address) {
        this.id = id;
        this.name = name;
        this.surname = surname;
        this.email = email;
        this.phone = phone;
        this.address = address;
    }

    // Getters and Setters

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSurname() {
        return surname;
    }

    public void setSurname(String surname) {
        this.surname = surname;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    /**
     * Get full name (name + surname)
     */
    public String getFullName() {
        StringBuilder sb = new StringBuilder();
        if (name != null) {
            sb.append(name);
        }
        if (surname != null) {
            if (sb.length() > 0) {
                sb.append(" ");
            }
            sb.append(surname);
        }
        return sb.toString();
    }

    @Override
    public String toString() {
        return "Customer{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", surname='" + surname + '\'' +
                ", email='" + email + '\'' +
                ", phone='" + phone + '\'' +
                ", address='" + address + '\'' +
                '}';
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Customer customer = (Customer) obj;
        return id == customer.id;
    }

    @Override
    public int hashCode() {
        return Integer.hashCode(id);
    }
}
