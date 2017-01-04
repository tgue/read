# Relationship Estimation from Ancient DNA (READ) #

This is a repository containing the scripts used for READ. READ is a method to infer the degree of relationship (up to second degree, i.e. nephew/niece-uncle/aunt, grandparent-grandchild or half-siblings) for a pair of low-coverage individuals.

The approach is described in our manuscript: XXX

## Requirements ##

* Python 2.7 or higher
* GNU R (assumes the command Rscript can be used)
* Unix-like operating system

## How to use READ? ##

The input for READ is a pair of files in Plink's TPED/TFAM format containing information on the individuals and their genotypes. Please note that you should use a single file pair per test population. Read assumes that missing data is coded as "0". [Plink](http://pngu.mgh.harvard.edu/~purcell/plink/) can be used to filter and manipulate files.

First, you'll need to clone this repository (hg clone https://tguenther@bitbucket.org/tguenther/read) or download the two scripts READ.py and READscript.R from [this site](https://bitbucket.org/tguenther/read/src). You might want to make the file READ.py executable (chmod +x).

Assume you have READ and a pair of files example.tped and example.tfam in your current directory, then you can simply run READ like this:

python READ.py example

The results of your READ analysis can be found in the two files READ_results and meansP0_AncientDNA_normalized. The main result file is READ_results. It contains four columns: the pair of individuals, the normalized mean P0 score for that pair and two columns showing how many standard errors the normalized mean P0 score is from a higher degree of relationship (third column) and a lower degree of relationship (fourth column). meansP0_AncientDNA_normalized is mainly for READ's internal use but it can be used for normalization with a user-defined value (see below).

### Normalization ###

An important step when using READ is the normalization of the scores using a value obtained from a pair of unrelated individuals from the same (or similar) population which was genotypes on the same SNP panel. This helps to overcome potential biases arising from e.g. general population diversity or SNP ascertainment. To use READ with a normalization approach different from the default setting (median), one would have to run READ like:

python READ.py example <normalization_method> <normalization_value>

A normalization is only required when a user-defined values is used instead of the median, mean or maximum of the test population. All normalization settings are described below:

* **median** (default) - assuming that most pairs of compared individuals are unrelated, READ uses the median across all pairs for normalization.
* **mean** - READ uses the mean across all pairs for normalization, this would be more sensitive to outliers in the data (e.g. recent migrants or identical twins)
* **max** - READ uses the maximum across all pairs for normalization. This should be used to test trios where both parents are supposed to be unrelated but the offspring is a first degree relative to both others.
* **value** <val> - READ uses a user-defined value for normalization. This can be used if the value from another population should be used for normalization. That would be useful if only two individuals are available for the test population. A value can be obtained from the NonNormalizedP0 column of the file meansP0_AncientDNA_normalized from a previous run of READ.

## Contact ##

* Please contact Torsten Günther (torsten.guenther *at* ebc.uu.se) or Jose Manuel Monroy Kuhn (jose.manuel.monroy *at* evobio.eu) if you have any further questions.