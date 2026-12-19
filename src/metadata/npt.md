---
layout: ontology_detail
id: npt
title: NeuroPsychological Testing Ontology
jobs:
  - id: https://github.com/addiehl/neuropsychological-testing-ontology/actions/workflows/qc.yml
    type: github-action
build:
  checkout: git clone https://github.com/addiehl/neuropsychological-testing-ontology.git
  system: git
  path: "."
contact:
  email: 
  label: 
  github: 
description: The NeuroPsychological Testing Ontology represents standardized neuropsychological assessments, the data gathered by administering them, and conclusions based on that data.
domain: investigations
homepage: https://github.com/addiehl/neuropsychological-testing-ontology
products:
  - id: npt.owl
    name: "NeuroPsychological Testing Ontology main release in OWL format"
  - id: npt.obo
    name: "NeuroPsychological Testing Ontology additional release in OBO format"
  - id: npt.json
    name: "NeuroPsychological Testing Ontology additional release in OBOJSon format"
  - id: npt/npt-base.owl
    name: "NeuroPsychological Testing Ontology main release in OWL format"
  - id: npt/npt-base.obo
    name: "NeuroPsychological Testing Ontology additional release in OBO format"
  - id: npt/npt-base.json
    name: "NeuroPsychological Testing Ontology additional release in OBOJSon format"
dependencies:
- id: bfo
- id: ro
- id: iao
- id: obi
- id: pato
- id: go
- id: omo
tracker: https://github.com/addiehl/neuropsychological-testing-ontology/issues
license:
  url: https://creativecommons.org/licenses/by/4.0/
  label: CC BY 4.0
activity_status: active
---

The NeuroPsychological Testing Ontology (NPT) represents standardized neuropsychological assessments, such as those used by the Alzheimer's Disease Neuroimaging Initiative (ADNI), including the Mini-Mental State Examination (MMSE), the Montreal Cognitive Assessment (MoCA), the Alzheimer's Disease Assessment Scale (ADAS), the Auditory Verbal Learning Test (AVLT) and the Trail Making Test. It represents tests at the level of sub-sections and individual components and connects each to the cognitive function(s) it measures, so that results from different tests can be aggregated and compared. NPT extends the Ontology for Biomedical Investigations (OBI) and follows the OBO Foundry principles.

