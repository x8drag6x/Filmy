from django.urls import path
from add_movie.api import views

urlpatterns = [
    path('', views.MovieListAPIView.as_view()),
    path('<int:pk>/', views.MovieDetailAPIView.as_view()),
    path('create/',views.CreateMovieAPIView.as_view())
]