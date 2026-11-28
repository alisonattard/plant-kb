% light level
light_level(low_light).
light_level(medium_light).
light_level(bright_indirect_light).
light_level(direct_sunlight).

% water
water_need(rare_watering).
water_need(moderate_watering).
water_need(frequent_watering).

% humidity
humidity_level(low_humidity).
humidity_level(medium_humidity).
humidity_level(high_humidity).

% temp
temperature_tolerance(cold_tolerant).
temperature_tolerance(temperate_tolerant).
temperature_tolerance(warm_only).

%price
price_category(low_budget).
price_category(mid_budget).
price_category(high_budget).

% experience
experience_level(beginner).
experience_level(experienced).

% pets
pet(cat).
pet(dog).
pet(rabbit).

% pothos
aroid(pothos).
common_name(pothos, "Pothos").
scientific_name(pothos, "Epipremnum aureum").
requires_light(pothos, low_light).
requires_light(pothos, medium_light).
has_water_need(pothos, moderate_watering).
requires_humidity(pothos, medium_humidity).
tolerates_temperature(pothos, warm_only).
has_price_category(pothos, low_budget).

% snake plant
succulent(snake_plant).
common_name(snake_plant, "Snake plant").
scientific_name(snake_plant, "Dracaena trifasciata").
requires_light(snake_plant, low_light).
has_water_need(snake_plant, rare_watering).
requires_humidity(snake_plant, low_humidity).
tolerates_temperature(snake_plant, temperate_tolerant).
has_price_category(snake_plant, mid_budget).
contains_compound(snake_plant, saponin).

% zz plant
aroid(zz_plant).
common_name(zz_plant, "ZZ plant").
scientific_name(zz_plant, "Zamioculcas zamiifolia").
requires_light(zz_plant, low_light).
has_water_need(zz_plant, rare_watering).
requires_humidity(zz_plant, low_humidity).
tolerates_temperature(zz_plant, warm_only).
has_price_category(zz_plant, low_budget).

% spider plant
house_plant(spider_plant).
common_name(spider_plant, "Spider plant").
scientific_name(spider_plant, "Chlorophytum comosum").
requires_light(spider_plant, medium_light).
has_water_need(spider_plant, moderate_watering).
requires_humidity(spider_plant, medium_humidity).
tolerates_temperature(spider_plant, temperate_tolerant).
has_price_category(spider_plant, low_budget).
has_part(spider_plant, spider_plant_flower).
flower(spider_plant_flower).

% peace lily
aroid(peace_lily).
common_name(peace_lily, "Peace lily").
scientific_name(peace_lily, "Spathiphyllum wallisii").
requires_light(peace_lily, low_light).
has_water_need(peace_lily, moderate_watering).
requires_humidity(peace_lily, high_humidity).
tolerates_temperature(peace_lily, warm_only).
has_price_category(peace_lily, mid_budget).
has_part(peace_lily, peace_lily_flower).
flower(peace_lily_flower).

% boston fern
fern(boston_fern).
common_name(boston_fern, "Boston fern").
scientific_name(boston_fern, "Nephrolepis exaltata 'Bostoniensis'").
requires_light(boston_fern, medium_light).
has_water_need(boston_fern, frequent_watering).
requires_humidity(boston_fern, high_humidity).
tolerates_temperature(boston_fern, warm_only).
has_price_category(boston_fern, mid_budget).

% calathea
house_plant(calathea).
common_name(calathea, "Calathea").
scientific_name(calathea, "Goeppertia ornata").
requires_light(calathea, medium_light).
has_water_need(calathea, frequent_watering).
requires_humidity(calathea, high_humidity).
tolerates_temperature(calathea, warm_only).
has_price_category(calathea, mid_budget).

% parlor palm
palm(parlor_palm).
common_name(parlor_palm, "Parlor palm").
scientific_name(parlor_palm, "Chamaedorea elegans").
requires_light(parlor_palm, low_light).
has_water_need(parlor_palm, moderate_watering).
requires_humidity(parlor_palm, medium_humidity).
tolerates_temperature(parlor_palm, warm_only).
has_price_category(parlor_palm, low_budget).

% monstera
aroid(monstera).
common_name(monstera, "Monstera").
scientific_name(monstera, "Monstera deliciosa").
requires_light(monstera, medium_light).
has_water_need(monstera, moderate_watering).
requires_humidity(monstera, medium_humidity).
tolerates_temperature(monstera, warm_only).
has_price_category(monstera, high_budget).

