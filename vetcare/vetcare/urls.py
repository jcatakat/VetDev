from django.contrib import admin
from django.urls import path
from core import views

urlpatterns = [
    path('admin/', admin.site.urls),

    path('', views.login_view, name='login'),
    path('logout/', views.logout_view, name='logout'),

    path('asistente/', views.assistant_panel, name='assistant_panel'),
    path('asistente/agendar/', views.appointment_create, name='appointment_create'),

    path('veterinario/', views.vet_panel, name='vet_panel'),
    path('ficha/<int:patient_id>/', views.clinical_record_detail, name='clinical_record_detail'),

    path('ficha/<int:patient_id>/export/pdf/', views.clinical_record_export_pdf, name='clinical_record_export_pdf'),
    path('ficha/<int:patient_id>/export/csv/', views.clinical_record_export_csv, name='clinical_record_export_csv'),
]
