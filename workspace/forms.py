from django import forms
from .models import Workspaces
from django.contrib.auth.models import User

class WorkspaceForm(forms.ModelForm):
    class Meta:
        model = Workspaces
        fields = ['name', 'description']

