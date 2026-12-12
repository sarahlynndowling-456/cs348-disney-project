from django.db import connection, transaction
from django.shortcuts import render, redirect
from .models import Parks, Lands, Attractions, AttractionType, AttractionDescriptors, LightningLanes


def to_int(value):
    if value:
        return int(value)
    else:
        return None


def home(request):
    keep = request.GET.copy()
    keep.pop('edit', None)
    filter_query = keep.urlencode()

    if request.method == 'POST':
        action = request.POST.get('action')

        if action == 'add':
            with transaction.atomic():
                LightningLanes.objects.create(
                    attraction_id=request.POST['attraction'],
                    date_field=request.POST['date'],
                    time_field=request.POST['time'],
                )

        elif action == 'update':
            with transaction.atomic():
                LightningLanes.objects.filter(id=request.POST['lane_id']).update(
                    attraction_id = request.POST['attraction'],
                    date_field = request.POST['date'],
                    time_field = request.POST['time'],
                )

        elif action == 'delete':
            with transaction.atomic():
                LightningLanes.objects.filter(id=request.POST['lane_id']).delete()

        return redirect('/?' + filter_query)

    park_id = to_int(request.GET.get('park'))
    land_id = to_int(request.GET.get('land'))
    type_id = to_int(request.GET.get('type'))
    descriptor_id = to_int(request.GET.get('descriptor'))
    height = to_int(request.GET.get('height'))

    with connection.cursor() as cursor:
        cursor.callproc('attractions_display',
                        [park_id, land_id, type_id, descriptor_id, height])
        attraction_rows = cursor.fetchall()

    with connection.cursor() as cursor:
        cursor.callproc('display_lightning')
        lane_rows = cursor.fetchall()

    edit_id = request.GET.get('edit')
    if edit_id:
        lane = LightningLanes.objects.filter(id=edit_id).first() 
    else:
        lane = None

    context = {
        'parks': Parks.objects.all(),
        'lands': Lands.objects.all(),
        'types': AttractionType.objects.all(),
        'descriptors': AttractionDescriptors.objects.all(),
        'attractions': Attractions.objects.order_by('name'),
        'attraction_rows': attraction_rows,
        'lane_rows': lane_rows,
        'lane': lane,
        'filter_query': filter_query,
        'park_id': park_id,
        'land_id': land_id,
        'type_id': type_id,
        'descriptor_id': descriptor_id,
        'height' : height,
    }
    return render(request, 'attractions/attraction_list.html', context)
