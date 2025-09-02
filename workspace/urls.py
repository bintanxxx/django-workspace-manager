from django.urls import path
from . import views
urlpatterns = [
    path('create/', views.create_workspace, name='create_workspace'),
    path('detail/<int:workspace_id>/', views.workspace_detail, name='workspace_detail'),
    path('<int:workspace_id>/add_member/', views.add_member, name='add_member'),
    path('edit/<int:workspace_id>/', views.edit_workspace, name='edit_workspace'),
    path('delete/<int:workspace_id>/', views.delete_workspace, name='delete_workspace'),
    path('manage_member/<int:workspace_id>', views.manage_member, name='manage_member'),
    path('delete_member/<int:workspace_id>/<int:user_id>', views.delete_member, name='delete_member'),
    path('update_role/<int:workspace_id>/<int:user_id>', views.update_role, name='update_role'),
    
]