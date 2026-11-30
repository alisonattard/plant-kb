% climates
climate(tropical_climate).
climate(temperate_climate).
climate(arid_climate).
climate(mediterranean_climate).

% alison: beginner with a cat
consumer(alison).
owns_pet(alison, cat).
has_room_light(alison, low_light).
has_room_humidity(alison, medium_humidity).
has_experience(alison, beginner).
has_budget(alison, mid_budget).
lives_in_climate(alison, temperate_climate).

% wail: frequent traveller with a dog
consumer(wail).
frequent_traveller(wail).
owns_pet(wail, dog).
has_room_light(wail, direct_sunlight).
has_room_humidity(wail, low_humidity).
has_experience(wail, experienced).
has_budget(wail, low_budget).
lives_in_climate(wail, mediterranean_climate).

% clara: experienced, no pets
consumer(sandra).
has_room_light(sandra, medium_light).
has_room_humidity(sandra, high_humidity).
has_experience(sandra, experienced).
has_budget(sandra, mid_budget).
lives_in_climate(sandra, temperate_climate).

% hassan: experienced, with a cat and a dog
consumer(hassan).
owns_pet(hassan, cat).
owns_pet(hassan, dog).
has_room_light(hassan, medium_light).
has_room_humidity(hassan, medium_humidity).
has_experience(hassan, experienced).
has_budget(hassan, high_budget).
lives_in_climate(hassan, tropical_climate).