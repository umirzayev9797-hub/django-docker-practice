from django import forms
from django.forms.widgets import ClearableFileInput
from .models import Product

# [Requirement] Кастомный виджет для поддержки множественной загрузки без ValueError
class MultipleFileInput(ClearableFileInput):
    allow_multiple_selected = True

class ProductForm(forms.ModelForm):
    class Meta:
        model = Product
        fields = "name", "price", "description", "discount", "preview"

    # [Requirement] Используем MultipleFileInput для корректной работы в Django
    images = forms.ImageField(
        widget=MultipleFileInput(attrs={"multiple": True}),
        required=False,
    )

class CSVImportForm(forms.Form):
    csv_file = forms.FileField()
