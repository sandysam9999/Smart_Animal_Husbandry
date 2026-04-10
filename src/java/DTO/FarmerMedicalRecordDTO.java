package DTO;

public class FarmerMedicalRecordDTO
{
    private String animalId, disease, medication, treatmentDate, notes;

    public String getAnimalId()
    {
        return animalId;
    }

    public void setAnimalId(String animalId)
    {
        this.animalId = animalId;
    }

    public String getDisease()
    {
        return disease;
    }

    public void setDisease(String disease)
    {
        this.disease = disease;
    }

    public String getMedication()
    {
        return medication;
    }

    public void setMedication(String medication)
    {
        this.medication = medication;
    }

    public String getTreatmentDate()
    {
        return treatmentDate;
    }

    public void setTreatmentDate(String treatmentDate)
    {
        this.treatmentDate = treatmentDate;
    }

    public String getNotes()
    {
        return notes;
    }

    public void setNotes(String notes)
    {
        this.notes = notes;
    }
}
