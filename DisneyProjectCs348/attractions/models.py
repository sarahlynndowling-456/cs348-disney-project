# This is an auto-generated Django model module.
# You'll have to do the following manually to clean this up:
#   * Rearrange models' order
#   * Make sure each model has one field with primary_key=True
#   * Make sure each ForeignKey and OneToOneField has `on_delete` set to the desired behavior
#   * Remove `managed = False` lines if you wish to allow Django to create, modify, and delete the table
# Feel free to rename the models, but don't rename db_table values or field names.
from django.db import models


class Parks(models.Model):
    id = models.IntegerField(primary_key=True)
    name = models.CharField(max_length=50, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'parks'


class Lands(models.Model):
    id = models.IntegerField(primary_key=True)
    name = models.CharField(max_length=50, blank=True, null=True)
    park_id = models.IntegerField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'lands'


class AttractionType(models.Model):
    id = models.IntegerField(primary_key=True)
    description = models.CharField(max_length=50, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'attraction_type'


class AttractionDescriptors(models.Model):
    id = models.IntegerField(primary_key=True)
    description = models.CharField(max_length=50, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'attraction_descriptors'


class Attractions(models.Model):
    id = models.IntegerField(primary_key=True)
    name = models.CharField(max_length=50, blank=True, null=True)
    land_id = models.IntegerField(blank=True, null=True)
    att_type_id = models.IntegerField(blank=True, null=True)
    descriptors_id = models.IntegerField(blank=True, null=True)
    height_minimum = models.IntegerField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'attractions'


class LightningLanes(models.Model):
    attraction_id = models.IntegerField(blank=True, null=True)
    date_field = models.DateField(db_column='date_', blank=True, null=True)  # Field renamed because it ended with '_'.
    time_field = models.TimeField(db_column='time_', blank=True, null=True)  # Field renamed because it ended with '_'.

    class Meta:
        managed = False
        db_table = 'lightning_lanes'
