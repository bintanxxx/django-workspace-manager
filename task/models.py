from django.db import models
from django.utils import timezone
from django.contrib.auth.models import User
from workspace.models import Workspaces, WorkspaceMembers
import os


# Create your models here.
class Tasks(models.Model):
    workspace_id = models.ForeignKey(Workspaces, on_delete=models.CASCADE, db_column='workspace_id')
    parent_id = models.ForeignKey('self', on_delete=models.CASCADE, null=True, blank=True, db_column='parent_id')
    title = models.CharField(max_length=255, null=False, blank=False)
    description = models.TextField(blank=True)
    status = models.CharField(max_length=50, choices=(
        ('todo', 'To Do'),
        ('in_progress', 'In Progress'),
        ('done', 'Done'),
    ), default='todo')

    priority = models.CharField(max_length=50, choices=(
        ('low', 'Low'),
        ('medium', 'Medium'),
        ('high', 'High'),
    ), default='medium')

    task_type = models.CharField(max_length=50, choices=(
        ('academic', 'Academic'),
        ('professional', 'Professional'),
        ('personal', 'Personal'),
        ('misc', 'Miscellaneous')
    ), default='misc')

    due_date = models.DateTimeField(null=True, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
    created_by = models.ForeignKey(User, on_delete=models.CASCADE, db_column='created_by_id')
    is_deleted = models.BooleanField(default=False)

    class Meta:
        db_table = 'tasks'
        managed = False





class TaskAssignees(models.Model):
    task_id = models.ForeignKey(Tasks, on_delete=models.CASCADE, db_column='task_id')
    user_id = models.ForeignKey(User, on_delete=models.CASCADE, db_column='user_id')
    is_deleted = models.BooleanField(default=False)

    class Meta:
        db_table = 'task_assignees'
        managed = False
        unique_together = ('task_id', 'user_id',)





class TaskTodos(models.Model):
    task_id = models.ForeignKey(Tasks, on_delete=models.CASCADE, related_name='todos', db_column='task_id')
    title = models.CharField(max_length=255)
    is_done = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)
    is_deleted = models.BooleanField(default=False)

    def __str__(self):
        return self.title
    
    class Meta:
        db_table = 'task_todos'
        managed = False




class TaskNotes(models.Model):
    task_id = models.ForeignKey(Tasks, on_delete=models.CASCADE, db_column='task_id')
    heading = models.CharField(max_length=255)
    content = models.TextField()
    created_by = models.ForeignKey(User, on_delete=models.CASCADE, db_column='created_by')
    created_at = models.DateTimeField(auto_now_add=True)
    is_deleted = models.BooleanField(default=False)

    class Meta:
        db_table = 'task_notes'
        managed = False




class TaskComments(models.Model):
    task_id = models.ForeignKey(Tasks, on_delete=models.CASCADE, db_column='task_id')
    comment = models.TextField()
    commented_by = models.ForeignKey(User, on_delete=models.CASCADE, db_column='commented_by')
    commented_at = models.DateTimeField(auto_now_add=True)
    is_deleted = models.BooleanField(default=False)

    class Meta:
        db_table = 'task_comments'
        managed = False




def upload_path(instance, filename):
    workspace_name = instance.task_id.workspace_id.name.replace(' ', '_')
    task_title = instance.task_id.title.replace(' ', '_')
    return os.path.join(workspace_name, task_title, filename)


class TaskAttachments(models.Model):
    task_id = models.ForeignKey(Tasks, on_delete=models.CASCADE, db_column='task_id')
    file = models.FileField(upload_to=upload_path)
    uploaded_by = models.ForeignKey(User, on_delete=models.CASCADE, db_column='uploaded_by')
    uploaded_at = models.DateTimeField(auto_now_add=True)
    original_filename = models.CharField(max_length=255, blank=True)

    class Meta:
        db_table = 'task_attachments'
        managed = False
            