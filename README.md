![Build Status](https://github.com/addiehl/neuropsychological-testing-ontology/actions/workflows/qc.yml/badge.svg)

# The NeuroPsychological Testing Ontology

The NeuroPsychological Testing Ontology (NPT) represents standardized neuropsychological assessments, such as those used by the [Alzheimer's Disease Neuroimaging Initiative](http://adni.loni.usc.edu/data-samples/adni-data-inventory/) (ADNI). NPT provides a set of classes for the annotation of neuropsychological testing data and is designed to enable integration of results from a variety of neuropsychological tests by representing the tests in greater granularity and connecting each sub-assay to the cognitive function(s) it measures. In this way, relevant data from multiple tests -- whether from entire tests, test sub-sections, or individual test components -- can be readily aggregated and studied.

Neuropsychological testing is an important component in developing the clinical pictures used in the diagnosis of patients with a range of neurological diseases such as Alzheimer’s disease, multiple sclerosis, and following stroke or traumatic brain injury. An initial goal of this project is to test hypotheses about the diagnosis of Alzheimer’s disease based on the results of neuropsychological assessments. 

NPT currently includes representations of the following assessments:
 - [Folstein Mini-Mental State Examination](https://www.parinc.com/products/pkey/237) (MMSE) ([sample exam](http://www.fammed.usouthal.edu/Guides&JobAids/Geriatric/MMSE.pdf))
 - [Montreal Cognitive Assessment](https://www.mocatest.org/) (MoCA) ([sample exam](https://www.mocatest.org/wp-content/uploads/2017/01/MoCA-New-Test-8.1-2017-04.pdf))
 - Alzheimer’s Disease Assessment Scale (ADAS)
 - Auditory Verbal Learning Test (AVLT)
 - Trail-Making Test

Future work will expand its coverage to include additional tests, such as:
 - Hopkins Verbal Learning Test (HVLT)
 - Wechsler Memory Scale - Fourth Edition (WMS-IV)

NPT is being developed in accordance with the [OBO Foundry principles](http://www.obofoundry.org/principles/fp-000-summary.html). It extends the [Ontology for Biomedical Investigations](http://obi-ontology.org/) (OBI), which utilizes the [Information Artifact Ontology](https://github.com/information-artifact-ontology/IAO/) (IAO) and the [Basic Formal Ontology](http://basic-formal-ontology.org/) (BFO). NPT is a corollary project of the [Neurological Disease Ontology](https://github.com/addiehl/neurological-disease-ontology) (ND).

For more information about NPT, the paper [“Ontologies for the Study of Neurological Diseases”](https://github.com/addiehl/neurological-disease-ontology/blob/master/docs/ICBO2012_Paper.pdf) discusses both NPT and ND. It was presented at the workshop “Towards an Ontology of Mental Functioning” on July 22 during the ICBO 2012: 3rd International Conference on Biomedical Ontology in Graz, Austria. The slides from this presentation are available [here](https://github.com/addiehl/neurological-disease-ontology/blob/master/docs/ND_NPT_ICBO2012.pptx).

## Repository layout and editing

This repository is managed with the [Ontology Development Kit](https://github.com/INCATools/ontology-development-kit) (ODK) and [ROBOT](http://robot.obolibrary.org/).

- Edit file: [src/ontology/npt-edit.ofn](src/ontology/npt-edit.ofn) (OWL functional syntax; open it in Protégé).
- ADNI-specific terms (`NPT_ADNI_` IDs): component [src/ontology/components/npt-adni.owl](src/ontology/components/npt-adni.owl), imported by the edit file and merged into every release.
- External terms come from a single module, [src/ontology/imports/merged_import.owl](src/ontology/imports/merged_import.owl), extracted from BFO, RO, IAO, OBI, PATO, GO and OMO. To import a term that NPT doesn't reference yet, add it to the matching `src/ontology/imports/<source>_terms.txt` and refresh the imports.
- New NPT IDs: see the ranges in [src/ontology/npt-idranges.owl](src/ontology/npt-idranges.owl). IDs below `NPT_0100000` are legacy terms.
- Project configuration: [src/ontology/npt-odk.yaml](src/ontology/npt-odk.yaml).

Common commands (run from `src/ontology`, with Docker running):

```sh
sh run.sh make test                  # QC: reasoning, SPARQL checks, ROBOT report, OWL 2 DL profile
sh run.sh make refresh-imports       # re-extract the OBI module from the current OBI release
sh run.sh make prepare_release       # build npt.owl, npt-base, npt-full, npt-simple (OWL, OBO, JSON)
```

See [src/ontology/README-editors.md](src/ontology/README-editors.md) and the [ODK workflow docs](docs/odk-workflows/index.md) for details.

The ontology IRI is now `http://purl.obolibrary.org/obo/npt.owl` (previously `.../NPT.owl`). Term IRIs are unchanged except for 56 classes in the "conclusion based on data about … function" hierarchy: their malformed IRIs `http://purl.obolibrary.org/obo/NPT.owl/ND_00220NN` were replaced by `NPT_01000NN` (same last two digits, for example `ND_0022001` → `NPT_0100001`), and each renamed class has an editor note giving its old IRI. The full old-to-new list is in the SSSOM mapping file [src/mappings/npt-renamed-iris.sssom.tsv](src/mappings/npt-renamed-iris.sssom.tsv). The last pre-ODK versions were NPT 1.7.7 and NPT_ADNI 0.1.0 (27 May 2021); releases are now versioned by date.
