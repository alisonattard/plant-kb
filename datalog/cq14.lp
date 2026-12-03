% cq14: recommended plants per consumer
% prices and budgets in cents

% prices
plant_price(strawberry, 117).
plant_price(parlor_palm, 199).
plant_price(aloe_vera, 199).
plant_price(spider_plant, 299).
plant_price(basil, 299).
plant_price(rosemary, 299).
plant_price(pothos, 345).
plant_price(zz_plant, 399).
plant_price(christmas_cactus, 399).
plant_price(jade_plant, 449).
plant_price(snake_plant, 499).
plant_price(boston_fern, 499).
plant_price(calathea, 499).
plant_price(peace_lily, 599).
plant_price(phalaenopsis, 999).
plant_price(monstera, 1495).

% climate
survives_in(P, temperate_climate) :- frost_hardy_plant(P).

% consumer1: beginner with a cat, bright room, max 8 euro
consumer(consumer1).
has_experience(consumer1, beginner).
has_room_light(consumer1, bright_indirect_light).
owns_pet(consumer1, cat).
max_budget(consumer1, 800).

% consumer2: temperate climate with a dog, max 10 euro
consumer(consumer2).
has_experience(consumer2, experienced).
lives_in_climate(consumer2, temperate_climate).
owns_pet(consumer2, dog).
max_budget(consumer2, 1000).

% recommendation
% if a consumer has no light or climate given it is not checked
gives_light(C)   :- has_room_light(C, _).
gives_climate(C) :- lives_in_climate(C, _).

fits_light(P, C) :- plant(P), consumer(C), not gives_light(C).
fits_light(P, C) :- has_room_light(C, L), requires_light(P, L).

fits_climate(P, C) :- plant(P), consumer(C), not gives_climate(C).
fits_climate(P, C) :- lives_in_climate(C, K), survives_in(P, K).

manageable(P, C) :- plant(P), consumer(C), not has_experience(C, beginner).
manageable(P, C) :- beginner_plant(P), has_experience(C, beginner).

within_budget(P, C) :- plant_price(P, X), max_budget(C, B), X <= B.

recommended(P, C) :- fits_light(P, C), fits_climate(P, C), manageable(P, C),
                     pet_compatible(P, C), within_budget(P, C).

% which condition fails for each plant
fails(P, C, light)   :- plant(P), max_budget(C, _), not fits_light(P, C).
fails(P, C, climate) :- plant(P), max_budget(C, _), not fits_climate(P, C).
fails(P, C, care)    :- plant(P), max_budget(C, _), not manageable(P, C).
fails(P, C, pets)    :- plant(P), max_budget(C, _), not pet_compatible(P, C).
fails(P, C, budget)  :- plant(P), max_budget(C, _), not within_budget(P, C).
