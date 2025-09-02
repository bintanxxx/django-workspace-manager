from django.urls import path
from . import views
urlpatterns = [
    path('<int:workspace_id>/create_task/', views.create_task, name='create_task'),
    path('delete/<int:task_id>/', views.delete_task, name='delete_task'),
    path('task_detail/<int:task_id>/', views.task_detail, name='task_detail'),
    path('task_edit/<int:task_id>/', views.edit_task, name='edit_task'),
    path('add_comment/<int:task_id>/', views.add_comment, name='add_comment'), 
    path('add_note/<int:task_id>/', views.add_note, name='add_note'),
    path('add_todo/<int:task_id>/', views.add_todo, name='add_todo'),
    path('update_todos/<int:task_id>/', views.update_todos, name='update_todos'),
    path('add_atachment/<int:task_id>/', views.add_attachment, name='add_attachment'),
    path('status_update/<int:task_id>/', views.update_status_task, name='status_update'),
    path('manage_assign/<int:workspace_id>/<int:task_id>/', views.manage_assign, name='manage_assign'),
    path('delete_assign/<int:task_id>/<int:user_id>/', views.delete_assign, name='delete_assign'),

    path('delete_comment/<int:task_id>/<int:comment_id>', views.delete_comment, name='delete_comment'),
    path('delete_note/<int:task_id>/<int:note_id>', views.delete_note, name='delete_note'),
    path('delete_todo/<int:task_id>/<int:todo_id>', views.delete_todo, name='delete_todo'),
]