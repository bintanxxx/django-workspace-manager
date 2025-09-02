from django.shortcuts import render,redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from django.utils.timezone import now
from django.http import HttpResponseForbidden, HttpResponse
from django.contrib import messages
from django.contrib.auth.models import User
from django.utils import timezone
import datetime

from .forms import WorkspaceForm
from .models import Workspaces, WorkspaceMembers
from task.models import Tasks, TaskAssignees


# Create your views here.
@login_required
def create_workspace(request):
    if request.method == 'POST':
        form = WorkspaceForm(request.POST)
        if form.is_valid():
            workspace = form.save(commit=False)
            workspace.owner = request.user
            workspace.created_at = now()
            workspace.save()

            WorkspaceMembers.objects.create(
                user_id=request.user,
                workspace_id=workspace,
                role='leader',
                joined_at=now()
            )


            return redirect('dashboard')
    else:
        form = WorkspaceForm()
    return render(request, 'workspace/create_workspace.html', {'form': form})







@login_required
def workspace_detail(request, workspace_id):
    workspace = get_object_or_404(Workspaces, id=workspace_id)
    print(f"workspace {workspace.name} status : {workspace.is_deleted}")

    # Memeriksa apakah user adalah anggota workspace
    if not WorkspaceMembers.objects.filter(workspace_id=workspace, user_id=request.user).exists():
        messages.error(request, 'Kamu bukan anggota workspace ini.')
        return redirect('dashboard')

    workspace_members = WorkspaceMembers.objects.filter(workspace_id=workspace).values('user_id')
    users = User.objects.filter(id__in=workspace_members)
    usernames= [user.username for user in users]

    members_role = WorkspaceMembers.objects.filter(workspace_id=workspace).values('role')    
    roles = [member['role'] for member in members_role]
    print(usernames, roles)

    combined = zip(usernames, roles)

    # mengambil task
    

    
    
    
    try:
        member = WorkspaceMembers.objects.get(workspace_id=workspace, user_id=request.user)
        if member.role == 'leader':
            task_list = Tasks.objects.filter(workspace_id=workspace).order_by('-created_at')
            return render(request, 'workspace/detail_leader_2.html', {'workspace': workspace, 'combined': combined, 'tasks': task_list})
        else:

            task_members = TaskAssignees.objects.filter(user_id=request.user)
            task_ids = task_members.values_list('task_id', flat=True)
            task_list = Tasks.objects.filter(id__in = task_ids, workspace_id=workspace_id).order_by('-created_at')
            print(task_list)
            return render(request, 'workspace/detail_member.html', {'workspace': workspace, 'tasks':task_list})
        
    except WorkspaceMembers.DoesNotExist:
        messages.error(request, 'Kamu bukan anggota workspace ini.')
        return redirect('dashboard')
        # return render(request, 'workspace/detail_member.html')
        







@login_required
def add_member(request, workspace_id):

    workspace = get_object_or_404(Workspaces, id=workspace_id)

    if not WorkspaceMembers.objects.filter(workspace_id=workspace, user_id=request.user, role='leader').exists():
        messages.error(request, 'Kamu tidak memiliki akses untuk menambah anggota di workspace ini.')
        return redirect('workspace_detail', workspace_id=workspace.id)
        # return redirect('dashboard')
    
    if request.method == 'POST':
        username = request.POST.get('username')
        role = request.POST.get('role')

        print(f"usernmae : {username} \n")

        try:
            user = User.objects.get(username=username)
            already_member = WorkspaceMembers.objects.filter(workspace_id=workspace, user_id=user).exists()

            if already_member:
                messages.error(request, 'User sudah menjadi anggota workspace ini.')
                return redirect('workspace_detail', workspace_id=workspace.id)
            else:
                WorkspaceMembers.objects.create(
                    user_id=user,
                    workspace_id=workspace,
                    role=role,
                    joined_at=now()
                )
                messages.success(request, f'User {username} berhasil ditambahkan ke workspace.')
        except User.DoesNotExist:
            messages.error(request, 'User tidak ditemukan.')
        
    return redirect('manage_member', workspace_id=workspace.id)



