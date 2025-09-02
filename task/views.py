from django.shortcuts import render,redirect,get_object_or_404
from django.contrib.auth.decorators import login_required
from django.views.decorators.http import require_POST
from django.contrib.auth.models import User
from django.contrib import messages
from django.utils import timezone

from .models import Tasks, TaskAssignees, TaskComments, TaskNotes, TaskTodos, TaskAttachments
from .forms import TaskForm, AttcahmentForm
from workspace.models import Workspaces, WorkspaceMembers

# Create your views here.
# PEMBUATAN TASK
@login_required
def create_task(request, workspace_id,):
    workspace = get_object_or_404(Workspaces, id=workspace_id)

    workspace_members = WorkspaceMembers.objects.filter(workspace_id=workspace).values('user_id')
    users = User.objects.filter(id__in=workspace_members)
    print(f"users: {users}")
    print(f"member: {workspace_members}")

    # Memeriksa apakah user adalah anggota workspace
    if not WorkspaceMembers.objects.filter(workspace_id=workspace, user_id=request.user).exists():
        messages.error(request, 'Kamu bukan anggota workspace ini.')
        return redirect('workspace_detail', workspace_id=workspace.id)
    
    status = WorkspaceMembers.objects.filter(workspace_id=workspace, user_id=request.user, role='leader').exists()
    if not status:
        messages.error(request, 'Kamu tidak memiliki akses untuk membuat task di workspace ini.')
        return redirect('workspace_detail', workspace_id=workspace.id)
    


    if request.method == 'POST':
        assignees = request.POST.getlist('assignees')
        
        
    
        form = TaskForm(request.POST)
        if form.is_valid():
            task = form.save(commit=False)
            task.workspace_id = workspace
            task.created_by = request.user
            task.created_at = timezone.now()
            task.save()

        for user_id in assignees:
            user = User.objects.get(id=user_id)
            TaskAssignees.objects.create(task_id=task, user_id=user)

        return redirect('workspace_detail', workspace_id=workspace.id)
    else:
        form = TaskForm()
    return render(request, 'task/create_task.html', {'form': form, 'workspace': workspace, 'users': users})

@login_required
def delete_task(request, task_id):
    task = Tasks.objects.get(id=task_id)
    workspace_id = request.POST.get('workspace_id')
    if request.method == 'POST':
        
        task.is_deleted = True
        task.save()
        return redirect('workspace_detail', workspace_id=workspace_id)
    
    return redirect('task_detail', task_id=task_id)
    




@login_required
def manage_assign(request, workspace_id, task_id):
    workspace = get_object_or_404(Workspaces, id=workspace_id)
    task = get_object_or_404(Tasks, id=task_id)

    # Ambil semua member di workspace
    member_in_wp = WorkspaceMembers.objects.filter(workspace_id=workspace_id)

    # Ambil semua user yang sudah assign di task
    assign_in_task = TaskAssignees.objects.filter(task_id=task_id)

    # Ambil user_id dari yang sudah assign
    assigned_user_ids = [assign.user_id.id for assign in assign_in_task]

    # Filter member yang belum assign
    member_not_assign = [
        member for member in member_in_wp if member.user_id.id not in assigned_user_ids
    ]

    # Proses penambahan member ke task
    if request.method == 'POST':
        member_to_add = request.POST.getlist('assignees_to_add')
        for member_id in member_to_add:
            user_obj = get_object_or_404(User, id=int(member_id))
            TaskAssignees.objects.create(task_id=task, user_id=user_obj)

        return redirect('manage_assign', workspace_id=workspace_id, task_id=task_id)

    return render(request, 'task/manage_assign.html', {
        'assign_in_task': assign_in_task,
        'member_not_assign': member_not_assign,
        'workspace_id': workspace.id,
        'task': task,
    })

@login_required
def delete_assign(request,task_id, user_id):
    workspace_id = request.POST.get('workspace_id')
    
    user_to_delete = TaskAssignees.objects.get(user_id = user_id, task_id= task_id).delete()


    return redirect('manage_assign', workspace_id=workspace_id, task_id=task_id)





@login_required
def task_detail(request, task_id):
    

    task = get_object_or_404(Tasks, id=task_id)
    notes = TaskNotes.objects.filter(task_id = task_id)
    todos = TaskTodos.objects.filter(task_id = task_id)
    comments = TaskComments.objects.filter(task_id=task_id).select_related('commented_by').order_by('commented_at')
    attachments = TaskAttachments.objects.filter(task_id=task_id).select_related('uploaded_by')

    attachment_form = AttcahmentForm()

    is_leader = WorkspaceMembers.objects.filter(workspace_id__tasks__id=task_id, user_id=request.user, role='leader').exists()
    assignee_check = TaskAssignees.objects.filter(task_id=task, user_id=request.user).exists()
    membership = WorkspaceMembers.objects.filter(workspace_id=task.workspace_id, user_id=request.user).exists()

    assignees = TaskAssignees.objects.filter(task_id=task).select_related('user_id')
    print(f"assignees: {assignees}")
    user_assignees = [assignee.user_id for assignee in assignees]
    
    print(comments)

    
    if not is_leader and not assignee_check and not membership:
        messages.error(request, 'Kamu tidak memiliki akses untuk menambahkan catatan pada task ini.')
        return redirect('dashboard')
    
    
    combined = []
    for comment in comments:
        combined.append({
            'comment': comment,
            'user': comment.commented_by,
        })
        
    print(f"combined: {combined}")

    

    return render (request, 'task/detail2.html', {
        'notes': notes, 
        'todos': todos, 
        'combined': combined, 
        'is_leader': is_leader, 
        'task': task,
        'attachment_form': attachment_form,
        'user_assignees': user_assignees,
        'attachments': attachments,
        }
    )



