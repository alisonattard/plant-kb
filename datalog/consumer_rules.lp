pet_incompatible(P, C) :- owns_pet(C, A), toxic_to(P, A).
pet_compatible(P, C) :- plant(P), consumer(C), not pet_incompatible(P, C).
