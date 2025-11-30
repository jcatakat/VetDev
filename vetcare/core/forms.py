from django import forms
from django.contrib.auth import authenticate
from .models import Appointment, Attachment, ClinicalNote

class LoginForm(forms.Form):
    rut = forms.CharField(label='RUT Profesional', max_length=12)
    password = forms.CharField(label='Password', widget=forms.PasswordInput)

    def clean(self):
        cleaned_data = super().clean()
        rut = cleaned_data.get("rut")
        password = cleaned_data.get("password")

        if rut and password:
            # 👇 OJO: aquí SIEMPRE se llama "username", aunque internamente sea RUT
            user = authenticate(username=rut, password=password)
            if not user:
                raise forms.ValidationError("RUT o contraseña incorrectos.")
            cleaned_data["user"] = user

        return cleaned_data



class AppointmentForm(forms.ModelForm):
    class Meta:
        model = Appointment
        fields = ['patient', 'date_time', 'appointment_type', 'notes']
        widgets = {
            'date_time': forms.DateTimeInput(attrs={'type': 'datetime-local'}),
        }

    def clean_date_time(self):
        dt = self.cleaned_data['date_time']
        from django.utils import timezone
        if dt < timezone.now():
            raise forms.ValidationError("La fecha y hora deben ser futuras.")
        return dt


class AttachmentForm(forms.ModelForm):
    class Meta:
        model = Attachment
        fields = ['file', 'description']

    def clean_file(self):
        f = self.cleaned_data['file']
        # Validación simple de tamaño (ej. 5 MB)
        max_size = 5 * 1024 * 1024
        if f.size > max_size:
            raise forms.ValidationError("El archivo no puede superar los 5 MB.")
        return f


class ClinicalNoteForm(forms.ModelForm):
    class Meta:
        model = ClinicalNote
        fields = ['description']
        widgets = {
            'description': forms.Textarea(attrs={'rows': 4}),
        }
