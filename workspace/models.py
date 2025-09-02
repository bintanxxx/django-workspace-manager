from django.db import models
from django.contrib.auth.models import User

# Create your models here.
class Workspaces(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=100, null=False, blank=False)
    description = models.TextField(blank=True)
    
    owner = models.ForeignKey(User, on_delete=models.CASCADE, db_column='owner')
    created_at = models.DateTimeField(auto_now_add=True)
    is_deleted = models.BooleanField(default=False)

    class Meta:
        db_table = 'workspaces'
        managed = False

class WorkspaceMembers(models.Model):
    user_id = models.ForeignKey(User, on_delete=models.CASCADE, db_column='user_id')
    workspace_id = models.ForeignKey(Workspaces, on_delete=models.CASCADE, db_column='workspace_id')
    role = models.CharField(max_length=50, choices=(
        ('leader', 'Leader'),
        ('member', 'Member'),
    ))
    joined_at = models.DateTimeField(auto_now_add=True)
    is_deleted = models.BooleanField(default=False)

    class Meta:
        db_table = 'workspace_members'
        managed = False
        unique_together = ('user_id', 'workspace_id')

    # def __str__(self):
    #     return f"{self.user_id.username} - {self.workspace_id.name} as {self.role}"

