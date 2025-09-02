from django import forms
from .models import Tasks, TaskAttachments
from django.contrib.auth.models import User



class TaskForm(forms.ModelForm):
    class Meta:
        model = Tasks
        fields = ['title', 'description', 'status', 'priority', 'task_type', 'due_date']
        widgets = {
            'due_date': forms.DateTimeInput(attrs={'type': 'datetime-local'}),
        }

class AttcahmentForm(forms.ModelForm):
    class Meta:
        model = TaskAttachments
        fields = ['file']
    