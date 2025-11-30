from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth import login, logout
from django.contrib.auth.decorators import login_required
from django.http import HttpResponse
from .forms import LoginForm, AppointmentForm, AttachmentForm, ClinicalNoteForm
from .models import Appointment, Patient, ClinicalRecord
import csv
from django.template.loader import get_template
from xhtml2pdf import pisa
import io


def login_view(request):
    if request.method == "POST":
        form = LoginForm(request.POST)
        if form.is_valid():
            user = form.cleaned_data["user"]
            login(request, user)
            if user.role == "asistente":
                return redirect("assistant_panel")
            else:
                return redirect("vet_panel")
    else:
        form = LoginForm()

    return render(request, "core/index.html", {"form": form})


def logout_view(request):
    logout(request)
    return redirect('login')


@login_required
def assistant_panel(request):
    # Ejemplo: obtener citas de hoy
    from django.utils import timezone
    today = timezone.localdate()
    appointments_today = Appointment.objects.filter(date_time__date=today)
    return render(request, 'core/panel-asistente.html', {
        'appointments_today': appointments_today,
    })


@login_required
def appointment_create(request):
    if request.method == 'POST':
        form = AppointmentForm(request.POST)
        if form.is_valid():
            appointment = form.save(commit=False)
            appointment.created_by = request.user
            appointment.save()
            return redirect('assistant_panel')
    else:
        form = AppointmentForm()
    return render(request, 'core/agendar-cita.html', {'form': form})


@login_required
def vet_panel(request):
    # Pacientes con citas de hoy (similar a tu pantalla de "Pacientes del día")
    from django.utils import timezone
    today = timezone.localdate()
    appointments_today = Appointment.objects.filter(date_time__date=today).select_related('patient')
    patients_today = [a.patient for a in appointments_today]
    return render(request, 'core/panel-veterinario.html', {
        'patients_today': patients_today,
    })


@login_required
def clinical_record_detail(request, patient_id):
    patient = get_object_or_404(Patient, id=patient_id)
    record, created = ClinicalRecord.objects.get_or_create(patient=patient)

    if request.method == 'POST':
        note_form = ClinicalNoteForm(request.POST, prefix='note')
        attach_form = AttachmentForm(request.POST, request.FILES, prefix='attach')
        if 'save_note' in request.POST and note_form.is_valid():
            note = note_form.save(commit=False)
            note.clinical_record = record
            note.save()
        if 'upload_file' in request.POST and attach_form.is_valid():
            attachment = attach_form.save(commit=False)
            attachment.clinical_record = record
            attachment.save()
        return redirect('clinical_record_detail', patient_id=patient.id)
    else:
        note_form = ClinicalNoteForm(prefix='note')
        attach_form = AttachmentForm(prefix='attach')

    return render(request, 'core/ficha-clinica.html', {
        'patient': patient,
        'record': record,
        'note_form': note_form,
        'attach_form': attach_form,
    })

@login_required
def clinical_record_export_csv(request, patient_id):
    patient = get_object_or_404(Patient, id=patient_id)
    record = get_object_or_404(ClinicalRecord, patient=patient)

    response = HttpResponse(content_type='text/csv')
    response['Content-Disposition'] = f'attachment; filename="ficha_{patient.name}.csv"'

    writer = csv.writer(response)
    writer.writerow(['Paciente', 'Dueño', 'Estado', 'Resumen'])
    writer.writerow([patient.name, patient.owner.name, record.status, record.summary])

    writer.writerow([])
    writer.writerow(['Notas'])
    for note in record.notes.all().order_by('-date'):
        writer.writerow([note.date, note.description])

    return response


@login_required
def clinical_record_export_pdf(request, patient_id):
    patient = get_object_or_404(Patient, id=patient_id)
    record = get_object_or_404(ClinicalRecord, patient=patient)

    template = get_template('core/ficha-clinica-pdf.html')
    html = template.render({'patient': patient, 'record': record})

    response = HttpResponse(content_type='application/pdf')
    response['Content-Disposition'] = f'attachment; filename="ficha_{patient.name}.pdf"'

    pisa.CreatePDF(io.BytesIO(html.encode('utf-8')), dest=response, encoding='utf-8')
    return response