# UPDATE STATUS TASK
@login_required
def update_status_task(request, task_id):
    task_to_update = Tasks.objects.get(id=task_id)
    new_status = request.POST.get('status')
    task_to_update.status = new_status
    task_to_update.save()
    return redirect('task_detail', task_id=task_id)






# Edit Task
@login_required
def edit_task(request, task_id):
    task_to_edit = Tasks.objects.get(id=task_id)

    user = request.user
    assignee_list = TaskAssignees.objects.filter(task_id = task_id)

    
    if user not in assignee_list:
        messages.error(request, 'Anda tidak berhak mengotak atik tugas ini!!!')
        # return redirect('dashboard')

    

    if request.method == 'POST':
        new_title = request.POST.get('title')
        new_desc = request.POST.get('description')
        new_prio = request.POST.get('priority')

        task_to_edit.title = new_title
        task_to_edit.description = new_desc
        task_to_edit.priority = new_prio

        task_to_edit.save()
        return redirect('task_detail', task_id=task_id)


    return render(request, 'task/edit.html', {'task': task_to_edit})

    






# COMMENT SECTION

@login_required
def add_comment(request, task_id):
    comment = request.POST.get('comment')
    task = get_object_or_404(Tasks, id=task_id)
    if request.method == 'POST' and comment:

        comment_task = TaskComments.objects.create(
            task_id = task,
            comment = comment,
            commented_by = request.user,
            commented_at = timezone.now()

        )

    return redirect('task_detail', task_id=task_id)

@login_required
def delete_comment(request, task_id, comment_id):
    comment = TaskComments.objects.get(id = comment_id)
    print(f"Status komen {comment.is_deleted}")

    
    comment.is_deleted = True
    comment.save()

    return redirect('task_detail', task_id=task_id)

@login_required
def delete_note(request, task_id, note_id):
    note = TaskNotes.objects.get(id = note_id)
    print(f"Status komen {note.is_deleted}")

    
    note.is_deleted = True
    note.save()

    return redirect('task_detail', task_id=task_id)

@login_required
def delete_todo(request, task_id, todo_id):
    todo = TaskTodos.objects.get(id = todo_id)
    print(f"Status komen {todo.is_deleted}")

    
    todo.is_deleted = True
    todo.save()

    return redirect('task_detail', task_id=task_id)

# NOTE SECTION

@login_required

def add_note(request, task_id):
    task = get_object_or_404(Tasks, id=task_id)
    heading = request.POST.get('heading')
    content = request.POST.get('content')

    is_leader = WorkspaceMembers.objects.filter(workspace_id=task.workspace_id, user_id=request.user, role='leader').exists()
    assignee_check = TaskAssignees.objects.filter(task_id=task, user_id=request.user).exists()
    if not assignee_check and not is_leader:
        messages.error(request, 'Kamu tidak memiliki akses untuk menambahkan catatan pada task ini.')
        return redirect('task_detail', task_id=task_id)
    
    if request.method == 'POST' and heading and content:
        print(f"request.POST: {request.POST}")
        new_notes = TaskNotes.objects.create(
            task_id=task,
            heading=heading,
            content=content,
            created_by=request.user,
            created_at=timezone.now()
        )
        
        print(f"new_notes: {new_notes}")

    return redirect('task_detail', task_id=task_id)




# TODO SECTION

@login_required
def add_todo(request, task_id):
    task = get_object_or_404(Tasks, id = task_id)

    assign = TaskAssignees.objects.filter(task_id=task, user_id=request.user).exists()
    is_leader = WorkspaceMembers.objects.filter(workspace_id=task.workspace_id, user_id=request.user, role='leader').exists()
    if not assign and not is_leader:
        messages.error(request, 'Kamu tidak memiliki akses untuk menambahkan todo pada task ini.')
        return redirect('dashboard')

    if request.method == 'POST':
        todo = request.POST.get('todo')
        if todo:
            new_todo = TaskTodos.objects.create(
                task_id = task,
                title = todo,
                is_done = False,
                created_at = timezone.now()
            )
            messages.success(request, 'Todo berhasil ditambahkan.')
    return redirect('task_detail', task_id)

@login_required
def update_todos(request, task_id):
    task = get_object_or_404(Tasks, id=task_id)

    if request.method == "POST":
        checked_ids = request.POST.getlist("todo_ids")  # Daftar ID to-do yang dicentang

        # Ambil semua to-do terkait task ini
        todos = TaskTodos.objects.filter(task_id=task)

        for todo in todos:
            # Tandai todo sebagai done hanya jika ID-nya termasuk dalam yang dicentang
            todo.is_done = str(todo.id) in checked_ids

        # Simpan perubahan semua objek sekaligus
        TaskTodos.objects.bulk_update(todos, ['is_done'])

    return redirect('task_detail', task_id=task_id)




# ATTACHMENT SECTION
# BAGIAN MENAMBAH FILEE
@login_required
def add_attachment(request, task_id):
    task = get_object_or_404(Tasks, id=task_id)

    if request.method =='POST':
        form = AttcahmentForm(request.POST, request.FILES)
        if form.is_valid():
            attachment = form.save(commit=False)
            attachment.task_id = task
            attachment.uploaded_by = request.user
            attachment.original_filename = request.FILES['file'].name
            attachment.uploaded_at = timezone.now()
            attachment.save()
            
            # return redirect('task_detail', task_id=task_id)
        
    else:
        form = AttcahmentForm()
    
    print(attachment)

    return redirect('task_detail', task_id=task_id)
        


        