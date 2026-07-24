# Taxonomy:
* **Physics gap** "What" (Les Houches Style): e.g. loops, mixed QCDxEW, ...
    * Les Houches Wishlist https://arxiv.org/pdf/2504.06689 (Table 4 for $V$)
* **Mechanical/Usability** ""How": code delivery, public grids, HPC readiness, standardization of uncertainties, consolidation & integration, differentiable TNP, benchmarks, settings & reproducibility

* Session planning: https://indico.fnal.gov/event/73955/sessions/28743/attachments/198987/277546/EWK%20Workshop%20Session%20Planning.pdf

# Each wishlist item:  
* **Analysis Limit:** Why do we care? How much do we care? "What could I do if I had this tomorrow?" Impact on which analyses?
* **Implementation limit:** Why we don't have it.

* (Staffing/Coordination: Pairing analyst and theorist?)

-----

# Physics wishlist

* Finite quark mass effects
* Nonp.+resummation effects at subleading power (Ais) [mW, alphas?]
* TNPs for nonsingular (and fixed-order in general)


-----

# Mechanical/Usability/Integration wishlist

* Smooth reweighting in MC (hooks?); polynomial interp. [all analyses]
*
* "Usable" as^3 DY ($A_i$, polynom fit of qT; parameter dependence; PDF dep) [alphas, mW]
* Integration/combination of physics: QCD + EW (codes -> libraries) [all analyses]
* Even working NLO EW corrections; FSR combination issues
* differentiable TNPs and other fitted parameters
* xFitter/PDFs
* qT resummation grids (PDFs)


Ideas:

* MiNNLO issues(?)
* Documentations ("AI" readiness)
* Benchmarks/Consolidation for QCDxEW, N3LO QCD
* Grids for PDFs (V+jet @ NNLO)
* Practical software issues in experimental workflows..
* Cell resampling Z N3LO?
* Data format standardizations(?)

# Standardization of Theory Uncertainties

(beyond PDF uncertainties)

* Which theory uncertainties should be considered common (and thus correlated) among experiments/analyses?
    * How should correlations be assigned and documented? 
    * Can we define a standard uncertainty breakdown that facilitates future combinations? 
    * Ideally, a recommendation document summarizing a common framework for reporting and correlating theory uncertainties in electroweak precision measurements

* Which are the most relevant for which analyses?
    * => mW and alphas
    * => start by focusing on DY pT and ang. coefficients

### Types of uncertainties

* Resummation at small pT
* Power corrections at small pT
* Fixed-order corrections at high pT / total xsec
* Angular coefficients (fiducial cuts)
* Electroweak corrections
* quark mass effects
* nonpert. (TMD) at small pT
* all of the above for helicity cross sections

### Goals and Ideas

#### Politics

 * Document and write down exactly how each unc. should be or is going to be evaluated
 * Do this as early as possible in the analysis process
 * Short of recommendation at least provide a menu of things to choose from
 * Recommend strategies/concepts vs. concrete implementations
 * Provide a clearer mandate for the EWWG

#### Nonperturbative

 * Separate theory inputs from fitting methodology in TMD fits so underlying theory can be "swapped in and out"
 * Try to get rough constraints on TMD pheno models from full TMD fits
 * Study nonpert. OPE for helicity cross sections (would be good to know at least the leading LQCD bT behaviour)

#### Perturbative

 * Power corrections need to be investigated more (at least their unc.)
 * Experiments are highly encouraged to exclude high-pT region where possible