% aloe vera
succulent(aloe_vera).
common_name(aloe_vera, "Aloe vera").
scientific_name(aloe_vera, "Aloe vera").
requires_light(aloe_vera, bright_indirect_light).
requires_light(aloe_vera, direct_sunlight).
has_water_need(aloe_vera, rare_watering).
requires_humidity(aloe_vera, low_humidity).
tolerates_temperature(aloe_vera, temperate_tolerant).
has_price_category(aloe_vera, low_budget).
has_part(aloe_vera, aloe_vera_flower).
flower(aloe_vera_flower).
contains_compound(aloe_vera, saponin).
contains_compound(aloe_vera, anthraquinone).

% jade plant
succulent(jade_plant).
common_name(jade_plant, "Jade plant").
scientific_name(jade_plant, "Crassula ovata").
requires_light(jade_plant, bright_indirect_light).
has_water_need(jade_plant, rare_watering).
requires_humidity(jade_plant, low_humidity).
tolerates_temperature(jade_plant, temperate_tolerant).
has_price_category(jade_plant, mid_budget).
has_part(jade_plant, jade_plant_flower).
flower(jade_plant_flower).
contains_compound(jade_plant, unknown_compound).

% phalaenopsis
orchid(phalaenopsis).
common_name(phalaenopsis, "Phalaenopsis").
scientific_name(phalaenopsis, "Phalaenopsis hybrids").
requires_light(phalaenopsis, medium_light).
has_water_need(phalaenopsis, moderate_watering).
requires_humidity(phalaenopsis, medium_humidity).
tolerates_temperature(phalaenopsis, warm_only).
has_price_category(phalaenopsis, high_budget).
has_part(phalaenopsis, phalaenopsis_flower).
flower(phalaenopsis_flower).

% christmas cactus
cactus(christmas_cactus).
common_name(christmas_cactus, "Christmas cactus").
scientific_name(christmas_cactus, "Schlumbergera × buckleyi").
requires_light(christmas_cactus, medium_light).
has_water_need(christmas_cactus, moderate_watering).
requires_humidity(christmas_cactus, medium_humidity).
tolerates_temperature(christmas_cactus, warm_only).
has_price_category(christmas_cactus, low_budget).
has_part(christmas_cactus, christmas_cactus_flower).
flower(christmas_cactus_flower).

% basil
herb(basil).
common_name(basil, "Basil").
scientific_name(basil, "Ocimum basilicum").
requires_light(basil, direct_sunlight).
has_water_need(basil, frequent_watering).
requires_humidity(basil, medium_humidity).
tolerates_temperature(basil, temperate_tolerant).
has_price_category(basil, low_budget).
has_part(basil, basil_flower).
flower(basil_flower).
has_edible_part(basil, basil_leaf).
leaf(basil_leaf).

% rosemary
herb(rosemary).
common_name(rosemary, "Rosemary").
scientific_name(rosemary, "Salvia rosmarinus").
requires_light(rosemary, direct_sunlight).
has_water_need(rosemary, rare_watering).
requires_humidity(rosemary, low_humidity).
tolerates_temperature(rosemary, cold_tolerant).
has_price_category(rosemary, low_budget).
has_part(rosemary, rosemary_flower).
flower(rosemary_flower).
has_edible_part(rosemary, rosemary_leaf).
leaf(rosemary_leaf).

% strawberry
garden_plant(strawberry).
common_name(strawberry, "Strawberry").
scientific_name(strawberry, "Fragaria × ananassa").
requires_light(strawberry, direct_sunlight).
has_water_need(strawberry, frequent_watering).
requires_humidity(strawberry, medium_humidity).
tolerates_temperature(strawberry, cold_tolerant).
has_price_category(strawberry, low_budget).
has_part(strawberry, strawberry_flower).
flower(strawberry_flower).
has_edible_part(strawberry, strawberry_fruit).
fruit(strawberry_fruit).

% toxicity
toxic_compound(calcium_oxalate).
harms(calcium_oxalate, cat).
harms(calcium_oxalate, dog).

toxic_compound(saponin).
harms(saponin, cat).
harms(saponin, dog).

toxic_compound(anthraquinone).
harms(anthraquinone, cat).
harms(anthraquinone, dog).

toxic_compound(unknown_compound).
harms(unknown_compound, cat).
harms(unknown_compound, dog).