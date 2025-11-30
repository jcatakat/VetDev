from django.db import models
from django.contrib.auth.models import AbstractUser


class User(AbstractUser):
    ROLE_CHOICES = (
        ('asistente', 'Asistente'),
        ('veterinario', 'Veterinario'),
    )

    rut = models.CharField(max_length=12, unique=True)
    role = models.CharField(max_length=20, choices=ROLE_CHOICES)

    USERNAME_FIELD = "rut"
    REQUIRED_FIELDS = ["username", "email"]

    def __str__(self):
        return f"{self.username} ({self.role})"


class Owner(models.Model):
    name = models.CharField(max_length=100)
    rut = models.CharField(max_length=12, unique=True)
    phone = models.CharField(max_length=20, blank=True)
    address = models.CharField(max_length=200, blank=True)

    def __str__(self):
        return f"{self.name} - {self.rut}"


class Patient(models.Model):
    SPECIES_CHOICES = (
        ('canino', 'Canino'),
        ('felino', 'Felino'),
        ('otro', 'Otro'),
    )

    name = models.CharField(max_length=100)
    species = models.CharField(max_length=20, choices=SPECIES_CHOICES)
    breed = models.CharField(max_length=100, blank=True)
    sex = models.CharField(max_length=10, blank=True)
    neutered = models.BooleanField(default=False)
    age_years = models.PositiveIntegerField()
    weight_kg = models.DecimalField(max_digits=5, decimal_places=2, null=True, blank=True)
    color = models.CharField(max_length=50, blank=True)

    owner = models.ForeignKey(Owner, on_delete=models.CASCADE, related_name='patients')

    def __str__(self):
        return f"{self.name} ({self.owner.name})"


class Appointment(models.Model):
    patient = models.ForeignKey(Patient, on_delete=models.CASCADE, related_name='appointments')
    date_time = models.DateTimeField()
    appointment_type = models.CharField(max_length=100)
    notes = models.TextField(blank=True)
    created_by = models.ForeignKey(User, on_delete=models.SET_NULL, null=True)

    class Status(models.TextChoices):
        SCHEDULED = 'scheduled', 'Programada'
        DONE = 'done', 'Realizada'
        CANCELLED = 'cancelled', 'Cancelada'

    status = models.CharField(max_length=20, choices=Status.choices, default=Status.SCHEDULED)

    def __str__(self):
        return f"Cita {self.patient.name} - {self.date_time}"


class ClinicalRecord(models.Model):
    patient = models.OneToOneField(Patient, on_delete=models.CASCADE, related_name='clinical_record')
    status = models.CharField(max_length=50, default='Estable')
    summary = models.TextField(blank=True)

    def __str__(self):
        return f"Ficha clínica de {self.patient.name}"


class ClinicalNote(models.Model):
    clinical_record = models.ForeignKey(ClinicalRecord, on_delete=models.CASCADE, related_name='notes')
    date = models.DateField(auto_now_add=True)
    description = models.TextField()

    def __str__(self):
        return f"Nota {self.date} - {self.clinical_record.patient.name}"


class Attachment(models.Model):
    clinical_record = models.ForeignKey(ClinicalRecord, on_delete=models.CASCADE, related_name='attachments')
    file = models.FileField(upload_to='clinical_files/')
    description = models.CharField(max_length=255, blank=True)
    uploaded_at = models.DateTimeField(auto_now_add=True)