@login_required
def delete_member(request, workspace_id, user_id):

    workspace = get_object_or_404(Workspaces, id=workspace_id)

    try:
        current_member = WorkspaceMembers.objects.get(workspace_id = workspace_id, user_id=request.user.id)
        if current_member.role != 'leader':
            messages.error(request, "Maaf anda bukan leader")
            return redirect('manage_member', workspace_id=workspace_id)
    except WorkspaceMembers.DoesNotExist:
        messages.error(request, "Maaf anda bukan anggota workspace ini")
        return redirect('dashboard')
    
    if request.method == "POST":
        member_to_delete = WorkspaceMembers.objects.get(workspace_id=workspace_id, user_id=user_id)
        

        if member_to_delete.user_id == workspace.owner:
            messages.error(request, 'Pemilik workspace tidak dapat dihapus.')
            return redirect('manage_member', workspace_id=workspace_id)
        member_to_delete.delete()
    
    return redirect('manage_member', workspace_id=workspace_id)





@login_required
def update_role(request, workspace_id, user_id):
    
    
    try:
        current_member = WorkspaceMembers.objects.get(workspace_id = workspace_id, user_id=request.user.id)
        if current_member.role != 'leader':
            messages.error(request, "Maaf anda bukan leader")
            return redirect('manage_member', workspace_id=workspace_id)
    except WorkspaceMembers.DoesNotExist:
        messages.error(request, "Maaf anda bukan anggota workspace ini")
        return redirect('dashboard')

    new_role = request.POST.get('role')
    try:
        member_to_update = WorkspaceMembers.objects.get(workspace_id=workspace_id, user_id=user_id)
        member_to_update.role = new_role
        member_to_update.save()
    except WorkspaceMembers.DoesNotExist:
        messages.error(request, 'Anggota tidak ditemukan.')
    return redirect('manage_member', workspace_id=workspace_id)
    



@login_required
def edit_workspace(request, workspace_id):
    workspace = get_object_or_404(Workspaces, id=workspace_id)
    
    # mmemeriksa apakah user adalah leader
    status = WorkspaceMembers.objects.filter(workspace_id=workspace, user_id=request.user, role='leader').exists()

    # jika user bukan leader
    if not status:
        messages.error(request, 'Kamu tidak memiliki akses untuk mengedit workspace ini.')
        return redirect('workspace_detail', workspace_id=workspace.id)
    

    # jika user adalah leader
    if request.method == 'POST':
        # name = request.POST.get('name')
        # description = request.POST.get('description')
        workspace.name = request.POST['name']
        workspace.description = request.POST['description']
        workspace.save()
        return redirect('workspace_detail', workspace_id=workspace.id)

    return render(request, 'workspace/edit.html', {'workspace': workspace})





@login_required
def delete_workspace(request, workspace_id):
    workspace = get_object_or_404(Workspaces, id=workspace_id)

    # Memeriksa apakah user adalah pemilik workspace
    # Asumsi: Anda punya field 'owner' di model Workspaces
    if workspace.owner != request.user:
        return HttpResponseForbidden('Anda tidak memiliki izin untuk melakukan tindakan ini.')
        # Kode di bawah ini tidak akan pernah tereksekusi dan sebaiknya dihapus.
        # return redirect('detail', workspace_id=workspace.id)
    
    # Logika penghapusan hanya berjalan jika method adalah POST
    if request.method == 'POST':
        # --- PERBAIKAN UTAMA DI SINI ---
        # Gunakan .update() untuk mengubah beberapa objek dalam satu query
        WorkspaceMembers.objects.filter(workspace_id=workspace).update(is_deleted=True)
        
        # Soft delete workspace (kode ini sudah benar)
        workspace.is_deleted = True
        workspace.save()
        
        messages.success(request, f'Workspace "{workspace.name}" berhasil dihapus.')
        return redirect('dashboard')
    
    # Untuk method GET, tampilkan halaman konfirmasi
    return render(request, 'workspace/delete.html', {'workspace': workspace})


@login_required
def manage_member(request, workspace_id):
    workspace = get_object_or_404(Workspaces, id=workspace_id)
    member_in_wp = WorkspaceMembers.objects.filter(workspace_id = workspace_id).select_related('user_id')
    
    return render(request, 'workspace/manage_member.html', {
        'workspace_id': workspace.id,
        'member_in_wp': member_in_wp
    })