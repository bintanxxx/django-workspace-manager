from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required

from workspace.models import WorkspaceMembers, Workspaces

@login_required
def dashboard(request):
    user = request.user
    membership = WorkspaceMembers.objects.filter(user_id = user).values('workspace_id')

    workspaces = Workspaces.objects.filter(id__in=membership)
    for workspace in workspaces:
        print(workspace.name, workspace.is_deleted)

    return render(request, 'dashboard.html', {'workspaces': workspaces})
