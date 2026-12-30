from django.db import models
from django.core.validators import MinValueValidator, MaxValueValidator

class Movie (models.Model):

    CONTENT_TYPE = [
        ('movie','Movie'),
        ('series','Series')
    ]
    name = models.CharField(max_length=100)
    discription = models.CharField(max_length=800,blank=True , null=True)
    content_type = models.CharField(max_length=10,choices=CONTENT_TYPE,default='movie')
    year = models.IntegerField(validators=[MinValueValidator(1000),MaxValueValidator(9999)] , blank=True , null=True)
    image_url = models.URLField(blank=True , null=True)
    watched = models.BooleanField(default=False)

    def __str__(self):
        return f"{self.name} ({self.year})"