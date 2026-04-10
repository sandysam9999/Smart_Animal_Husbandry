package DTO;

public class VetAppointmentDTO {

    private int id;
    private String animalType;
    private String farmerName;
    private String date;
    private String status;

    public VetAppointmentDTO(int id, String animalType, String farmerName,
                             String date, String status) {
        this.id = id;
        this.animalType = animalType;
        this.farmerName = farmerName;
        this.date = date;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public String getAnimalType() {
        return animalType;
    }

    public String getFarmerName() {
        return farmerName;
    }

    public String getDate() {
        return date;
    }

    public String getStatus() {
        return status;
    }
}
