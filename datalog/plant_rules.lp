% plant rules

% class hierarchy
plant(X) :- house_plant(X).
plant(X) :- garden_plant(X).
plant(X) :- succulent(X).
plant(X) :- fern(X).
plant(X) :- palm(X).
plant(X) :- herb(X).
plant(X) :- orchid(X).
plant(X) :- aroid(X).
plant(X) :- tree(X).
plant(X) :- shrub(X).
succulent(X) :- cactus(X).

animal(X) :- pet(X).

% parts
has_part(X, Y) :- has_edible_part(X, Y).
has_part(X, Z) :- has_part(X, Y), has_part(Y, Z).
part_of(Y, X) :- has_part(X, Y).
plant_part(X) :- flower(X).
plant_part(X) :- fruit(X).
plant_part(X) :- leaf(X).
plant_part(X) :- stem(X).
plant_part(X) :- root(X).

% toxicity
contains_compound(P, calcium_oxalate) :- aroid(P).
toxic_to(P, A) :- contains_compound(P, C), harms(C, A).

% defined classes
flowering_plant(P) :- plant(P), has_part(P, X), flower(X).
fruiting_plant(P) :- plant(P), has_part(P, X), fruit(X).
edible_plant(P) :- plant(P), has_edible_part(P, X), leaf(X).
edible_plant(P) :- plant(P), has_edible_part(P, X), fruit(X).

toxic_plant(P) :- plant(P), toxic_to(P, A), animal(A).
toxic_to_a_pet(P) :- toxic_to(P, A), pet(A).
pet_safe_plant(P) :- plant(P), not toxic_to_a_pet(P).
cat_safe_plant(P) :- plant(P), not toxic_to(P, cat).

low_light_plant(P) :- plant(P), requires_light(P, low_light).
drought_tolerant_plant(P) :- plant(P), has_water_need(P, rare_watering).
humidity_loving_plant(P) :- plant(P), requires_humidity(P, high_humidity).
frost_hardy_plant(P) :- plant(P), tolerates_temperature(P, cold_tolerant).

beginner_plant(P) :- plant(P), has_water_need(P, rare_watering).
beginner_plant(P) :- plant(P), requires_light(P, low_light), has_water_need(P, moderate_watering).

% constraints
:- has_water_need(P, V1), has_water_need(P, V2), V1 != V2.
:- requires_humidity(P, V1), requires_humidity(P, V2), V1 != V2.
:- has_price_category(P, V1), has_price_category(P, V2), V1 != V2.
:- has_water_need(_, V), not water_need(V).
:- requires_light(_, V), not light_level(V).
:- flower(X), fruit(X).
:- flower(X), leaf(X).
:- fruit(X), leaf(X).
:- requires_humidity(_, V), not humidity_level(V).
:- tolerates_temperature(_, V), not temperature_tolerance(V).
:- has_price_category(_, V), not price_category(V).

has_water(P) :- has_water_need(P, _).
has_light(P) :- requires_light(P, _).
has_humidity(P) :- requires_humidity(P, _).
has_temperature(P) :- tolerates_temperature(P, _).
has_price(P) :- has_price_category(P, _).

:- plant(P), not has_water(P).
:- plant(P), not has_light(P).
:- plant(P), not has_humidity(P).
:- plant(P), not has_temperature(P).
:- plant(P), not has_price(P).