## Customize Makefile settings for npt
## 
## If you need to customize your Makefile, make
## changes here rather than in the main Makefile

# Consistency check with HermiT instead of the release reasoner (ELK).
# ELK ignores constructs NPT uses (ObjectUnionOf, ObjectOneOf with several
# individuals, data cardinalities, DataOneOf ranges), so it can miss
# unsatisfiable classes. HermiT is too slow for the release build's
# reduce step, so releases keep REASONER=ELK.
# Overrides reason_test from the ODK-managed Makefile (make prints an
# "overriding recipe" warning, which is expected).
reason_test: $(EDIT_PREPROCESSED)
	$(ROBOT) reason --input $< --reasoner HermiT --equivalent-classes-allowed asserted-only \
		--exclude-tautologies structural --output test.owl && rm test.owl
